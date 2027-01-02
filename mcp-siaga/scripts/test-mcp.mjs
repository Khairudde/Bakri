import { spawn } from "node:child_process";
import { setTimeout as delay } from "node:timers/promises";

const port = 18787;
const id = "ujiPerangkatMcp01";
const child = spawn(process.execPath, ["server.js"], {
  cwd: new URL("..", import.meta.url),
  env: { ...process.env, PORT: String(port), NODE_ENV: "production" },
  stdio: ["ignore", "pipe", "pipe"],
});

async function waitReady() {
  for (let i = 0; i < 40; i += 1) {
    try {
      const res = await fetch(`http://127.0.0.1:${port}/sehat`);
      if (res.ok) return;
    } catch {}
    await delay(150);
  }
  throw new Error("server tidak siap");
}

async function rpc(method, params, rpcId) {
  const res = await fetch(`http://127.0.0.1:${port}/mcp/${id}`, {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
      Accept: "application/json, text/event-stream",
    },
    body: JSON.stringify({ jsonrpc: "2.0", id: rpcId, method, params }),
  });
  if (!res.ok) throw new Error(`HTTP ${res.status}`);
  return res.json();
}

try {
  await waitReady();
  const candleBtc = Array.from({ length: 40 }, (_, i) => ({ time: i, open: 100 + i, high: 101 + i, low: 99 + i, close: 100.5 + i }));
  const candleDoge = Array.from({ length: 40 }, (_, i) => ({ time: i, open: 0.2 + i * 0.001, high: 0.21 + i * 0.001, low: 0.19 + i * 0.001, close: 0.205 + i * 0.001 }));
  const titip = await fetch(`http://127.0.0.1:${port}/titip/${id}`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      versi: "2.12.37", broker: "bybit", marketType: "futures", koin: [{ symbol: "BTC/USD" }, { symbol: "ETH/USD" }, { symbol: "DOGE/USD" }], harga: { "BTC/USD": 100, "ETH/USD": 20 },
      diperbarui: "2027-01-01T00:00:00.000Z",
      sinyal: [
        { assetId: "bitcoin", symbol: "BTC/USD", bias: "BUY", grade: "A", entry: 100, method: "intraday", candleAssetId: "bitcoin", candleSymbol: "BTC/USD", candles: candleBtc },
        { assetId: "dogecoin", symbol: "DOGE/USD", bias: "BUY", grade: "A", entry: 0.2, method: "intraday", candleAssetId: "bitcoin", candleSymbol: "BTC/USD", candles: candleBtc },
      ],
      rencana: [{ symbol: "BTC/USD", method: "intraday", entry: 99, stopLoss: 95 }],
    }),
  });
  if (!titip.ok) throw new Error("titip gagal");
  const bacaTitip = await fetch(`http://127.0.0.1:${port}/titip/${id}`);
  const isiTitip = await bacaTitip.json();
  const btc = isiTitip.sinyal?.find((item) => item.symbol === "BTC/USD");
  const doge = isiTitip.sinyal?.find((item) => item.symbol === "DOGE/USD");
  if (!btc?.candles?.length || btc.candles[0].close !== candleBtc[0].close) throw new Error("candle BTC tidak tersimpan");
  if (doge?.candles?.length) throw new Error("candle BTC tidak boleh menempel di DOGE");
  const titipDoge = await fetch(`http://127.0.0.1:${port}/titip/${id}`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      versi: "2.12.37", broker: "bybit", marketType: "futures", koin: [{ symbol: "BTC/USD" }, { symbol: "ETH/USD" }, { symbol: "DOGE/USD" }],
      diperbarui: "2027-01-01T00:00:01.000Z",
      sinyal: [
        { assetId: "bitcoin", symbol: "BTC/USD", bias: "BUY", grade: "A", entry: 100, method: "intraday", candleAssetId: "bitcoin", candles: candleBtc },
        { assetId: "dogecoin", symbol: "DOGE/USD", bias: "BUY", grade: "A", entry: 0.2, method: "intraday", candleAssetId: "dogecoin", candles: candleDoge },
      ],
      rencana: [{ symbol: "BTC/USD", method: "intraday", entry: 99, stopLoss: 95 }],
    }),
  });
  if (!titipDoge.ok) throw new Error("titip doge gagal");

  const init = await rpc("initialize", { protocolVersion: "2024-11-05", capabilities: {}, clientInfo: { name: "uji", version: "1" } }, 1);
  if (init.result?.serverInfo?.name !== "Analisis Pasar AI MCP jarak jauh") {
    throw new Error("initialize gagal");
  }
  const listed = await rpc("tools/list", {}, 2);
  const names = (listed.result?.tools || []).map((tool) => tool.name);
  for (const need of ["daftar_sinyal", "daftar_rencana", "baca_sinyal", "baca_rencana", "daftar_koin_broker", "harga_live", "nilai_sinyal", "daftar_analisa_siaga", "titip_rencana_pendamping", "daftar_rencana_pendamping"]) {
    if (!names.includes(need)) throw new Error(`alat ${need} hilang`);
  }
  const sinyal = await rpc("tools/call", { name: "baca_sinyal", arguments: { symbol: "BTC/USD" } }, 3);
  const teksSinyal = String(sinyal.result?.content?.[0]?.text || "");
  if (!teksSinyal.includes("BTC/USD") || !teksSinyal.includes('"candles"')) {
    throw new Error("baca_sinyal gagal");
  }
  const daftar = await rpc("tools/call", { name: "daftar_sinyal", arguments: {} }, 30);
  const teksDaftar = String(daftar.result?.content?.[0]?.text || "");
  if (!teksDaftar.includes("DOGE/USD") || !teksDaftar.includes(String(candleDoge[0].close)) || !teksDaftar.includes(String(candleBtc[0].close))) {
    throw new Error("daftar_sinyal harus membawa candle tiap koin");
  }
  const rencana = await rpc("tools/call", { name: "daftar_rencana", arguments: {} }, 4);
  if (!String(rencana.result?.content?.[0]?.text || "").includes("intraday")) {
    throw new Error("daftar_rencana gagal");
  }
  const broker = await rpc("tools/call", { name: "daftar_koin_broker", arguments: {} }, 5);
  if (!String(broker.result?.content?.[0]?.text || "").includes("ETH/USD")) throw new Error("daftar broker gagal");
  const nilai = await rpc("tools/call", { name: "nilai_sinyal", arguments: { symbol: "ETH/USD", bias: "BUY", method: "intraday" } }, 6);
  const teksNilai = String(nilai.result?.content?.[0]?.text || "");
  if (!teksNilai.includes("jebakan") || !teksNilai.includes("alasan")) {
    throw new Error("nilai_sinyal ETH gagal: " + teksNilai);
  }
  if (teksNilai.includes('"jebakan":false') && !teksNilai.includes("riskReward")) {
    throw new Error("rencana tanpa R:R");
  }
  const luar = await rpc("tools/call", { name: "nilai_sinyal", arguments: { symbol: "DOGE/USD", bias: "BUY", livePrice: 1 } }, 7);
  if (!String(luar.result?.content?.[0]?.text || "").includes("jebakan")) throw new Error("koin di luar broker harus ditahan");
  const titipPendamping = await fetch(`http://127.0.0.1:${port}/titip-pendamping/${id}`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      rencanaStatis: [
        { symbol: "BTC/USD", method: "intraday", side: "long", entry: 100, stopLoss: 95, takeProfit1: 110, takeProfit2: 115, takeProfit3: 120, status: "waiting" },
        { symbol: "ETH/USD", method: "intraday", side: "long", entry: 20, stopLoss: 19, takeProfit1: 20.5, takeProfit2: 21, takeProfit3: 22, status: "waiting" },
      ],
    }),
  });
  if (!titipPendamping.ok) throw new Error("titip pendamping gagal");
  const hasilPendamping = await titipPendamping.json();
  if (hasilPendamping.diterima !== 1 || hasilPendamping.ditolak !== 1) throw new Error("saringan R:R pendamping gagal");
  const bacaPendamping = await fetch(`http://127.0.0.1:${port}/titip-pendamping/${id}`);
  const isiPendamping = await bacaPendamping.json();
  if (!isiPendamping.rencana?.some((item) => item.symbol === "BTC/USD")) throw new Error("baca titip-pendamping gagal");
  const titipPasar = await fetch(`http://127.0.0.1:${port}/mcp/${id}`);
  const isiPasar = await titipPasar.json();
  if (isiPasar.sinyal !== 2 || isiPasar.rencana !== 1) throw new Error("titipan pasar tertimpa");
  console.log("OK  MCP jarak jauh menitip dan membaca sinyal serta rencana");
} finally {
  child.kill("SIGTERM");
}
