# Analisis Pasar AI — source v2.12.24

Source yang bisa diedit, diekstrak dari APK **v2.12.8**. Folder ini terpisah dari backend Gradio (`app.py`) dan halaman `unduh/`.

**Tidak menjanjikan win rate 80%.** Filter sinyal mengikuti v2.12.8 (dilonggarkan agar BUY/SELL bisa tampil; kualitas live tetap bergantung pair, TF, dan apakah pemicu ditunggu).

## Apa yang jadi source

| Bagian | Lokasi | Bisa diedit? |
|---|---|---|
| UI React/Vite (HTML, CSS, JS) | `web/` | Ya. Bundle sudah di-beautify. |
| Snapshot minified v2.12.8 | `web/original-v2.12.8/` | Cadangan, bukan input build. |
| Konfigurasi Capacitor | `capacitor.config.json`, `capacitor.plugins.json` | Ya. |
| Manifest, resource, ikon, layout WebView | `android/AndroidManifest.xml`, `android/res/` | Ya. |
| Native DEX (Capacitor, AndroidX, WorkManager, plugin MarketMonitor) | `android/smali/` | Ya, sebagai smali. |
| Java hasil decompile (baca saja) | `native-java/` | Referensi. **Tidak** dikompilasi. Rebuild Java penuh terlalu berisiko. |

Perilaku yang dipertahankan dari v2.12.8:

- Sinyal JS: `buyScore` scalping 2.2 (bukan 1.5), `function ft`, candle terakhir dipotong, React lokal `let l = at(i)` (setara `let l=at(i)` di bundle minified).
- Native: `SignalEngine` ADX 16, R:R 1.55, vote BUY ≥ 2.
- WebView: `BridgeActivity` inflate `CapacitorWebView` langsung (`capacitor_bridge_layout_main`).
- Manifest: FGS `specialUse` pada `MarketMonitorService` **dan** `androidx.work.impl.foreground.SystemForegroundService`, plus `WorkManagerInitializer`.

Teks UI menulis `v2.12.39`. `versionName` APK adalah `2.12.39` (`versionCode` 64). Muat Daftar Model dan Tes Koneksi memakai klien HTTP aplikasi, termasuk ke penyedia Custom. Pengaturan AI punya Base URL, kunci, Model ID, Muat Daftar Model, dan Tes Koneksi untuk penyedia yang dipilih. Analisa rencana statis bisa dari dalam aplikasi tanpa MCP, atau dari luar lewat AI Pendamping. Setiap sinyal live dititipkan segera, dan setiap baris sinyal membawa candle aktif koin itu sendiri, minimal 35 bar. Rencana statis dari AI Pendamping dibaca lewat `/titip-pendamping/<id>`, bukan `POST /titip/<id>`, lalu tampil di kartu koin dan tab Rencana jika koin itu sedang punya sinyal dan R:R ke TP1 minimal 1,80. Tab Rencana tidak menampilkan rencana batal dan tidak punya filter Batal. Rencana batal tetap di Rekap Hasil. MCP jarak jauh memakai `https://pasar-siaga.apps.grok.bot`. Tab bawah adalah Pasar, Rencana, Analisa Chart, dan Pengaturan. Watchlist dibuka dari Pasar. Tab Rencana memfilter metode dan status, lalu Refresh. Scan latar memeriksa semua aset dalam cakupan, sama seperti saat aplikasi dibuka, tanpa batas 8 aset per putaran. Rencana statis menyusun entry, SL, TP1, TP2, TP3, dan R:R dari struktur candle scalping, intraday, atau swing. Jarak SL tidak memakai persen tetap dan tidak menempel ke entry. R:R ke TP1 minimal 1,80. Harga rencana ditampilkan sudah dibulatkan. AI yang terhubung lewat MCP wajib ikut membuat sinyal statis; kewajiban itu ada di instruksi MCP, bukan di kartu. Sinyal live tetap berjalan dan level live tidak dikunci. Saat sinyal live muncul dan MCP terhubung, MCP scan koin broker yang dipilih, cek harga live, dan menolak jebakan. Sinyal yang lolos mendapat rencana statis sendiri. Tab **Rencana Statis** menampilkan aset yang sudah punya rencana statis hasil AI. Aset tanpa rencana itu tidak masuk tab tersebut. Tab Sinyal A/B tetap seperti sebelumnya. Di Pengaturan, ketuk sekali **Nyalakan MCP server**: MCP menyala dan URL `http://127.0.0.1:<port>/mcp` tampil. Ketuk lagi untuk mematikan. Tidak ada isian URL atau token MCP luar. MCP membantu analisis koin pada rencana statis tiap koin dan di tab Rencana Statis, memakai AI di Pengaturan plus data pasar aplikasi. Scan otomatis memeriksa scalping, intraday/H1, dan swing/D1 tanpa menekan timeframe. Notifikasi menyebut metode dan timeframe. Begitu sinyal live BUY atau SELL muncul, AI menyusun rencana statis sesuai metode dan menolak jebakan. Setiap sinyal masuk antrean dan dinilai satu per satu, tidak dibatasi 3 per siklus. Tanpa kunci AI, rencana statis tidak dirilis. Jenis pasar kripto kembali ke Spot dan Futures. Broker di Sumber Harga Kripto bisa dipilih lagi, dan harga mengikuti broker itu. Daftar koin Crypto mengikuti listing Spot atau Futures broker yang dipilih. Tab Crypto, Forex, Emas, dan Indeks tetap ada. Harga dan candle memakai data publik broker yang dipilih. Login MT5 broker tidak ada. Kalibrasi harga MT5 yang sudah ada sebelum fitur broker MT5 tetap ada. Rencana terkunci menampilkan satu harga entry (pemicu sentuh, atau close saat rencana dibuat), plus SL, TP1, TP2, dan TP3. Setelah rencana dibuat, candle berjalan tetap dipantau. Rencana batal jika candle tutup melewati SL, harga menyentuh TP1, atau batas waktu metode habis. Setelah batal, rencana baru dibuat bila sinyal masih layak. Tampilan live tetap memakai rentang zona entry. Pengaturan punya tombol Update yang membaca `unduh/versi.json`, mengunduh APK di dalam aplikasi, lalu membuka pemasang Android. Status unduhan tampil di Pengaturan. Setelah pasang, aplikasi meminta buka ulang. Notifikasi momentum dikirim saat sinyal BUY/SELL tampil (termasuk pengamatan pertama), jika toggle aktif. Scan latar belakang jalan dari `MarketMonitorService` dan alarm, tanpa UI terbuka, termasuk saat layar mati.

