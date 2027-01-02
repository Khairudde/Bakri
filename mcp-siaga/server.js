import { createServer } from "node:http";
import { readFile } from "node:fs/promises";
import { analisaKoin, daftarKoinTitipan, susunDariCandle } from "./analisa.js";
import { sql } from "./db.js";

const PORT = Number(process.env.PORT || 8787);
const MAX_BODY = 1_500_000;
const ID_OK = /^[A-Za-z0-9_-]{16,80}$/;
const depositHits = new Map();
const SIAGA_MS = Math.max(15_000, Number(process.env.MCP_SIAGA_MS || 120_000));
const SIAGA_KOIN = 8;
let siagaJalan = false;
let siagaTerakhir = null;
let siagaPutaran = 0;
let siagaGalat = null;
const kursorSiaga = new Map();

function cors(extra = {}) {
  return {
    "Access-Control-Allow-Origin": "*",
    "Access-Control-Allow-Methods": "GET, POST, OPTIONS",
    "Access-Control-Allow-Headers": "Content-Type, Accept, Mcp-Session-Id, Authorization",
    "Access-Control-Expose-Headers": "Mcp-Session-Id",
    ...extra,
  };
}

function send(res, code, body, headers = {}) {
  const payload = typeof body === "string" ? body : JSON.stringify(body);
  res.writeHead(code, {
    "Content-Type": typeof body === "string" ? "text/plain; charset=utf-8" : "application/json; charset=utf-8",
    "Content-Length": Buffer.byteLength(payload),
    ...cors(headers),
  });
  res.end(payload);
}

function readBody(req) {
  return new Promise((resolve, reject) => {
    const chunks = [];
    let size = 0;
    req.on("data", (chunk) => {
      size += chunk.length;
      if (size > MAX_BODY) {
        reject(new Error("too_large"));
        req.destroy();
        return;
      }
      chunks.push(chunk);
    });
    req.on("end", () => resolve(Buffer.concat(chunks).toString("utf8")));
    req.on("error", reject);
  });
}

function pathOf(req) {
  try {
    return new URL(req.url || "/", "http://localhost").pathname;
  } catch {
    return "/";
  }
}

function perangkatDariPath(pathname, prefix) {
  if (!pathname.startsWith(prefix)) return "";
  const id = decodeURIComponent(pathname.slice(prefix.length).split("/")[0] || "");
  return ID_OK.test(id) ? id : "";
}

function izinkanTitip(id) {
  const now = Date.now();
  const row = depositHits.get(id) || [];
  const recent = row.filter((t) => now - t < 60_000);
  if (recent.length >= 180) return false;
  recent.push(now);
  depositHits.set(id, recent);
  return true;
}

function rapikanDaftar(value, batas) {
  if (!Array.isArray(value)) return [];
  return value.slice(0, batas).map((item) => (item && typeof item === "object" ? item : { nilai: item }));
}

function rapikanCandleKoin(value) {
  if (!Array.isArray(value)) return [];
  const out = [];
  for (const row of value.slice(-80)) {
    if (!row || typeof row !== "object") continue;
    const open = Number(row.open);
    const high = Number(row.high);
    const low = Number(row.low);
    const close = Number(row.close);
    if (!(open > 0 && high > 0 && low > 0 && close > 0)) continue;
    const time = Number(row.time);
    out.push({
      time: Number.isFinite(time) ? time : 0,
      open,
      high,
      low,
      close,
    });
  }
  return out;
}

function kunciKoin(value) {
  return String(value || "")
    .trim()
    .toUpperCase()
    .replace(/[^A-Z0-9]+/g, "");
}

function rapikanSinyal(item) {
  const src = item && typeof item === "object" ? item : {};
  const assetId = typeof src.assetId === "string" ? src.assetId.slice(0, 80) : src.assetId ?? null;
  const symbol = typeof src.symbol === "string" ? src.symbol.slice(0, 40) : src.symbol ?? null;
  const candleAssetId = typeof src.candleAssetId === "string" ? src.candleAssetId.slice(0, 80) : "";
  const candleSymbol = typeof src.candleSymbol === "string" ? src.candleSymbol.slice(0, 40) : "";
  const idSinyal = kunciKoin(assetId || symbol);
  const idCandle = kunciKoin(candleAssetId || candleSymbol);
  const candleMilikKoinIni = !idCandle || !idSinyal || idCandle === idSinyal || kunciKoin(candleSymbol) === kunciKoin(symbol);
  const candles = candleMilikKoinIni ? rapikanCandleKoin(src.candles) : [];
  return {
    assetId,
    symbol,
    bias: src.bias ?? null,
    grade: src.grade ?? null,
    confidence: src.confidence ?? null,
    entry: src.entry ?? null,
    takeProfit1: src.takeProfit1 ?? null,
    method: src.method ?? null,
    timeframe: src.timeframe ?? null,
    updatedAt: src.updatedAt ?? null,
    candleAssetId: assetId || symbol,
    candleSymbol: symbol || assetId,
    candles,
  };
}

