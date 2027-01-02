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

Otomatis menjalankan analisa sendiri, termasuk di latar belakang jika saklar latar menyala. Saat notifikasi rencana statis Analisis Pasar AI muncul, analisa langsung jalan tanpa menunggu jeda 2 menit. Manual hanya menganalisa saat tombol ditekan.

Analisa hanya dari data MCP. Jika data kurang, rencana tidak dibuat. R:R ke TP1 minimal 1,80.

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

Keluaran: `ai-pendamping-pasar/build/ai-pendamping-pasar-v1.0.4.apk`.