Jika kunci AI di Pengaturan terisi dan live menyusun setup scalping, intraday, atau swing, AI memeriksa candle lalu menentukan open, SL, TP, dan apakah setup itu jebakan. Jebakan tidak dirilis ke tab rencana terkunci. Peluang asli dirilis, lalu mesin mengirim notifikasi jika toggle notifikasi aktif. Kunci kosong tidak memblokir mesin teknikal. Jika AI gagal, kartu menampilkan alasan asli: kunci ditolak, kuota, timeout, atau jawaban tidak terbaca. Rencana baru dari jalur AI tidak dirilis. Notifikasi rencana statis dikirim dari aplikasi ini begitu rencana dikunci.

## Build APK

Butuh: Java 21, Node, apktool 2.12.1, Android build-tools (`zipalign`, `apksigner`, `aapt`).

```bash
cd analisis-pasar-ai
export KEYSTORE=/path/ke/analisis-pasar-ai-patch.keystore
export KEYSTORE_PASS='...'
export KEY_ALIAS=analisispasar
export APKTOOL_JAR=/path/ke/apktool_2.12.1.jar
export ANDROID_HOME="$HOME/android-sdk"
bash scripts/build-apk.sh
```

Keluaran: `analisis-pasar-ai/build/analisis-pasar-ai-v2.12.24.apk`.

Alur: kompilasi `AppUpdatePlugin`, `LiveStaticPlan`, dan MCP server aplikasi ke smali → cek JS → salin `web/` ke `android/assets/` → `apktool b` → zipalign → apksigner v2/v3.

Edit harian cukup di `web/assets/index-CCey3naB.js` (sinyal/UI) atau `android/AndroidManifest.xml`. Jangan ubah `let l = at(i)` menjadi assignment tanpa `let`.

## Pasang

Tanda tangan sama dengan v2.12.3–2.12.11. Jika versi itu terpasang: pasang di atasnya, **tidak perlu uninstall**. Uninstall dulu hanya jika yang terpasang v2.12.2 asli (sertifikat beda).