function rapikanPayload(raw) {
  const src = raw && typeof raw === "object" ? raw : {};
  const sinyal = Array.isArray(src.sinyal) ? src.sinyal.slice(0, 80).map(rapikanSinyal) : [];
  return {
    versi: typeof src.versi === "string" ? src.versi.slice(0, 32) : "",
    diperbarui: typeof src.diperbarui === "string" ? src.diperbarui.slice(0, 40) : new Date().toISOString(),
    broker: typeof src.broker === "string" ? src.broker.slice(0, 32) : "",
    marketType: typeof src.marketType === "string" ? src.marketType.slice(0, 16) : "",
    koin: rapikanDaftar(src.koin, 900),
    harga: src.harga && typeof src.harga === "object" ? src.harga : {},
    sinyal,
    rencana: rapikanDaftar(src.rencana, 80),
  };
}

function sinyalKoin(data, symbol, method) {
  const rows = Array.isArray(data?.sinyal) ? data.sinyal : [];
  const metode = String(method || "").trim().toLowerCase();
  const cocok = rows.filter((item) => cocokSimbol(item, symbol));
  if (metode) {
    const sama = cocok.find((item) => String(item?.method || "").trim().toLowerCase() === metode);
    if (sama) return sama;
  }
  return cocok[0] || null;
}

async function bacaTitipan(id) {
  const rows = await sql("select payload, updated_at from titipan where id = $1", [id]);
  if (!rows.length) return null;
  const payload = rows[0].payload;
  return typeof payload === "string" ? JSON.parse(payload) : payload;
}

async function tulisTitipan(id, payload) {
  await sql(
    `insert into titipan (id, payload, updated_at)
     values ($1, $2::jsonb, now())
     on conflict (id) do update set payload = excluded.payload, updated_at = now()`,
    [id, JSON.stringify(payload)],
  );
}

function angkaSah(value) {
  const n = Number(value);
  return Number.isFinite(n) ? n : 0;
}

function sahkanRencanaPendamping(item) {
  if (!item || typeof item !== "object") return null;
  const status = String(item.status || "waiting").trim().toLowerCase();
  if (status && status !== "layak" && status !== "waiting" && status !== "active") return null;
  const symbol = String(item.symbol || item.assetId || "").trim();
  const method = String(item.method || item.metode || "").trim().toLowerCase();
  if (!symbol || !["scalping", "intraday", "swing"].includes(method)) return null;
  const entry = angkaSah(item.entry);
  const stopLoss = angkaSah(item.stopLoss ?? item.sl);
  const takeProfit1 = angkaSah(item.takeProfit1 ?? item.tp1);
  const takeProfit2 = angkaSah(item.takeProfit2 ?? item.tp2);
  const takeProfit3 = angkaSah(item.takeProfit3 ?? item.tp3);
  if (!(entry > 0 && stopLoss > 0 && takeProfit1 > 0 && takeProfit2 > 0 && takeProfit3 > 0)) return null;
  let side = String(item.side || "").trim().toLowerCase();
  const order = String(item.orderKind || "").trim().toUpperCase();
  if (!side) side = order.startsWith("SELL") ? "short" : order.startsWith("BUY") ? "long" : "";
  if (!side) side = stopLoss < entry ? "long" : stopLoss > entry ? "short" : "";
  if (side !== "long" && side !== "short") return null;
  if (side === "long" && !(stopLoss < entry && takeProfit1 > entry && takeProfit2 > takeProfit1 && takeProfit3 > takeProfit2)) return null;
  if (side === "short" && !(stopLoss > entry && takeProfit1 < entry && takeProfit2 < takeProfit1 && takeProfit3 < takeProfit2)) return null;
  const riskReward = Math.abs(takeProfit1 - entry) / Math.abs(entry - stopLoss);
  if (riskReward + 1e-8 < 1.8) return null;
  return {
    source: "ai",
    sourceLabel: "Pendamping",
    status: "waiting",
    tp1Hit: false,
    symbol,
    assetId: String(item.assetId || "").trim() || null,
    method,
    side,
    orderKind: String(item.orderKind || (side === "short" ? "SELL LIMIT" : "BUY LIMIT")).slice(0, 24),
    entry,
    stopLoss,
    takeProfit1,
    takeProfit2,
    takeProfit3,
    riskReward,
    lockedAt: angkaSah(item.lockedAt) || Date.now(),
    expiresAt: angkaSah(item.expiresAt) || null,
    alasan: String(item.alasan || "Rencana dari AI Pendamping.").slice(0, 400),
  };
}

