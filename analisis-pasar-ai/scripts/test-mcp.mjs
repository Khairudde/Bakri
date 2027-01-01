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
if (!js.includes("Buat MCP server")) throw new Error("tombol Buat MCP server tidak ada");
if (!js.includes("Catatan MCP untuk analisis koin")) throw new Error("prompt rencana belum memakai MCP");
if (!js.includes("MCP ·")) throw new Error("tampilan rencana belum menampilkan MCP");

const candles = [
  { open: 100, high: 110, low: 99, close: 105 },
  { open: 105, high: 112, low: 104, close: 108 },
];

const sandbox = {
  Date,
  APA_VERSI: "2.12.23",
  mcpBawaanHidup: false,
  cacheMcpKoin: {},
  de: [{ id: "btc-usd", symbol: "BTC/USD", yahoo: "BTC-USD", binanceSymbol: "BTCUSDT" }],
  Cm: () => [],
  asetKoinBroker: () => null,
  or: () => "spot",
  gp: async () => ({ candles }),
  es: () => false,
  ts: () => null,
  Ca: () => false,
  wa: () => ({ model: "uji" }),
  vo: async () => "tidak dipakai",
  ya: async () => ({}),
  h: { isNativePlatform: () => false },
  McpServer: {
    buat: async () => ({ aktif: true, url: "", port: 0 }),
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
    extract("urlMcpSah"),
    extract("urlMcpLokal"),
    extract("kunciSimbolMcp"),
    extract("bacaRpcMcp"),
    extract("teksAlatMcp"),
    extract("pilihAlatMcp"),
    extract("argumenAlatMcp"),
    extract("alatMcpBawaan"),
    extract("daftarAsetMcp"),
    extract("cariAsetMcp"),
    extract("ringkasCandleMcp"),
    extract("dataPasarKoinMcp"),
    extract("mintaTeksAiMcp"),
    extract("analisisKoinMcpBawaan"),
    extract("tanganiMcpBawaan"),
    extract("buatMcpServerAplikasi"),
    extract("kirimMcpBawaan"),
    extract("ambilAnalisisMcp"),
    "this.ambilAnalisisMcp = ambilAnalisisMcp; this.tanganiMcpBawaan = tanganiMcpBawaan; this.buatMcpServerAplikasi = buatMcpServerAplikasi; this.urlMcpSah = urlMcpSah;",
  ].join("\n"),
  sandbox,
);

if (sandbox.urlMcpSah("http://example.com")) throw new Error("http luar tidak boleh dipakai");

const created = await sandbox.buatMcpServerAplikasi();
if (!created.aktif) throw new Error("tombol harus membuat MCP server aplikasi");

const listed = await sandbox.tanganiMcpBawaan(
  { provider: "openai", openaiKey: "" },
  { jsonrpc: "2.0", id: 2, method: "tools/list", params: {} },
);
const names = (listed.result.tools || []).map((tool) => tool.name);
if (!names.includes("analisis_koin") || !names.includes("data_pasar_koin")) {
  throw new Error("MCP bawaan harus punya alat analisis koin");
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
  { provider: "openai", openaiKey: "", mcpBawaanAktif: false, mcpServerUrl: "", mcpToken: "" },
  "BTC/USD",
);
if (!String(note).includes("BTC/USD") && !String(note).includes("Data pasar")) {
  throw new Error(`analisis tanpa URL MCP gagal: ${note}`);
}
if (String(note).includes("https")) {
  throw new Error("analisis tidak boleh meminta URL MCP luar");
}

console.log("OK  MCP bawaan jalan tanpa URL luar dan tombol membuat server aplikasi");
