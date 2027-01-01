import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import vm from "node:vm";

const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
const js = fs.readFileSync(path.join(root, "web/assets/index-CCey3naB.js"), "utf8");

function extract(name) {
  const start = js.indexOf(`function ${name}(`);
  const startAsync = js.indexOf(`async function ${name}(`);
  const at = startAsync >= 0 && (start < 0 || startAsync < start) ? startAsync : start;
  if (at < 0) throw new Error(`fungsi ${name} tidak ada`);
  let i = js.indexOf("{", at);
  let depth = 0;
  let quote = "";
  for (; i < js.length; i += 1) {
    const ch = js[i];
    const prev = js[i - 1];
    if (quote) {
      if (ch === quote && prev !== "\\") quote = "";
      continue;
    }
    if (ch === "`" || ch === "'" || ch === '"') {
      quote = ch;
      continue;
    }
    if (ch === "{") depth += 1;
    else if (ch === "}") {
      depth -= 1;
      if (depth === 0) return js.slice(at, i + 1);
    }
  }
  throw new Error(`fungsi ${name} tidak tertutup`);
}

if (js.includes("placeholder: `https://mcp.example.com/mcp`")) {
  throw new Error("kolom URL MCP luar masih ada");
}
if (js.includes("Token MCP (opsional)")) {
  throw new Error("kolom token MCP masih ada");
}
if (!js.includes("Nyalakan MCP server")) throw new Error("tombol Nyalakan MCP server tidak ada");
if (!js.includes("Matikan MCP server")) throw new Error("tombol Matikan MCP server tidak ada");
if (!js.includes("e.mcpBawaanUrl")) throw new Error("URL MCP tidak ditampilkan");
if (!js.includes("Catatan MCP untuk analisis koin")) throw new Error("prompt rencana belum memakai MCP");
if (!js.includes("Nyalakan MCP jarak jauh")) throw new Error("tombol MCP jarak jauh tidak ada");
if (!js.includes("Matikan MCP jarak jauh")) throw new Error("tombol matikan MCP jarak jauh tidak ada");
if (!js.includes("e.mcpJarakJauhUrl")) throw new Error("URL MCP jarak jauh tidak ditampilkan");
if (!js.includes("MCP ·")) throw new Error("tampilan rencana belum menampilkan MCP");

const candles = [
  { open: 100, high: 110, low: 99, close: 105 },
  { open: 105, high: 112, low: 104, close: 108 },
];

const sandbox = {
  Date,
  APA_VERSI: "2.12.25",
  mcpBawaanHidup: false,
  mcpBawaanPortWeb: 17321,
  cacheMcpKoin: {},
  de: [{ id: "btc-usd", symbol: "BTC/USD", yahoo: "BTC-USD", binanceSymbol: "BTCUSDT" }],
  Cm: () => [],
  asetKoinBroker: () => null,
  or: () => "spot",
  gr: (e) => !e || e.category === "crypto" || String(e.yahoo || "").endsWith("-USD"),
  gp: async () => ({ candles }),
  es: () => false,
  ts: () => null,
  Ca: () => false,
  wa: () => ({ model: "uji" }),
  vo: async () => "tidak dipakai",
  ya: async () => ({}),
  h: { isNativePlatform: () => false },
  McpServer: {
    buat: async () => ({ aktif: true, url: "http://127.0.0.1:17321/mcp", port: 17321 }),
    hentikan: async () => ({ aktif: false, url: "", port: 0 }),
    status: async () => ({ aktif: false, url: "", port: 0 }),
  },
  kirimMcp: async () => {
    throw new Error("tidak boleh memanggil MCP luar");
  },
};
vm.createContext(sandbox);
vm.runInContext(
  [
    "var cacheMcpKoin = {};",
    "var mcpBawaanHidup = false;",
    "var mcpBawaanPortWeb = 17321;",
    "var konteksBrokerMcp = { exchange: `bybit`, marketType: `futures`, koin: [{ id: `btc-usd`, symbol: `BTC/USD`, yahoo: `BTC-USD`, binanceSymbol: `BTCUSDT`, category: `crypto` }, { id: `eth-usd`, symbol: `ETH/USD`, yahoo: `ETH-USD`, binanceSymbol: `ETHUSDT`, category: `crypto` }] };",
    extract("statusMcpWeb"),
    extract("urlMcpSah"),
    extract("urlMcpLokal"),
    extract("kunciSimbolMcp"),
    extract("bacaRpcMcp"),
    extract("teksAlatMcp"),
    extract("pilihAlatMcp"),
    extract("skorAlatCatatanMcp"),
    extract("argumenAlatMcp"),
    extract("alatMcpBawaan"),
    extract("namaKoinRencana"),
    extract("koinAdaDiBrokerMcp"),
    extract("atrCandleMcp"),
    extract("alasanJebakanMcp"),
    extract("batasMetodeMcp"),
    extract("strategiDariHargaMcp"),
    "async function nilaiSinyalMcpLokal(e){ return { jebakan:false, keputusan:`rilis`, symbol: e.symbol, hargaLive: 100, entry: 99, stopLoss: 97, takeProfit1: 103, takeProfit2: 105, takeProfit3: 107, riskReward: 1.8, side: `long` }; }",
    extract("daftarAsetMcp"),
    extract("cariAsetMcp"),
    extract("ringkasCandleMcp"),
    extract("dataPasarKoinMcp"),
    extract("mintaTeksAiMcp"),
    extract("analisisKoinMcpBawaan"),
    extract("tanganiMcpBawaan"),
    extract("hasilMcpAktif"),
    extract("buatMcpServerAplikasi"),
    extract("hentikanMcpServerAplikasi"),
    extract("statusMcpServerAplikasi"),
    extract("alihkanMcpServerAplikasi"),
    extract("kirimMcpBawaan"),
    extract("ambilAnalisisMcp"),
    "this.ambilAnalisisMcp = ambilAnalisisMcp; this.tanganiMcpBawaan = tanganiMcpBawaan; this.buatMcpServerAplikasi = buatMcpServerAplikasi; this.hentikanMcpServerAplikasi = hentikanMcpServerAplikasi; this.alihkanMcpServerAplikasi = alihkanMcpServerAplikasi; this.urlMcpSah = urlMcpSah;",
  ].join("\n"),
  sandbox,
);