function rapikanPendamping(raw) {
  const src = raw && typeof raw === "object" ? raw : {};
  const masuk = Array.isArray(src.rencana)
    ? src.rencana
    : Array.isArray(src.rencanaStatis)
      ? src.rencanaStatis
      : src.symbol
        ? [src]
        : [];
  const rencana = [];
  let ditolak = 0;
  for (const item of masuk.slice(0, 40)) {
    const plan = sahkanRencanaPendamping(item);
    if (plan) rencana.push(plan);
    else ditolak += 1;
  }
  return {
    versi: 1,
    sumber: "ai-pendamping-pasar",
    diperbarui: typeof src.diperbarui === "string" ? src.diperbarui.slice(0, 40) : new Date().toISOString(),
    rencana,
    ditolak,
  };
}

async function bacaPendamping(id) {
  const rows = await sql("select payload, updated_at from pendamping where id = $1", [id]);
  if (!rows.length) return null;
  const payload = rows[0].payload;
  return typeof payload === "string" ? JSON.parse(payload) : payload;
}

async function tulisPendamping(id, payload) {
  await sql(
    `insert into pendamping (id, payload, updated_at)
     values ($1, $2::jsonb, now())
     on conflict (id) do update set payload = excluded.payload, updated_at = now()`,
    [id, JSON.stringify(payload)],
  );
}

function teksJson(value) {
  return JSON.stringify(value, null, 2);
}

function cocokSimbol(item, symbol) {
  const want = String(symbol || "")
    .trim()
    .toUpperCase()
    .replace(/[^A-Z0-9]+/g, "");
  if (!want) return false;
  const keys = [item?.symbol, item?.assetId, item?.id, item?.pair, item?.koin];
  return keys.some((value) =>
    String(value || "")
      .trim()
      .toUpperCase()
      .replace(/[^A-Z0-9]+/g, "")
      .includes(want),
  );
}

function alatMcp() {
  return [
    {
      name: "daftar_sinyal",
      description: "Daftar sinyal yang dititipkan aplikasi Analisis Pasar AI.",
      inputSchema: { type: "object", properties: {} },
    },
    {
      name: "daftar_rencana",
      description: "Daftar rencana statis yang dititipkan aplikasi Analisis Pasar AI.",
      inputSchema: { type: "object", properties: {} },
    },
    {
      name: "baca_sinyal",
      description: "Baca sinyal satu koin atau aset dari titipan aplikasi.",
      inputSchema: {
        type: "object",
        properties: { symbol: { type: "string" } },
        required: ["symbol"],
      },
    },
    {
      name: "baca_rencana",
      description: "Baca rencana statis satu koin atau aset dari titipan aplikasi.",
      inputSchema: {
        type: "object",
        properties: { symbol: { type: "string" } },
        required: ["symbol"],
      },
    },
    {
      name: "daftar_koin_broker",
      description: "Daftar koin broker yang sedang dipilih di aplikasi.",
      inputSchema: { type: "object", properties: {} },
    },
    {
      name: "harga_live",
      description: "Cek harga live satu koin dari titipan aplikasi.",
      inputSchema: {
        type: "object",
        properties: { symbol: { type: "string" } },
        required: ["symbol"],
      },
    },
    {
      name: "nilai_sinyal",
      description: "Nilai satu koin dari candle metode yang benar-benar ada. Jangan mengarang sinyal. Jika data kurang, jangan buat rencana. R:R ke TP1 minimal 1,80.",
      inputSchema: {
        type: "object",
        properties: {
          symbol: { type: "string" },
          bias: { type: "string" },
          method: { type: "string" },
          livePrice: { type: "number" },
        },
        required: ["symbol"],
      },
    },
    {
      name: "daftar_analisa_siaga",
      description: "Baca hasil analisa siaga server. Analisa ini tetap jalan saat chat ditutup, hanya dari data candle yang ada.",
      inputSchema: { type: "object", properties: {} },
    },
    {
      name: "titip_rencana_pendamping",
      description: "Titipkan rencana statis AI Pendamping. Tidak menimpa titipan pasar. Jangan mengarang sinyal. R:R ke TP1 minimal 1,80. Server ini tidak mengirim notifikasi.",
      inputSchema: {
        type: "object",
        properties: { rencana: { type: "array" }, rencanaStatis: { type: "array" } },
      },
    },
    {
      name: "daftar_rencana_pendamping",
      description: "Baca rencana statis yang dititipkan AI Pendamping. Terpisah dari titipan pasar.",
      inputSchema: { type: "object", properties: {} },
    },
  ];
}

