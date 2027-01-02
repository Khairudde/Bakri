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

const sandbox = {};
vm.createContext(sandbox);
vm.runInContext(
  [
    "class _a extends Error { constructor(message, status, url, body = '') { super(message); this.status = status; this.url = url; this.body = body; } }",
    "function so(e, t = 'AI') { if (e instanceof _a) { if (e.status === 401) return 'Kunci API ' + t + ' tidak valid.'; if (e.status === 429) return 'Batas kuota atau anggaran ' + t + ' tercapai.'; return e.message; } return e instanceof Error ? e.message : 'Koneksi gagal.'; }",
    extract("bacaVonisAi"),
    extract("vonisJebakan"),
    extract("alasanGagalPemeriksaanAi"),
    "this.bacaVonisAi = bacaVonisAi; this.vonisJebakan = vonisJebakan; this.alasanGagalPemeriksaanAi = alasanGagalPemeriksaanAi; this._a = _a;",
  ].join("\n"),
  sandbox,
);

const trap = sandbox.bacaVonisAi('catatan\n```json\n{"jebakan":true,"keputusan":"tunggu"}\n```');
const real = sandbox.bacaVonisAi('{"jebakan":false,"keputusan":"rilis","entry":1}');
if (!trap || !sandbox.vonisJebakan(trap)) throw new Error("jebakan harus ditahan");
if (!real || sandbox.vonisJebakan(real)) throw new Error("peluang asli tidak boleh dianggap jebakan");
if (sandbox.bacaVonisAi("bukan json") !== null) throw new Error("teks rusak harus gagal dibaca");
if (!sandbox.vonisJebakan({ keputusan: "TUNGGU" })) throw new Error("TUNGGU harus ditahan");
console.log("OK  gerbang AI membaca jebakan, peluang asli, dan JSON rusak");

const kunci = sandbox.alasanGagalPemeriksaanAi(new sandbox._a("HTTP 401", 401, "https://api.example", ""));
const kuota = sandbox.alasanGagalPemeriksaanAi(new sandbox._a("HTTP 429", 429, "https://api.example", ""));
const timeout = sandbox.alasanGagalPemeriksaanAi(new Error("AI timeout"));
const rusak = sandbox.alasanGagalPemeriksaanAi(new Error("Jawaban AI tidak terbaca"));
if (!/Kunci AI ditolak/.test(kunci)) throw new Error("kunci ditolak harus tampil: " + kunci);
if (!/Kuota AI habis/.test(kuota)) throw new Error("kuota harus tampil: " + kuota);
if (!/timeout/i.test(timeout)) throw new Error("timeout harus tampil: " + timeout);
if (!/tidak terbaca/.test(rusak)) throw new Error("jawaban rusak harus tampil: " + rusak);
if (/^Pemeriksaan AI gagal\. Rencana baru tidak dirilis\.$/.test(kunci + kuota + timeout + rusak)) {
  throw new Error("alasan asli tidak boleh disembunyikan");
}
console.log("OK  alasan gagal AI menyebut kunci, kuota, timeout, dan jawaban tidak terbaca");