if (sandbox.urlMcpSah("http://example.com")) throw new Error("http luar tidak boleh dipakai");

const created = await sandbox.buatMcpServerAplikasi();
if (!created.aktif) throw new Error("tombol harus membuat MCP server aplikasi");
if (!/^http:\/\/127\.0\.0\.1:\d+\/mcp$/.test(created.url)) {
  throw new Error(`URL MCP tidak tampil: ${created.url}`);
}

const listed = await sandbox.tanganiMcpBawaan(
  { provider: "openai", openaiKey: "" },
  { jsonrpc: "2.0", id: 2, method: "tools/list", params: {} },
);
const names = (listed.result.tools || []).map((tool) => tool.name);
if (!names.includes("analisis_koin") || !names.includes("data_pasar_koin")) {
  throw new Error("MCP bawaan harus punya alat analisis koin");
}
if (!names.includes("daftar_koin_broker") || !names.includes("harga_live") || !names.includes("nilai_sinyal")) {
  throw new Error("MCP bawaan harus scan broker, harga live, dan nilai sinyal");
}

const called = await sandbox.tanganiMcpBawaan(
  { provider: "openai", openaiKey: "" },
  {
    jsonrpc: "2.0",
    id: 3,
    method: "tools/call",
    params: { name: "data_pasar_koin", arguments: { symbol: "BTC/USD" } },
  },
);
if (!String(called.result.content[0].text).includes("BTC/USD")) {
  throw new Error("data pasar MCP bawaan gagal");
}

const note = await sandbox.ambilAnalisisMcp(
  {
    provider: "openai",
    openaiKey: "",
    mcpBawaanAktif: true,
    mcpBawaanUrl: created.url,
    mcpServerUrl: "",
    mcpToken: "",
  },
  "BTC/USD",
);
if (!String(note).includes("BTC/USD") && !String(note).includes("Data pasar")) {
  throw new Error(`analisis tanpa URL MCP gagal: ${note}`);
}
if (String(note).includes("https")) {
  throw new Error("analisis tidak boleh meminta URL MCP luar");
}

const stopped = await sandbox.alihkanMcpServerAplikasi(true);
if (stopped.aktif || stopped.url) throw new Error("tekan lagi harus mematikan MCP");

const skipped = await sandbox.ambilAnalisisMcp(
  { provider: "openai", openaiKey: "", mcpBawaanAktif: false, mcpServerUrl: "", mcpToken: "" },
  "BTC/USD",
);
if (skipped) throw new Error("MCP mati tidak boleh menganalisis koin");

console.log("OK  MCP nyala menampilkan URL, tekan lagi mematikan");