function hargaTitipan(data, symbol) {
  const want = String(symbol || "")
    .trim()
    .toUpperCase()
    .replace(/[^A-Z0-9]+/g, "");
  const maps = [data?.harga, ...(data?.sinyal || []).map((item) => ({ [item?.symbol || item?.assetId || ""]: item?.price ?? item?.entry }))];
  for (const map of maps) {
    if (!map || typeof map !== "object") continue;
    for (const [key, value] of Object.entries(map)) {
      const compact = String(key || "")
        .toUpperCase()
        .replace(/[^A-Z0-9]+/g, "");
      const harga = Number(value);
      if (compact && want && (compact === want || compact.includes(want) || want.includes(compact)) && harga > 0) return harga;
    }
  }
  const sinyal = (data?.sinyal || []).find((item) => cocokSimbol(item, symbol));
  const harga = Number(sinyal?.price ?? sinyal?.entry);
  return harga > 0 ? harga : 0;
}

function koinDiBroker(data, symbol) {
  const koin = Array.isArray(data?.koin) ? data.koin : [];
  if (koin.length === 0) return true;
  return koin.some((item) => cocokSimbol(item, symbol));
}

async function nilaiSinyalTitipan(data, symbol, args) {
  const nama = String(symbol || "").trim();
  if (!nama) return JSON.stringify({ jebakan: true, keputusan: "tunggu", alasan: "Nama koin kosong." });
  if (!koinDiBroker(data, nama)) {
    return JSON.stringify({
      jebakan: true,
      keputusan: "tunggu",
      alasan: "Koin tidak ada di daftar broker yang dipilih.",
      symbol: nama,
      broker: data?.broker || "",
    });
  }
  const method = ["scalping", "intraday", "swing"].includes(args?.method) ? args.method : "intraday";
  const sinyal = sinyalKoin(data, nama, method);
  const candles = Array.isArray(sinyal?.candles) ? sinyal.candles : [];
  if (candles.length < 35) {
    return JSON.stringify({
      jebakan: true,
      keputusan: "tunggu",
      alasan: "Candle aktif koin ini belum ada di titipan. Rencana tidak dibuat.",
      symbol: nama,
      method,
      jumlahCandle: candles.length,
    });
  }
  const hasil = susunDariCandle(candles, method);
  hasil.jumlahCandle = candles.length;
  hasil.hargaLive = hasil.hargaLive || candles[candles.length - 1].close;
  if (!hasil.layak) {
    return JSON.stringify({
      jebakan: true,
      keputusan: "tunggu",
      alasan: hasil.alasan,
      symbol: nama,
      method,
      hargaLive: hasil.hargaLive || 0,
      jumlahCandle: hasil.jumlahCandle || 0,
    });
  }
  const bias = String(args?.bias || "").toUpperCase();
  if (bias.includes("SELL") && hasil.side !== "short") {
    return JSON.stringify({ jebakan: true, keputusan: "tunggu", alasan: "Arah candle tidak cocok dengan sinyal SELL.", symbol: nama, method });
  }
  if (bias.includes("BUY") && hasil.side !== "long") {
    return JSON.stringify({ jebakan: true, keputusan: "tunggu", alasan: "Arah candle tidak cocok dengan sinyal BUY.", symbol: nama, method });
  }
  return JSON.stringify({
    jebakan: false,
    keputusan: "rilis",
    alasan: hasil.alasan,
    symbol: nama,
    broker: data?.broker || "",
    method,
    hargaLive: hasil.hargaLive,
    side: hasil.side,
    orderKind: hasil.side === "short" ? "SELL LIMIT" : "BUY LIMIT",
    entry: hasil.entry,
    stopLoss: hasil.stopLoss,
    takeProfit1: hasil.takeProfit1,
    takeProfit2: hasil.takeProfit2,
    takeProfit3: hasil.takeProfit3,
    riskReward: hasil.riskReward,
  });
}

