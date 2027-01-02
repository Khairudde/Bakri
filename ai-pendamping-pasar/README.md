# AI Pendamping Pasar

Aplikasi Android terpisah dari Analisis Pasar AI. Package id: `id.analisispasar.pendamping`.

Pengguna menempel kunci API sendiri di HP. Source ini tidak berisi kunci API atau keystore.

## Layar

- Penyedia: OpenAI, Gemini, Custom (OpenAI-Compatible)
- Setiap penyedia: Base URL, kunci API, Model ID
- Muat Daftar Model mengambil daftar dari Base URL yang diisi
- Tes Koneksi
- Tombol Update membaca `unduh/pendamping-versi.json`
- URL MCP bawaan `https://pasar-siaga.apps.grok.bot`
- Saklar latar belakang
- Analisis Terbaru: Otomatis atau Manual
- Notifikasi pasar tetap dari Analisis Pasar AI

Otomatis menganalisa segera saat notifikasi sinyal live atau rencana statis Analisis Pasar AI muncul, dan saat `GET /mcp/<id>` menunjukkan titipan baru. Jeda 2 menit tidak dipakai. Manual hanya menganalisa saat tombol ditekan.

Jalur luar Analisis Pasar AI. Sinyal live langsung dianalisa. Jebakan dicek per koin. Sinyal BTC memakai candle aktif BTC, sinyal DOGE memakai candle aktif DOGE, dan setiap koin lain memakai candle koin itu sendiri. Jika `candleSymbol` atau `candleAssetId` bukan koin baris itu, candle dibuang. Candle satu koin tidak dipakai untuk koin lain. Jika candle koin itu belum ada, rencana tidak dibuat dan level tidak dikarang. Rencana hanya dibuat jika candle pasar searah dengan sinyal dan R:R ke TP1 minimal 1,80. Rencana yang lolos dikirim ke `POST /titip-pendamping/<id>`, bukan ke `POST /titip/<id>`.

Tempel URL MCP lengkap dari Pengaturan Analisis Pasar AI (`/mcp/<id>`) supaya pendamping membaca titipan perangkat itu. Tanpa URL itu, data tidak dikarang.

## Build

```bash
export ANDROID_HOME="$HOME/android-sdk"
export KEYSTORE=/path/di/luar/repo/ai-pendamping-pasar.keystore
export KEYSTORE_PASS='...'
export KEY_ALIAS=pendamping
bash scripts/build-apk.sh
node scripts/uji-muat-model.mjs
```

Keluaran: `ai-pendamping-pasar/build/ai-pendamping-pasar-v1.0.8.apk`.
