import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import vm from "node:vm";

const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
const js = fs.readFileSync(path.join(root, "web/assets/index-CCey3naB.js"), "utf8");

function extract(name) {
  const start = js.indexOf(`function ${name}(`);
  if (start < 0) throw new Error(`fungsi ${name} tidak ada`);
  let i = js.indexOf("{", start);
  let depth = 0;
  for (; i < js.length; i += 1) {
    if (js[i] === "{") depth += 1;
    else if (js[i] === "}") {
      depth -= 1;
      if (depth === 0) return js.slice(start, i + 1);
    }
  }
  throw new Error(`fungsi ${name} tidak tertutup`);
}

const sandbox = { Date };
vm.createContext(sandbox);
vm.runInContext(
  [
    extract("angkaRencanaPendamping"),
    extract("sahkanRencanaPendamping"),
    extract("rapikanRencanaPendamping"),
    "this.sahkanRencanaPendamping = sahkanRencanaPendamping; this.rapikanRencanaPendamping = rapikanRencanaPendamping;",
  ].join("\n"),
  sandbox,
);

const layak = sandbox.sahkanRencanaPendamping({
  symbol: "BTC/USD",
  method: "intraday",
  side: "long",
  entry: 100,
  stopLoss: 95,
  takeProfit1: 110,
  takeProfit2: 115,
  takeProfit3: 120,
  status: "waiting",
});
if (!layak || layak.riskReward + 1e-8 < 1.8) throw new Error("rencana layak ditolak");

const rendah = sandbox.sahkanRencanaPendamping({
  symbol: "ETH/USD",
  method: "intraday",
  side: "long",
  entry: 20,
  stopLoss: 19,
  takeProfit1: 20.5,
  takeProfit2: 21,
  takeProfit3: 22,
  status: "waiting",
});
if (rendah) throw new Error("R:R di bawah 1,80 harus ditolak");

const kurang = sandbox.sahkanRencanaPendamping({
  symbol: "BTC/USD",
  method: "intraday",
  side: "long",
  entry: 100,
  stopLoss: 95,
  takeProfit1: 110,
  status: "waiting",
});
if (kurang) throw new Error("TP2/TP3 kosong tidak boleh dikarang");

const paket = sandbox.rapikanRencanaPendamping({
  rencanaStatis: [
    { symbol: "BTC/USD", method: "intraday", side: "long", orderKind: "BUY LIMIT", entry: 100, stopLoss: 95, takeProfit1: 110, takeProfit2: 115, takeProfit3: 120, status: "waiting", source: "ai" },
  ],
});
if (paket.rencana.length !== 1) throw new Error("rencanaStatis pendamping tidak terbaca");
console.log("OK  rencana pendamping disaring tanpa mengarang level");