function simbolDariArgs(args) {
  if (!args || typeof args !== "object") return "";
  for (const key of ["symbol", "coin", "asset", "pair", "ticker", "query", "q", "koin"]) {
    const value = String(args[key] || "").trim();
    if (value) return value;
  }
  return "";
}

async function jalankanAlat(id, name, args) {
  if (name === "titip_rencana_pendamping") {
    const payload = rapikanPendamping(args || {});
    await tulisPendamping(id, payload);
    return teksJson({ ok: true, diterima: payload.rencana.length, ditolak: payload.ditolak, rencana: payload.rencana });
  }
  if (name === "daftar_rencana_pendamping") {
    const dataPendamping = await bacaPendamping(id);
    return dataPendamping?.rencana?.length
      ? teksJson({ diperbarui: dataPendamping.diperbarui, jumlah: dataPendamping.rencana.length, rencana: dataPendamping.rencana })
      : "Belum ada rencana AI Pendamping yang dititipkan.";
  }
  const data = await bacaTitipan(id);
  if (!data) return "Belum ada titipan dari aplikasi. Nyalakan MCP jarak jauh di Pengaturan, lalu biarkan aplikasi terbuka sebentar.";
  if (name === "daftar_sinyal") {
    return data.sinyal?.length
      ? teksJson({ diperbarui: data.diperbarui, jumlah: data.sinyal.length, sinyal: data.sinyal })
      : "Belum ada sinyal Grade A/B yang dititipkan.";
  }
  if (name === "daftar_rencana") {
    return data.rencana?.length
      ? teksJson({ diperbarui: data.diperbarui, jumlah: data.rencana.length, rencana: data.rencana })
      : "Belum ada rencana statis yang dititipkan.";
  }
  if (name === "daftar_koin_broker") {
    return teksJson({
      broker: data.broker || "",
      marketType: data.marketType || "",
      jumlah: data.koin?.length || 0,
      koin: data.koin || [],
    });
  }
  if (name === "daftar_analisa_siaga") {
    const rows = await sql("select payload, updated_at from siaga where id = $1", [id]);
    if (!rows.length) return "Belum ada analisa siaga untuk perangkat ini.";
    const payload = typeof rows[0].payload === "string" ? JSON.parse(rows[0].payload) : rows[0].payload;
    return teksJson(payload);
  }
  const symbol = simbolDariArgs(args);
  if (!symbol) return "Simbol kosong.";
  if (name === "harga_live") {
    const harga = hargaTitipan(data, symbol);
    return harga > 0 ? `Harga live ${symbol}: ${harga}` : `Harga live ${symbol} belum tersedia.`;
  }
  if (name === "nilai_sinyal") return nilaiSinyalTitipan(data, symbol, args);
  if (name === "baca_sinyal") {
    const hit = (data.sinyal || []).filter((item) => cocokSimbol(item, symbol));
    return hit.length ? teksJson(hit) : `Tidak ada sinyal untuk ${symbol}.`;
  }
  if (name === "baca_rencana") {
    const hit = (data.rencana || []).filter((item) => cocokSimbol(item, symbol));
    return hit.length ? teksJson(hit) : `Tidak ada rencana untuk ${symbol}.`;
  }
  return "Alat MCP tidak dikenal.";
}

function rpcResult(id, result) {
  return { jsonrpc: "2.0", id, result };
}

