import { createServer } from "node:http";
import { readFile } from "node:fs/promises";
import { sql } from "./db.js";

const PORT = Number(process.env.PORT || 8787);
const MAX_BODY = 200_000;
const ID_OK = /^[A-Za-z0-9_-]{16,80}$/;
const depositHits = new Map();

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
  if (recent.length >= 40) return false;
  recent.push(now);
  depositHits.set(id, recent);
  return true;
}

function rapikanDaftar(value, batas) {
  if (!Array.isArray(value)) return [];
  return value.slice(0, batas).map((item) => (item && typeof item === "object" ? item : { nilai: item }));
}

function rapikanPayload(raw) {
  const src = raw && typeof raw === "object" ? raw : {};
  return {
    versi: typeof src.versi === "string" ? src.versi.slice(0, 32) : "",
    diperbarui: typeof src.diperbarui === "string" ? src.diperbarui.slice(0, 40) : new Date().toISOString(),
    sinyal: rapikanDaftar(src.sinyal, 80),
    rencana: rapikanDaftar(src.rencana, 80),
  };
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
  ];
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
  const symbol = simbolDariArgs(args);
  if (!symbol) return "Simbol kosong.";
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
      serverInfo: { name: "Analisis Pasar AI MCP jarak jauh", version: "2.12.25" },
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
    send(res, 200, { ok: true, nama: "mcp-jarak-jauh" });
    return;
  }

  if (pathname === "/og.jpg") {
    const img = await readFile(new URL("./og.jpg", import.meta.url));
    res.writeHead(200, { "Content-Type": "image/jpeg", "Content-Length": img.length, ...cors() });
    res.end(img);
    return;
  }

  const titipId = perangkatDariPath(pathname, "/titip/");
  if (titipId) {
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

server.listen(PORT, "0.0.0.0", () => {
  console.log(`mcp-jarak-jauh listen ${PORT}`);
});
