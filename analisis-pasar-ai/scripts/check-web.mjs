import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { spawnSync } from "node:child_process";

const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
const jsPath = path.join(root, "web/assets/index-CCey3naB.js");
const js = fs.readFileSync(jsPath, "utf8");

const checks = [
  ["React lokal let l = at(i)", /let l\s*=\s*at\(i\)/.test(js)],
  ["bukan assignment l=at(i) tanpa let", !/(^|[^.\w])l\s*=\s*at\(i\)/.test(js.replace(/let l\s*=\s*at\(i\)/g, ""))],
  ["buyScore 2.2 (bukan 1.5)", /buyScore:\s*2\.2/.test(js) && !/buyScore:\s*1\.5/.test(js)],
  ["function ft ada", /function ft\(/.test(js)],
  ["sinyal pertama boleh notifikasi", !/br\(u\)\)\) continue/.test(js)],
  ["channel sinyal v3", /market_signals_v3/.test(js)],
  ["notifikasi langsung tanpa jeda 250ms", !/Date\.now\(\) \+ 250/.test(js)],
  ["rencana terkunci entry satu harga", /label: `ENTRY`/.test(js) && /hargaEntryRencana\(e\)/.test(js)],
  ["live tetap menampilkan rentang zona", /Zona Entry/.test(js) && /entryLow, W\.decimals/.test(js) && /entryHigh, W\.decimals/.test(js)],
  ["tombol Update di pengaturan", /: `Update`/.test(js) && /function PembaruanAplikasi\(/.test(js) && /H\.jsx\(PembaruanAplikasi/.test(js)],
  ["update di dalam aplikasi", /AppUpdate\.unduhDanPasang/.test(js) && /Buka ulang aplikasi/.test(js) && !/bukaTautanLuar\(n\.apkUrl\)/.test(js)],
  ["versi 2.12.39", /APA_VERSI = `2\.12\.39`/.test(js) && /APA_KODE = 64/.test(js)],
  ["klien HTTP tidak tertimpa penyusun rencana", /let g =\n          l === `long`/.test(js) && /ee = r\(`CapacitorHttp`/.test(js) && /let n = await ee\.get\(/.test(js) && /let n = await ee\.post\(/.test(js)],
  ["penyedia AI lengkap", /Custom \(OpenAI-Compatible\)/.test(js) && /Muat Daftar Model/.test(js) && /Tes Koneksi/.test(js) && /geminiBaseUrl/.test(js) && /geminiModel/.test(js) && /urlGeminiGenerate/.test(js) && /Kunci API Gemini/.test(js)],
  ["dua pilihan analisa rencana", /analisaRencana/.test(js) && /Dari dalam: analisa di aplikasi ini, tanpa menunggu MCP/.test(js) && /Dari luar: analisa lewat AI Pendamping supaya tidak tertunda/.test(js)],
  ["titipan candle per koin", /function candleTitipanKoin\(/.test(js) && /candleAssetId: e\.assetId/.test(js) && /candles: t\.length >= 35 \? t : \[\]/.test(js) && /candles: a,/.test(js) && /titipMcpJarakJauh\(_a\)/.test(js)],
  ["terima rencana pendamping", /async function terimaRencanaPendamping\(/.test(js) && /titip-pendamping/.test(js) && /sourceLabel: `Pendamping`/.test(js) && /sahkanRencanaPendamping/.test(js)],
  ["rencana batal tidak tampil di tab Rencana", !/\[`batal`, `Batal`\]/.test(js) && !/· Batal ·/.test(js) && /children: `Rekap Hasil`/.test(js) && /Reset rekap/.test(js) && /function pu\(/.test(js)],
  ["MCP jarak jauh memakai server siaga", /cursor\/rencana-statis-mcp-1234\/unduh\/mcp-jarak-jauh\.json/.test(js) && /basisBaru/.test(js)],
  ["MCP scan broker dan jebakan", /async function vonisSinyalMcp\(/.test(js) && /daftar_koin_broker/.test(js) && /nilai_sinyal/.test(js) && /judulRencanaStatis\(/.test(js) && /namaKoinRencana\(/.test(js)],
  ["tab Rencana", /label: `Rencana`/.test(js) && /function rencanaStatisAi\(/.test(js) && /function rencanaAiUntukAset\(/.test(js) && /Belum aktif/.test(js) && /ubahChipRencana/.test(js) && !/label: `Watchlist`/.test(js) && /children: `Watchlist`/.test(js) && !/`Rencana Statis`/.test(js)],
  ["tab Sinyal A/B tetap", /`Sinyal A\/B`/.test(js) && /Belum ada sinyal Grade A\/B aktif saat ini/.test(js)],
  ["tombol MCP server aplikasi", /Nyalakan MCP server/.test(js) && /Matikan MCP server/.test(js) && /async function buatMcpServerAplikasi\(/.test(js) && /async function hentikanMcpServerAplikasi\(/.test(js) && /async function alihkanMcpServerAplikasi\(/.test(js) && /e\.mcpBawaanUrl/.test(js) && /async function ambilAnalisisMcp\(/.test(js) && /async function tanganiMcpBawaan\(/.test(js) && !/placeholder: `https:\/\/mcp\.example\.com\/mcp`/.test(js) && !/Token MCP \(opsional\)/.test(js) && !/Buat MCP server/.test(js)],
  ["MCP jarak jauh", /Nyalakan MCP jarak jauh/.test(js) && /Matikan MCP jarak jauh/.test(js) && /async function titipMcpJarakJauh\(/.test(js) && /e\.mcpJarakJauhUrl/.test(js) && /127\.0\.0\.1/.test(js)],
  ["antrean AI tanpa batas 3", /function antreRencanaAi\(/.test(js) && /async function kerjakanAntreanRencanaAi\(/.test(js) && /apa\.aiPlanQueue/.test(js)],
  ["scan otomatis tiga metode", /METODE_SCAN_LIVE/.test(js) && /method: `scalping`/.test(js) && /timeframe: `15m`/.test(js) && /method: `swing`/.test(js) && /timeframe: `1D`/.test(js)],
  ["notifikasi menyebut metode", /labelScanLive\(metode\)/.test(js) && /SCALPING/.test(js) && /INTRADAY/.test(js) && /SWING/.test(js)],
  ["daftar koin mengikuti broker", /async function muatDaftarKoinBroker\(/.test(js) && /function koinBawaan\(/.test(js)],
  ["tab Crypto Forex Emas Indeks tetap", /\{ id: `crypto`, label: `Crypto` \}/.test(js) && /\{ id: `forex`, label: `Forex` \}/.test(js) && /\{ id: `emas`, label: `Emas` \}/.test(js) && /\{ id: `indeks`, label: `Indeks` \}/.test(js)],
  ["pilih broker tidak tertimpa toast", /function bolehBrokerUntukPasar\(/.test(js) && /bolehBrokerUntukPasar\(e, y\)/.test(js) && !/function cr\(e, t\)/.test(js) && !/\bcr\(e, y\)/.test(js)],
  ["jenis pasar hanya Spot dan Futures", /\{ id: `spot`, label: `Spot` \}/.test(js) && /\{ id: `futures`, label: `Futures \(Perp\)` \}/.test(js) && !/\{ id: `mt5`, label: `MT5` \}/.test(js)],
  ["tanpa login MT5 broker", !/LoginMt5/.test(js) && !/apa\.mt5Akun/.test(js) && !/Simpan login MT5/.test(js) && !/Tanpa MT5/.test(js) && !/brokerPunyaMt5/.test(js)],
  ["tanpa label simbol MT5", !/function simbolTampil\(/.test(js) && !/simbolTampil\(/.test(js)],
  ["harga broker tidak dicampur", /return r \? e\.filter\(\(e\) => n\.has\(e\.name\)\) : e;/.test(js)],
  ["kalibrasi MT5 lama tetap ada", /Kalibrasi MT5/.test(js) && /apa\.mt5Offsets/.test(js)],
  ["scan latar tidak menunggu UI", /Pantau 24 Jam/.test(js)],
  ["gerbang AI jebakan", /async function gerbangRencanaAi\(/.test(js) && /Rencana baru tidak dirilis/.test(js) && /jebakan/.test(js)],
  ["alasan asli gagal pemeriksaan AI", /function alasanGagalPemeriksaanAi\(/.test(js) && /Kunci AI ditolak/.test(js) && /Kuota AI habis/.test(js) && /Pemeriksaan AI timeout/.test(js) && /Jawaban AI tidak terbaca/.test(js) && /catch \(gagalAi\)/.test(js)],
  ["notifikasi rencana statis langsung setelah dikunci", /async function kabariRencanaStatisTerkunci\(/.test(js) && /await kabariRencanaStatisTerkunci\(n\.plan\)/.test(js) && /notifikasiMomentumAktif\(\)/.test(js)],
  ["kunci kosong tidak merilis rencana statis", /Isi kunci AI di Pengaturan sebelum rencana statis dirilis/.test(js) && !/if \(!es\(e\.settings\)\) return \{ lepas: !0/.test(js)],
  ["AI tidak menyalin harga live", /salinanHargaLive/.test(js) && /Jangan menyalin harga live/.test(js)],
  ["R:R rencana terkunci tetap 1,80", /e \+ 1e-8 >= 1\.8/.test(js) && /di bawah 1,80/.test(js)],
  ["rencana tetap dipantau setelah dikunci", /function arahRencanaMasihSesuai\(/.test(js) && /function catatanPantauRencana\(/.test(js) && /Rencana tetap dipantau/.test(js) && /hapusRencanaTersimpan\(/.test(js)],
  ["TP1 membatalkan lalu rencana baru", /!e\.tp1Hit/.test(js) && /batal karena TP1/.test(js) && /TAKE PROFIT 2/.test(js) && /TAKE PROFIT 3/.test(js) && /await nm\(\{/.test(js)],
  ["jarak SL rencana statis ikut struktur candle", /function jarakSlMinimumRencana\(/.test(js) && /strukturAtr: 1\.5/.test(js) && /terlalu dekat dari struktur candle metode/.test(js) && !/minStopPct: 0\.9/.test(js)],
  ["instruksi MCP mewajibkan AI tersambung", /function instruksiMcpRencanaStatis\(/.test(js) && /instructions: instruksiMcpRencanaStatis\(\)/.test(js) && /AI tidak boleh mengarang sinyal statis/.test(js) && /Jika data kurang atau tidak cocok, jangan buat rencana/.test(js)],
  ["tab rencana punya refresh dan nama metode", /function metodeRencanaTampil\(/.test(js) && /segarkanRencanaStatis/.test(js) && /children: menyegarRencana \|\| p[\s\S]*`Refresh`/.test(js) && /metodeRencanaTampil\(t\)\.shortLabel/.test(js) && !/nc\(t\.method\)\.shortLabel/.test(js)],
];

let failed = false;
for (const [name, ok] of checks) {
  console.log(`${ok ? "OK" : "GAGAL"}  ${name}`);
  if (!ok) failed = true;
}

for (const file of [
  "web/assets/index-CCey3naB.js",
  "web/assets/web-BXqC6Zey.js",
  "web/assets/web-DnLqDo4D.js",
  "web/native-bridge.js",
]) {
  const r = spawnSync(process.execPath, ["--check", path.join(root, file)], {
    encoding: "utf8",
  });
  const ok = r.status === 0;
  console.log(`${ok ? "OK" : "GAGAL"}  syntax ${file}`);
  if (!ok) {
    failed = true;
    process.stderr.write(r.stderr || "");
  }
}

const scannerSmali = fs.readFileSync(
  path.join(root, "android/smali/id/analisispasar/ai/MarketScanner.smali"),
  "utf8",
);
const scannerOk =
  /LiveStaticPlan/.test(scannerSmali) &&
  /SCALPING/.test(scannerSmali) &&
  /INTRADAY/.test(scannerSmali) &&
  /SWING/.test(scannerSmali) &&
  /drainQueue/.test(scannerSmali) &&
  /actionable/.test(scannerSmali) &&
  !/resetBudget/.test(scannerSmali) &&
  !/liveTitle\(str2, "1H"/.test(scannerSmali) &&
  !/SCAN_BATCH/.test(scannerSmali) &&
  !/scanCursor/.test(scannerSmali) &&
  /touchWakeLock/.test(scannerSmali);
console.log(`${scannerOk ? "OK" : "GAGAL"}  MarketScanner scan tiga metode`);
if (!scannerOk) failed = true;

const livePlanSmali = fs.readFileSync(
  path.join(root, "android/smali/id/analisispasar/ai/LiveStaticPlan.smali"),
  "utf8",
);
const livePlanOk =
  /drainQueue/.test(livePlanSmali) &&
  /aiPlanQueue/.test(livePlanSmali) &&
  !/budget/.test(livePlanSmali);
console.log(`${livePlanOk ? "OK" : "GAGAL"}  antrean rencana AI tanpa batas 3`);
if (!livePlanOk) failed = true;

const mcpSmaliPath = path.join(root, "android/smali/id/analisispasar/ai/McpCoinAssist.smali");
const mcpSmali = fs.existsSync(mcpSmaliPath) ? fs.readFileSync(mcpSmaliPath, "utf8") : "";
const gateSmaliMcp = fs.readFileSync(
  path.join(root, "android/smali/id/analisispasar/ai/AiPlanGate.smali"),
  "utf8",
);
const mcpServerSmaliPath = path.join(root, "android/smali/id/analisispasar/ai/McpLocalServer.smali");
const mcpServerSmali = fs.existsSync(mcpServerSmaliPath) ? fs.readFileSync(mcpServerSmaliPath, "utf8") : "";
const mcpPluginSmaliPath = path.join(root, "android/smali/id/analisispasar/ai/McpServerPlugin.smali");
const mcpPluginSmali = fs.existsSync(mcpPluginSmaliPath) ? fs.readFileSync(mcpPluginSmaliPath, "utf8") : "";
const mainSmali = fs.readFileSync(
  path.join(root, "android/smali/id/analisispasar/ai/MainActivity.smali"),
  "utf8",
);
const mcpNativeOk =
  /analisis_koin/.test(mcpSmali) &&
  /data_pasar_koin/.test(mcpSmali) &&
  /nilai_sinyal/.test(mcpSmali) &&
  /daftar_koin_broker/.test(mcpSmali) &&
  /tools\/list/.test(mcpSmali) &&
  /McpLocalServer;->start/.test(mcpSmali) &&
  /McpCoinAssist;->attach/.test(gateSmaliMcp) &&
  /Catatan MCP untuk analisis koin/.test(gateSmaliMcp) &&
  /127\.0\.0\.1/.test(mcpServerSmali) &&
  /mcpBawaanAktif/.test(mcpServerSmali) &&
  /McpServer/.test(mcpPluginSmali) &&
  /hentikan/.test(mcpPluginSmali) &&
  /McpServerPlugin/.test(mainSmali);
console.log(`${mcpNativeOk ? "OK" : "GAGAL"}  MCP native membantu rencana statis`);
if (!mcpNativeOk) failed = true;

const gateSmali = fs.readFileSync(
  path.join(root, "android/smali/id/analisispasar/ai/AiPlanGate.smali"),
  "utf8",
);
const gateOk =
  /Isi kunci AI di Pengaturan sebelum rencana statis dirilis/.test(gateSmali) &&
  /reviewSignal/.test(gateSmali);
console.log(`${gateOk ? "OK" : "GAGAL"}  gerbang AI menahan rencana tanpa kunci`);
if (!gateOk) failed = true;

if (failed) process.exit(1);