async function tanganiRpc(perangkat, rpc) {
  const method = rpc?.method;
  const id = Object.prototype.hasOwnProperty.call(rpc || {}, "id") ? rpc.id : null;
  if (method === "initialize") {
    return rpcResult(id, {
      protocolVersion: "2024-11-05",
      capabilities: { tools: {} },
      serverInfo: { name: "Analisis Pasar AI MCP jarak jauh", version: "2.12.37" },
      instructions:
        "Server ini tetap menganalisa saat chat ditutup. Analisa hanya dari candle dan harga yang benar-benar ada. Jangan mengarang sinyal. Jika data kurang, jangan buat rencana. Rencana statis memakai struktur candle metode dan R:R ke TP1 minimal 1,80. Notifikasi pasar tetap dari aplikasi Android, bukan dari server ini.",
    });
  }
  if (method === "notifications/initialized") return {};
  if (method === "tools/list") return rpcResult(id, { tools: alatMcp() });
  if (method === "tools/call") {
    const name = String(rpc?.params?.name || "").trim();
    const text = await jalankanAlat(perangkat, name, rpc?.params?.arguments || {});
    return rpcResult(id, { content: [{ type: "text", text }] });
  }
  if (method === "ping") return rpcResult(id, {});
  return {
    jsonrpc: "2.0",
    id,
    error: { code: -32601, message: "Metode tidak dikenal" },
  };
}

async function tangani(req, res) {
  const pathname = pathOf(req);
  if (req.method === "OPTIONS") {
    res.writeHead(204, cors());
    res.end();
    return;
  }

  if (pathname === "/" || pathname === "/index.html") {
    const html = await readFile(new URL("./index.html", import.meta.url), "utf8");
    res.writeHead(200, { "Content-Type": "text/html; charset=utf-8", ...cors() });
    res.end(html);
    return;
  }

  if (pathname === "/sehat") {
    const status = await siagaJikaPerlu();
    send(res, 200, {
      ok: true,
      nama: "mcp-jarak-jauh",
      siaga: true,
      siagaTerakhir: status.siagaTerakhir,
      siagaPutaran: status.siagaPutaran,
      siagaGalat: status.siagaGalat,
    });
    return;
  }

  if (pathname === "/og.jpg") {
    const img = await readFile(new URL("./og.jpg", import.meta.url));
    res.writeHead(200, { "Content-Type": "image/jpeg", "Content-Length": img.length, ...cors() });
    res.end(img);
    return;
  }

  const titipPendampingId = perangkatDariPath(pathname, "/titip-pendamping/");
  if (titipPendampingId) {
    if (req.method === "GET") {
      const data = await bacaPendamping(titipPendampingId);
      send(res, 200, data || { versi: 1, sumber: "ai-pendamping-pasar", rencana: [] });
      return;
    }
    if (req.method !== "POST") {
      send(res, 405, { error: "method" });
      return;
    }
    if (!izinkanTitip(titipPendampingId)) {
      send(res, 429, { error: "terlalu_sering" });
      return;
    }
    let raw;
    try {
      raw = JSON.parse((await readBody(req)) || "{}");
    } catch {
      send(res, 400, { error: "json" });
      return;
    }
    const payload = rapikanPendamping(raw);
    await tulisPendamping(titipPendampingId, payload);
    send(res, 200, {
      ok: true,
      id: titipPendampingId,
      diterima: payload.rencana.length,
      ditolak: payload.ditolak,
    });
    return;
  }

  const titipId = perangkatDariPath(pathname, "/titip/");
  if (titipId) {
    if (req.method === "GET") {
      const data = await bacaTitipan(titipId);
      send(res, 200, data || { versi: "", sinyal: [], rencana: [], koin: [] });
      return;
    }
    if (req.method !== "POST") {
      send(res, 405, { error: "method" });
      return;
    }
    if (!izinkanTitip(titipId)) {
      send(res, 429, { error: "terlalu_sering" });
      return;
    }
    let raw;
    try {
      raw = JSON.parse((await readBody(req)) || "{}");
    } catch {
      send(res, 400, { error: "json" });
      return;
    }
    const payload = rapikanPayload(raw);
    await tulisTitipan(titipId, payload);
    send(res, 200, {
      ok: true,
      id: titipId,
      sinyal: payload.sinyal.length,
      rencana: payload.rencana.length,
    });
    return;
  }

  const mcpId = perangkatDariPath(pathname, "/mcp/");
  if (mcpId) {
    if (req.method === "GET") {
      const data = await bacaTitipan(mcpId);
      send(res, 200, {
        ok: true,
        mcp: true,
        perangkat: mcpId,
        adaTitipan: !!data,
        diperbarui: data?.diperbarui || null,
        sinyal: data?.sinyal?.length || 0,
        rencana: data?.rencana?.length || 0,
      });
      return;
    }
    if (req.method !== "POST") {
      send(res, 405, { error: "method" });
      return;
    }
    let rpc;
    try {
      rpc = JSON.parse((await readBody(req)) || "{}");
    } catch {
      send(res, 400, { jsonrpc: "2.0", error: { code: -32700, message: "JSON tidak sah" } });
      return;
    }
    const handled = await tanganiRpc(mcpId, rpc);
    send(res, 200, handled, { "Mcp-Session-Id": mcpId });
    return;
  }

  send(res, 404, { error: "tidak_ada" });
}

