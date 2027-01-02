(function () {
  const inti = window.PendampingInti;
  const $ = (id) => document.getElementById(id);
  let modelTersedia = [];
  let timerOtomatis = null;
  const JEDA_PANTAU_MS = 5000;
  let stempelTitipan = "";

  function nativeAda() {
    return typeof window.PendampingNative !== "undefined";
  }

  function bacaNative(nama, cadangan) {
    if (!nativeAda() || typeof window.PendampingNative[nama] !== "function") return cadangan;
    try {
      return window.PendampingNative[nama]();
    } catch {
      return cadangan;
    }
  }

  let nomorJembatan = 0;
  const tungguJembatan = {};
  window.PendampingJembatan = {
    selesai(id, teks) {
      const selesai = tungguJembatan[id];
      if (!selesai) return;
      delete tungguJembatan[id];
      selesai(teks);
    },
  };

  function panggilNative(nama, argumen, batasMs) {
    return new Promise((resolve, reject) => {
      const id = String(++nomorJembatan);
      const batas = setTimeout(() => {
        if (!tungguJembatan[id]) return;
        delete tungguJembatan[id];
        reject(new Error("Permintaan terlalu lama. Layar tetap bisa dipakai."));
      }, batasMs || 45000);
      tungguJembatan[id] = (teks) => {
        clearTimeout(batas);
        resolve(teks);
      };
      try {
        if (argumen === undefined) window.PendampingNative[nama](id);
        else window.PendampingNative[nama](id, argumen);
      } catch (err) {
        clearTimeout(batas);
        delete tungguJembatan[id];
        reject(err);
      }
    });
  }

  async function http(permintaan) {
    if (nativeAda() && typeof window.PendampingNative.httpAsync === "function") {
      const mentah = await panggilNative("httpAsync", JSON.stringify(permintaan));
      const hasil = inti.parseJsonAman(mentah) || {};
      if (!hasil.ok) {
        const err = new Error(hasil.pesan || "Permintaan gagal.");
        err.status = hasil.status || 0;
        err.body = hasil.body || "";
        throw err;
      }
      return hasil;
    }
    const headers = permintaan.headers || {};
    const res = await fetch(permintaan.url, {
      method: permintaan.method || "GET",
      headers,
      body: permintaan.body || undefined,
    });
    const body = await res.text();
    if (!res.ok) {
      const err = new Error(`HTTP ${res.status}`);
      err.status = res.status;
      err.body = body;
      throw err;
    }
    return { ok: true, status: res.status, body };
  }

  function pengaturanDariLayar() {
    return {
      provider: $("provider").value,
      openaiBaseUrl: $("openaiBaseUrl").value.trim(),
      openaiKey: $("openaiKey").value,
      openaiModel: $("openaiModel").value.trim(),
      geminiBaseUrl: $("geminiBaseUrl").value.trim(),
      geminiKey: $("geminiKey").value,
      geminiModel: $("geminiModel").value.trim(),
      customBaseUrl: $("customBaseUrl").value.trim(),
      customKey: $("customKey").value,
      customModel: $("customModel").value.trim(),
      mcpUrl: $("mcpUrl").value.trim() || inti.MCP_BAWAAN,
      latarAktif: $("latarAktif").checked,
      modeAnalisa: $("modeOtomatis").classList.contains("aktif") ? "otomatis" : "manual",
    };
  }

  function isiLayar(data) {
    const p = data || {};
    $("provider").value = p.provider === "gemini" || p.provider === "custom" ? p.provider : "openai";
    $("openaiBaseUrl").value = p.openaiBaseUrl || inti.OPENAI_BAWAAN;
    $("openaiKey").value = p.openaiKey || "";
    $("openaiModel").value = p.openaiModel || "";
    $("geminiBaseUrl").value = p.geminiBaseUrl || inti.GEMINI_BAWAAN;
    $("geminiKey").value = p.geminiKey || "";
    $("geminiModel").value = p.geminiModel || "";
    $("customBaseUrl").value = p.customBaseUrl || "";
    $("customKey").value = p.customKey || "";
    $("customModel").value = p.customModel || "";
    $("mcpUrl").value = p.mcpUrl || inti.MCP_BAWAAN;
    $("latarAktif").checked = !!p.latarAktif;
    const modeTersimpan = p.modeAnalisa === "otomatis" || p.modeAnalisa === "manual"
      ? p.modeAnalisa
      : (p.latarAktif ? "otomatis" : "manual");
    setModeAnalisa(modeTersimpan, false);
    tampilkanPenyedia();
    perbaruiStatusLatar();
  }

  function simpan() {
    const data = pengaturanDariLayar();
    if (nativeAda() && typeof window.PendampingNative.simpanPengaturan === "function") {
      window.PendampingNative.simpanPengaturan(JSON.stringify(data));
    } else {
      try {
        const salinan = { ...data, openaiKey: "", geminiKey: "", customKey: "" };
        localStorage.setItem("pendamping.pengaturan.tanpaKunci", JSON.stringify(salinan));
      } catch {}
    }
    return data;
  }

  function tampilkanPenyedia() {
    const p = $("provider").value;
    $("blokOpenAi").hidden = p !== "openai";
    $("blokGemini").hidden = p !== "gemini";
    $("blokCustom").hidden = p !== "custom";
    modelTersedia = [];
    $("blokDaftar").hidden = true;
    $("pilihModel").innerHTML = '<option value="">Pilih model</option>';
    $("pesanModel").textContent = "";
    $("pesanTes").textContent = "";
  }

  function modelAktif() {
    const p = $("provider").value;
    if (p === "gemini") return $("geminiModel").value.trim();
    if (p === "custom") return $("customModel").value.trim();
    return $("openaiModel").value.trim();
  }

  function setModelAktif(id) {
    const p = $("provider").value;
    if (p === "gemini") $("geminiModel").value = id;
    else if (p === "custom") $("customModel").value = id;
    else $("openaiModel").value = id;
  }

  function gambarDaftarModel(daftar) {
    modelTersedia = daftar.slice();
    const saring = $("cariModel").value.trim().toLowerCase();
    const tampil = saring ? daftar.filter((id) => id.toLowerCase().includes(saring)) : daftar;
    const pilih = $("pilihModel");
    pilih.innerHTML = '<option value="">Pilih model</option>';
    for (const id of tampil) {
      const opt = document.createElement("option");
      opt.value = id;
      opt.textContent = id;
      pilih.appendChild(opt);
    }
    $("blokDaftar").hidden = daftar.length === 0;
    const aktif = modelAktif();
    if (aktif && tampil.includes(aktif)) pilih.value = aktif;
  }

  function pesanGalat(err, label) {
    if (err && err.status === 401) return `Kunci API ${label} tidak valid.`;
    if (err && err.body) {
      const json = inti.parseJsonAman(err.body);
      const m = json?.error?.message || json?.message;
      if (typeof m === "string" && m.trim()) return m.trim();
    }
    return err instanceof Error ? err.message : `Koneksi ${label} gagal.`;
  }

  async function muatDaftarModel() {
    const p = simpan();
    $("muatModel").disabled = true;
    $("muatModel").textContent = "Memuat…";
    $("pesanModel").className = "pesan";
    $("pesanModel").textContent = "";
    try {
      let daftar = [];
      const gemini = p.provider === "gemini";
      const custom = p.provider === "custom";
      const base = inti.rapikanUrl(
        gemini ? p.geminiBaseUrl : custom ? p.customBaseUrl : p.openaiBaseUrl,
        gemini ? inti.GEMINI_BAWAAN : custom ? "" : inti.OPENAI_BAWAAN,
      );
      const kunci = (gemini ? p.geminiKey : custom ? p.customKey : p.openaiKey).trim();
      const label = gemini ? "Gemini" : custom ? "Custom" : "OpenAI";
      if (!base) throw new Error(`Base URL ${label} belum diisi.`);
      if (!kunci) throw new Error(`Kunci API ${label} belum diisi.`);
      const urlModel = gemini
        ? `${base}/models?pageSize=1000&key=${encodeURIComponent(kunci)}`
        : `${base}/models`;
      const hasil = await http({
        url: urlModel,
        method: "GET",
        headers: {
          Accept: "application/json",
          Authorization: `Bearer ${kunci}`,
          "x-goog-api-key": kunci,
        },
      });
      daftar = inti.ambilDaftarModelDariJawaban(inti.parseJsonAman(hasil.body));
      if (!daftar.length) throw new Error(`${label} tidak mengembalikan daftar model dari Base URL ini.`);
      gambarDaftarModel(daftar);
      $("pesanModel").className = "pesan ok";
      $("pesanModel").textContent = `${daftar.length} model dimuat.`;
    } catch (err) {
      gambarDaftarModel([]);
      $("pesanModel").className = "pesan gagal";
      $("pesanModel").textContent = pesanGalat(err, $("provider").value === "custom" ? "Custom" : $("provider").value === "gemini" ? "Gemini" : "OpenAI");
    } finally {
      $("muatModel").disabled = false;
      $("muatModel").textContent = "Muat Daftar Model";
    }
  }

  async function tesKoneksi() {
    const p = simpan();
    $("tesKoneksi").disabled = true;
    $("tesKoneksi").textContent = "Menguji…";
    $("pesanTes").className = "pesan";
    try {
      if (p.provider === "gemini") {
        const base = inti.rapikanUrl(p.geminiBaseUrl, inti.GEMINI_BAWAAN);
        if (!base) throw new Error("Base URL Gemini belum diisi.");
        if (!p.geminiKey.trim()) throw new Error("Kunci API Gemini belum diisi.");
        if (!p.geminiModel) throw new Error("Model ID Gemini belum diisi.");
        const kunci = p.geminiKey.trim();
        const headers = {
          "Content-Type": "application/json",
          Authorization: `Bearer ${kunci}`,
          "x-goog-api-key": kunci,
        };
        try {
          await http({
            url: `${base}/models/${encodeURIComponent(p.geminiModel)}:generateContent?key=${encodeURIComponent(kunci)}`,
            method: "POST",
            headers,
            body: JSON.stringify({ contents: [{ parts: [{ text: "Balas satu kata: siap" }] }] }),
          });
        } catch (errGemini) {
          await http({
            url: `${base}/chat/completions`,
            method: "POST",
            headers,
            body: JSON.stringify({
              model: p.geminiModel,
              messages: [
                { role: "system", content: "Balas singkat." },
                { role: "user", content: "Balas satu kata: siap" },
              ],
            }),
          });
        }
        $("pesanTes").className = "pesan ok";
        $("pesanTes").textContent = `Terhubung ke Gemini · ${p.geminiModel}`;
      } else {
        const custom = p.provider === "custom";
        const base = inti.rapikanUrl(custom ? p.customBaseUrl : p.openaiBaseUrl, custom ? "" : inti.OPENAI_BAWAAN);
        const kunci = (custom ? p.customKey : p.openaiKey).trim();
        const model = custom ? p.customModel : p.openaiModel;
        const label = custom ? "Custom" : "OpenAI";
        if (!base) throw new Error("Base URL Custom belum diisi.");
        if (!kunci) throw new Error(`Kunci API ${label} belum diisi.`);
        if (!model) throw new Error("Model ID belum diisi.");
        await http({
          url: `${base}/chat/completions`,
          method: "POST",
          headers: { "Content-Type": "application/json", Authorization: `Bearer ${kunci}` },
          body: JSON.stringify({
            model,
            messages: [
              { role: "system", content: "Balas singkat." },
              { role: "user", content: "Balas satu kata: siap" },
            ],
          }),
        });
        $("pesanTes").className = "pesan ok";
        $("pesanTes").textContent = `Terhubung ke ${label} · ${model}`;
      }
    } catch (err) {
      $("pesanTes").className = "pesan gagal";
      $("pesanTes").textContent = pesanGalat(err, "penyedia");
    } finally {
      $("tesKoneksi").disabled = false;
      $("tesKoneksi").textContent = "Tes Koneksi";
    }
  }

  async function panggilMcp(url, method, params, id) {
    const hasil = await http({
      url,
      method: "POST",
      headers: { "Content-Type": "application/json", Accept: "application/json" },
      body: JSON.stringify({ jsonrpc: "2.0", id, method, params }),
    });
    return inti.parseJsonAman(hasil.body);
  }

  async function tesMcp() {
    const p = simpan();
    $("pesanMcp").className = "pesan";
    $("pesanMcp").textContent = "Menguji MCP…";
    const uraian = inti.uraikanMcp(p.mcpUrl);
    if (!uraian.ok) {
      $("pesanMcp").className = "pesan gagal";
      $("pesanMcp").textContent = uraian.alasan;
      return;
    }
    try {
      const sehat = await http({ url: `${uraian.basis}/sehat`, method: "GET", headers: { Accept: "application/json" } });
      const json = inti.parseJsonAman(sehat.body);
      if (!uraian.id) {
        $("pesanMcp").className = "pesan ok";
        $("pesanMcp").textContent = json?.ok
          ? "Server siaga hidup. Tempel URL lengkap /mcp/id dari Analisis Pasar AI untuk membaca data."
          : "Server menjawab, tetapi status sehat tidak lengkap.";
        return;
      }
      const init = await panggilMcp(uraian.urlLengkap, "initialize", {
        protocolVersion: "2024-11-05",
        capabilities: {},
        clientInfo: { name: "ai-pendamping-pasar", version: "1.0.8" },
      }, 1);
      if (!init?.result) throw new Error("MCP tidak menjawab initialize.");
      $("pesanMcp").className = "pesan ok";
      $("pesanMcp").textContent = "MCP terhubung.";
    } catch (err) {
      $("pesanMcp").className = "pesan gagal";
      $("pesanMcp").textContent = err instanceof Error ? err.message : "Tes MCP gagal.";
    }
  }

  function aman(teks) {
    return String(teks ?? "")
      .replace(/&/g, "&amp;")
      .replace(/</g, "&lt;")
      .replace(/>/g, "&gt;");
  }

  function gambarHasil(paket) {
    const kotak = $("daftarHasil");
    const hasil = Array.isArray(paket?.hasil) ? paket.hasil : [];
    if (!hasil.length) {
      kotak.innerHTML = `<p class="bantuan">${aman(paket?.pesan || "Belum ada hasil. Rencana hanya untuk koin yang sedang punya sinyal MCP.")}</p>`;
      return;
    }
    const ringkas = paket?.pesan ? `<p class="bantuan">${aman(paket.pesan)}</p>` : "";
    kotak.innerHTML = ringkas + hasil
      .map((item) => {
        const kelas = item.status === "layak" ? "layak" : "dilewati";
        const rr = item.riskReward ? ` · R:R ${Number(item.riskReward).toFixed(2)}` : "";
        const level = item.entry
          ? ` · Entry ${item.entry} · SL ${item.stopLoss} · TP1 ${item.takeProfit1}`
          : "";
        return `<div class="item"><div><strong>${aman(item.symbol)} ${aman(item.method)}</strong><small>${aman(item.alasan)}${aman(rr)}${aman(level)}</small></div><span class="lencana ${kelas}">${aman(item.status)}</span></div>`;
      })
      .join("");
  }

  async function jalankanAnalisa() {
    simpan();
    if (nativeAda() && typeof window.PendampingNative.jalankanAnalisaAsync === "function") {
      try {
        const mentah = await panggilNative("jalankanAnalisaAsync", undefined, 600000);
        gambarHasil(inti.parseJsonAman(mentah) || {});
      } catch (err) {
        gambarHasil({ hasil: [], pesan: err instanceof Error ? err.message : "Analisa MCP gagal." });
      }
      return;
    }
    const p = pengaturanDariLayar();
    const uraian = inti.uraikanMcp(p.mcpUrl);
    if (!uraian.ok || !uraian.id) {
      gambarHasil({ hasil: [], pesan: "URL MCP lengkap /mcp/id belum diisi. Analisa tidak dikarang." });
      return;
    }
    try {
      await panggilMcp(uraian.urlLengkap, "initialize", {
        protocolVersion: "2024-11-05",
        capabilities: {},
        clientInfo: { name: "ai-pendamping-pasar", version: "1.0.8" },
      }, 1);
      const rencanaTeks = inti.teksAlat(await panggilMcp(uraian.urlLengkap, "tools/call", { name: "daftar_rencana", arguments: {} }, 2));
      const sinyalTeks = inti.teksAlat(await panggilMcp(uraian.urlLengkap, "tools/call", { name: "daftar_sinyal", arguments: {} }, 3));
      await panggilMcp(uraian.urlLengkap, "tools/call", { name: "daftar_analisa_siaga", arguments: {} }, 4);
      if (/Belum ada titipan/.test(`${rencanaTeks} ${sinyalTeks}`)) {
        gambarHasil({ hasil: [], pesan: "Belum ada data MCP. Analisa tidak dikarang." });
        return;
      }
      const sinyal = inti.kumpulRencanaDariTeks(sinyalTeks);
      const hasil = [];
      const rencanaStatis = [];
      const terlihat = new Set();
      for (const item of sinyal) {
        if (!item || typeof item !== "object") continue;
        const symbol = String(item.symbol || item.assetId || "").trim();
        if (!symbol) continue;
        const metode = String(item.method || item.metode || "").trim().toLowerCase();
        const kunci = `${symbol}|${metode}`;
        if (terlihat.has(kunci)) continue;
        terlihat.add(kunci);
        const vonis = inti.nilaiCandlePasar(item);
        const strategi = inti.strategiDariVonis(item, vonis);
        hasil.push(strategi);
        if (strategi.status === "layak" && strategi.rencana) rencanaStatis.push(strategi.rencana);
      }
      const titip = await titipRencanaPendamping(uraian, rencanaStatis);
      const pesanAnalisa = sinyal.length
        ? `${rencanaStatis.length} rencana statis dari sinyal MCP. R:R ke TP1 minimal 1,80.`
        : "Tidak ada sinyal MCP yang sedang aktif. Rencana tidak dibuat.";
      gambarHasil({
        hasil,
        rencanaStatis,
        titipPendamping: titip,
        pesan: `${pesanAnalisa} ${titip.pesan}`,
      });
    } catch (err) {
      gambarHasil({ hasil: [], pesan: err instanceof Error ? err.message : "Analisa MCP gagal." });
    }
  }

  async function titipRencanaPendamping(uraian, rencanaStatis) {
    const url = inti.urlTitipPendamping(uraian);
    if (!url || url.includes("/titip/") && !url.includes("/titip-pendamping/")) {
      return { ok: false, hidup: false, pesan: "URL titip pendamping tidak sah. Rencana tidak dikirim ke /titip." };
    }
    try {
      const jawab = await http({
        url,
        method: "POST",
        headers: { "Content-Type": "application/json", Accept: "application/json" },
        body: JSON.stringify({ rencana: rencanaStatis, rencanaStatis }),
      });
      return { ...inti.pesanTitipPendamping(jawab.status || 200, inti.parseJsonAman(jawab.body)), url };
    } catch (err) {
      const status = err && err.status ? err.status : 0;
      return { ...inti.pesanTitipPendamping(status, null), url };
    }
  }

  async function pantauTitipan() {
    if (!modeOtomatisAktif()) return;
    if (nativeAda() && typeof window.PendampingNative.pantauTitipanAsync === "function") {
      try {
        const mentah = await panggilNative("pantauTitipanAsync");
        const paket = inti.parseJsonAman(mentah);
        if (paket) gambarHasil(paket);
      } catch {
        /* Titipan belum berubah atau belum terbaca. Analisa tidak dikarang. */
      }
      return;
    }
    const p = pengaturanDariLayar();
    const uraian = inti.uraikanMcp(p.mcpUrl);
    if (!uraian.ok || !uraian.id) return;
    try {
      const jawab = await http({ url: uraian.urlLengkap, method: "GET", headers: { Accept: "application/json" } });
      const isi = inti.parseJsonAman(jawab.body) || {};
      const stempel = `${isi.diperbarui || ""}|${isi.sinyal || 0}`;
      if (!isi.diperbarui || stempel === stempelTitipan) return;
      stempelTitipan = stempel;
      await jalankanAnalisa();
    } catch {
      /* GET titipan gagal. Jangan mengarang sinyal. */
    }
  }

  function modeOtomatisAktif() {
    return $("modeOtomatis").classList.contains("aktif");
  }

  function setModeAnalisa(mode, jalankan) {
    const otomatis = mode === "otomatis";
    $("modeOtomatis").classList.toggle("aktif", otomatis);
    $("modeManual").classList.toggle("aktif", !otomatis);
    $("analisaSekarang").hidden = otomatis;
    $("bantuanMode").textContent = otomatis
      ? "Otomatis: sinyal live baru langsung dianalisa dari candle titipan pasar, tanpa menunggu 2 menit. Jika saklar latar menyala, pemantauan tetap jalan setelah layar ditutup."
      : "Manual: analisa hanya saat tombol Analisa sekarang ditekan.";
    if (timerOtomatis) {
      clearInterval(timerOtomatis);
      timerOtomatis = null;
    }
    if (otomatis) {
      timerOtomatis = setInterval(() => {
        pantauTitipan();
      }, JEDA_PANTAU_MS);
      if (jalankan) jalankanAnalisa();
    }
    terapkanLatar();
    perbaruiStatusLatar();
  }

  function terapkanLatar() {
    const nyala = modeOtomatisAktif() && $("latarAktif").checked;
    if (nativeAda() && typeof window.PendampingNative.setLatar === "function") {
      window.PendampingNative.setLatar(nyala);
    }
  }

  function perbaruiStatusLatar() {
    const latar = $("latarAktif").checked;
    const otomatis = modeOtomatisAktif();
    if (otomatis && latar) {
      $("statusLatar").innerHTML = '<span class="titik hidup"></span> Otomatis · latar belakang aktif';
    } else if (otomatis) {
      $("statusLatar").innerHTML = '<span class="titik hidup"></span> Otomatis · hanya saat aplikasi terbuka';
    } else {
      $("statusLatar").innerHTML = '<span class="titik mati"></span> Manual · latar belakang tidak menganalisa';
    }
  }

  function perbaruiIzinNotifikasi() {
    if (!nativeAda() || typeof window.PendampingNative.izinNotifikasi !== "function") {
      $("statusNotifikasi").textContent = "Izin baca notifikasi hanya tersedia di APK.";
      return;
    }
    const izin = inti.parseJsonAman(window.PendampingNative.izinNotifikasi()) || {};
    $("statusNotifikasi").textContent = izin.boleh
      ? "Izin baca notifikasi aktif. Rencana statis baru langsung dianalisa saat mode Otomatis."
      : "Izinkan baca notifikasi supaya analisa langsung jalan saat rencana statis muncul.";
  }

  function muatHasil() {
    if (!nativeAda()) return;
    const hasil = inti.parseJsonAman(bacaNative("bacaHasil", "{}"));
    if (hasil) gambarHasil(hasil);
  }

  function versiLokal() {
    if (nativeAda() && typeof window.PendampingNative.versiAplikasi === "function") {
      return inti.parseJsonAman(window.PendampingNative.versiAplikasi()) || { versionName: "", versionCode: 0 };
    }
    return { versionName: "1.0.8", versionCode: 9 };
  }

  function tampilkanVersi() {
    const v = versiLokal();
    $("versiApp").textContent = v.versionName ? `Versi ${v.versionName}` : "Versi tidak terbaca";
  }

  async function tungguPembaruan() {
    let mulai = false;
    for (let i = 0; i < 180; i += 1) {
      const status = inti.parseJsonAman(window.PendampingNative.statusPembaruan()) || {};
      if (status.pesan) $("pesanUpdate").textContent = status.pesan;
      if (status.sibuk) mulai = true;
      if (mulai && !status.sibuk && status.tahap && status.tahap !== "idle") return status;
      await new Promise((resolve) => setTimeout(resolve, 500));
    }
    throw new Error("Pembaruan terlalu lama. Coba lagi.");
  }

  async function perbaruiAplikasi() {
    $("tombolUpdate").disabled = true;
    $("pesanUpdate").className = "pesan";
    $("pesanUpdate").textContent = "Mengecek versi terbaru…";
    try {
      const hasil = await http({
        url: `${inti.MANIFEST_UPDATE}?t=${Date.now()}`,
        method: "GET",
        headers: { Accept: "application/json" },
      });
      const manifest = inti.parseJsonAman(hasil.body);
      if (!manifest || !manifest.apkUrl) throw new Error("Info versi pendamping belum bisa dibaca.");
      const lokal = versiLokal();
      const lebihBaru = (Number(manifest.versionCode) || 0) > (Number(lokal.versionCode) || 0);
      if (!lebihBaru) {
        $("pesanUpdate").className = "pesan ok";
        $("pesanUpdate").textContent = `Aplikasi sudah versi terbaru (${lokal.versionName || "ini"}).`;
        return;
      }
      if (!nativeAda() || typeof window.PendampingNative.mulaiPembaruan !== "function") {
        throw new Error("Pembaruan di dalam aplikasi hanya tersedia di APK.");
      }
      $("pesanUpdate").textContent = `Versi ${manifest.versionName} tersedia. Mengunduh di dalam aplikasi…`;
      window.PendampingNative.mulaiPembaruan(String(manifest.apkUrl));
      const status = await tungguPembaruan();
      $("pesanUpdate").className = status.tahap === "gagal" ? "pesan gagal" : "pesan ok";
      $("pesanUpdate").textContent = status.pesan || "Pembaruan selesai.";
    } catch (err) {
      $("pesanUpdate").className = "pesan gagal";
      $("pesanUpdate").textContent = err instanceof Error ? err.message : "Gagal memperbarui aplikasi.";
    } finally {
      $("tombolUpdate").disabled = false;
    }
  }

  function muatAwal() {
    let data = {};
    if (nativeAda() && typeof window.PendampingNative.bacaPengaturan === "function") {
      data = inti.parseJsonAman(window.PendampingNative.bacaPengaturan()) || {};
    } else {
      data = inti.parseJsonAman(localStorage.getItem("pendamping.pengaturan.tanpaKunci")) || {};
    }
    isiLayar(data);
    tampilkanVersi();
    muatHasil();
    perbaruiIzinNotifikasi();
    if (modeOtomatisAktif()) jalankanAnalisa();
  }

  $("provider").addEventListener("change", () => {
    tampilkanPenyedia();
    simpan();
  });
  $("muatModel").addEventListener("click", muatDaftarModel);
  $("tesKoneksi").addEventListener("click", tesKoneksi);
  $("tesMcp").addEventListener("click", tesMcp);
  $("tombolUpdate").addEventListener("click", perbaruiAplikasi);
  $("izinNotifikasi").addEventListener("click", () => {
    if (nativeAda() && typeof window.PendampingNative.bukaIzinNotifikasi === "function") {
      window.PendampingNative.bukaIzinNotifikasi();
    }
  });
  $("analisaSekarang").addEventListener("click", jalankanAnalisa);
  $("modeOtomatis").addEventListener("click", () => {
    setModeAnalisa("otomatis", true);
    simpan();
  });
  $("modeManual").addEventListener("click", () => {
    setModeAnalisa("manual", false);
    simpan();
  });
  $("cariModel").addEventListener("input", () => gambarDaftarModel(modelTersedia));
  $("pilihModel").addEventListener("change", () => {
    if ($("pilihModel").value) {
      setModelAktif($("pilihModel").value);
      simpan();
    }
  });
  $("latarAktif").addEventListener("change", () => {
    perbaruiStatusLatar();
    simpan();
    terapkanLatar();
  });
  document.querySelectorAll("[data-lihat]").forEach((tombol) => {
    tombol.addEventListener("click", () => {
      const input = $(tombol.getAttribute("data-lihat"));
      const tampil = input.type === "password";
      input.type = tampil ? "text" : "password";
      tombol.textContent = tampil ? "Sembunyi" : "Tampil";
    });
  });
  ["openaiBaseUrl", "openaiKey", "openaiModel", "geminiBaseUrl", "geminiKey", "geminiModel", "customBaseUrl", "customKey", "customModel", "mcpUrl"].forEach((id) => {
    $(id).addEventListener("change", simpan);
  });

  window.PendampingLayar = { muatDaftarModel, tesKoneksi, gambarDaftarModel, pengaturanDariLayar, muatHasil, jalankanAnalisa, perbaruiAplikasi, perbaruiIzinNotifikasi };
  muatAwal();
})();