const server = createServer((req, res) => {
  tangani(req, res).catch(() => {
    if (!res.headersSent) send(res, 500, { error: "gagal" });
  });
});

async function bacaSiaga(id, payload) {
  const koin = daftarKoinTitipan(payload);
  if (!koin.length) {
    return {
      diperbarui: new Date().toISOString(),
      alasan: "Belum ada daftar koin dari aplikasi. Analisa tidak dikarang.",
      hasil: [],
    };
  }
  const mulai = kursorSiaga.get(id) || 0;
  const pilih = [];
  for (let i = 0; i < Math.min(SIAGA_KOIN, koin.length); i += 1) {
    pilih.push(koin[(mulai + i) % koin.length]);
  }
  kursorSiaga.set(id, (mulai + pilih.length) % koin.length);
  const hasil = [];
  for (const item of pilih) {
    for (const method of ["scalping", "intraday", "swing"]) {
      hasil.push(await analisaKoin(item, method, "crypto"));
    }
  }
  return {
    diperbarui: new Date().toISOString(),
    broker: payload?.broker || "",
    marketType: payload?.marketType || "",
    jumlahKoin: koin.length,
    hasil,
  };
}

async function tulisSiaga(id, payload) {
  await sql(
    `insert into siaga (id, payload, updated_at)
     values ($1, $2::jsonb, now())
     on conflict (id) do update set payload = excluded.payload, updated_at = now()`,
    [id, JSON.stringify(payload)],
  );
}

async function putaranSiaga() {
  if (siagaJalan) return;
  siagaJalan = true;
  try {
    const rows = await sql("select id, payload from titipan");
    for (const row of rows) {
      const payload = typeof row.payload === "string" ? JSON.parse(row.payload) : row.payload;
      const hasil = await bacaSiaga(row.id, payload);
      await tulisSiaga(row.id, hasil);
    }
    siagaPutaran += 1;
    siagaTerakhir = new Date().toISOString();
    siagaGalat = null;
    await sql(
      `insert into siaga_status (id, putaran, galat, updated_at)
       values ('utama', $1, null, now())
       on conflict (id) do update set putaran = excluded.putaran, galat = null, updated_at = now()`,
      [siagaPutaran],
    );
  } catch (error) {
    siagaGalat = String(error?.message || error).slice(0, 240);
    console.log("siaga gagal", siagaGalat);
    try {
      await sql(
        `insert into siaga_status (id, putaran, galat, updated_at)
         values ('utama', $1, $2, now())
         on conflict (id) do update set galat = excluded.galat, updated_at = now()`,
        [siagaPutaran, siagaGalat],
      );
    } catch {}
  } finally {
    siagaJalan = false;
  }
}

async function statusSiaga() {
  try {
    const rows = await sql("select putaran, galat, updated_at from siaga_status where id = 'utama'");
    if (rows.length) {
      return {
        siagaPutaran: Number(rows[0].putaran) || siagaPutaran,
        siagaTerakhir: rows[0].updated_at ? new Date(rows[0].updated_at).toISOString() : siagaTerakhir,
        siagaGalat: rows[0].galat || siagaGalat,
      };
    }
  } catch (error) {
    siagaGalat = String(error?.message || error).slice(0, 240);
  }
  return { siagaPutaran, siagaTerakhir, siagaGalat };
}

async function siagaJikaPerlu() {
  const status = await statusSiaga();
  const umur = status.siagaTerakhir ? Date.now() - Date.parse(status.siagaTerakhir) : Infinity;
  if (!Number.isFinite(umur) || umur >= SIAGA_MS) await putaranSiaga();
  return statusSiaga();
}

server.listen(PORT, "0.0.0.0", () => {
  console.log(`mcp-jarak-jauh listen ${PORT}`);
  putaranSiaga().catch(() => {});
  setInterval(() => {
    putaranSiaga().catch(() => {});
  }, SIAGA_MS);
});
