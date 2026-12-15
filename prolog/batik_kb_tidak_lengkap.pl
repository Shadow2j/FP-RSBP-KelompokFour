:- encoding(utf8).
/*  VERSI TIDAK LENGKAP (dihasilkan dari batik_kb.pl)
    14 dari 44 fakta aturan pemakaian (32%) dihapus: baris bertanda [DIHAPUS].
    Fakta yang dihapus ada di batik_aturan_dihapus.pl.
    Jangan dimuat bersamaan dengan batik_kb.pl.
    Query CQ: ?- [batik_kb_tidak_lengkap, semua_cq].  */
/*  ======================================================================
    batik_kb.pl  --  Basis pengetahuan motif batik Nusantara (SWI-Prolog)
    Final Project RSBP 2026, Pasangan A: Rule-based (Prolog) vs Ontologi (OWL)
    PJ Prolog: Justin Valentino (fakta, rule, CQ3-CQ4).
    File ini HANYA knowledge (fakta + rule). Query CQ ada di cq1.pl ... cq4.pl.
    Fakta dan rule CQ5-CQ6 di bagian 6b. Rule CQ7-CQ9 di bagian 7.

    Konvensi nama: snake_case identik dengan ontologi Protege.
        turunan_dari/2      <-> turunanDari      (transitive)
        berasal_dari/2      <-> berasalDari      (functional)
        cocok_untuk/2       <-> cocokUntuk       (inverse: cocokDenganMotif)
        dilarang_untuk/2    <-> dilarangUntuk
        menggunakan_teknik/2<-> menggunakanTeknik
        warna_dominan/2     <-> warnaDominan     (data property)
        filosofi/2          <-> filosofi         (data property)
        periode/2           <-> periode          (data property, xsd:integer)
        subkelas/2          <-> rdfs:subClassOf
        instance_of/2       <-> rdf:type
        pemakai/2           <-> pemakai          (CQ7, Pemakaian -> Orang)
        berstatus/2         <-> berstatus        (CQ7, Orang -> StatusSosial)
        motif_dipakai/2     <-> motifDipakai     (CQ7)
        pada_acara/2        <-> padaAcara        (CQ7)
        motif_larangan/1    <-> MotifLarangan    (defined class)

    Sumber (kode dipakai di komentar):
      [D02]  Doellah, S. (2002). Batik: Pengaruh Zaman dan Lingkungan. Danar Hadi.
      [MBY]  Museum Batik Yogyakarta; [MDH] Museum Batik Danar Hadi Surakarta.
      [PD27] Pranatan Dalem Jawi Ageman Keprabon, Keraton Yogyakarta (HB VIII, 1927).
      [WBTB] Portal Warisan Budaya Takbenda Indonesia, Kemendikbud.
      [RISET] Catatan riset tim (thread riset proyek) -- perlu dicek ke sumber primer.
      [KURASI] Dugaan tim dari kemiripan bentuk -- WAJIB diverifikasi kurator (Raymond).

    File terkait:
      batik_kb_tidak_lengkap.pl  versi ~30% aturan pemakaian dihapus
      batik_aturan_dihapus.pl    fakta yang dihapus (untuk uji monotonisitas)
      cq1.pl ... cq4.pl, cq7.pl ... cq9.pl   query + demo per CQ
      batik_cq7_pelanggaran.pl   data pemakaian (CQ7)
      batik_cq9_una.pl           klaim daerah ganda (CQ9)
      semua_cq.pl                memuat cq1-cq4 + tampilkan_semua_cq
      uji_kb.pl                  unit test (plunit)
      uji_monotonisitas.pl       uji monotonisitas

    Cara pakai:
      ?- [batik_kb, semua_cq].
      ?- tampilkan_semua_cq.
    ====================================================================== */

% Predikat fakta boleh ditambah dari file lain (uji monotonisitas)
:- dynamic
       motif/1, subkelas/2, instance_of/2,
       berasal_dari/2, menggunakan_teknik/2, turunan_dari/2,
       dilarang_untuk/2, cocok_untuk/2,
       warna_dominan/2, filosofi/2, periode/2.
:- multifile
       motif/1, subkelas/2, instance_of/2,
       berasal_dari/2, menggunakan_teknik/2, turunan_dari/2,
       dilarang_untuk/2, cocok_untuk/2,
       warna_dominan/2, filosofi/2, periode/2.
:- discontiguous
       motif/1, instance_of/2, berasal_dari/2, menggunakan_teknik/2,
       turunan_dari/2, warna_dominan/2, filosofi/2, periode/2,
       dilarang_untuk/2, cocok_untuk/2.

/* ======================================================================
   1. HIERARKI CLASS (>= 3 level)
   ====================================================================== */

% --- Motif, sumbu pertama: bentuk ---
subkelas(motif_geometris,    motif).
subkelas(motif_nongeometris, motif).
subkelas(parang,             motif_geometris).
subkelas(kawung,             motif_geometris).
subkelas(ceplok,             motif_geometris).
subkelas(semen,              motif_nongeometris).
subkelas(mega_mendung,       motif_nongeometris).
% --- Motif, sumbu kedua: lingkungan asal ---
subkelas(motif_keraton,      motif).
subkelas(motif_pesisiran,    motif).

% --- Acara ---
subkelas(upacara_adat,       acara).
subkelas(acara_harian,       acara).
subkelas(upacara_sakral,     upacara_adat).
subkelas(pernikahan,         upacara_adat).
subkelas(pernikahan_rakyat,  pernikahan).
subkelas(pernikahan_keraton, pernikahan).

/* ======================================================================
   2. INDIVIDUAL NON-MOTIF
   ====================================================================== */

% --- Teknik ---
instance_of(tulis,      teknik).
instance_of(cap,        teknik).
instance_of(kombinasi,  teknik).

% --- Status sosial (individual, keputusan riset tim) ---
instance_of(raja,       status_sosial).
instance_of(bangsawan,  status_sosial).
instance_of(rakyat,     status_sosial).

% --- Daerah (9) ---
instance_of(yogyakarta, daerah).
instance_of(surakarta,  daerah).
instance_of(cirebon,    daerah).
instance_of(pekalongan, daerah).
instance_of(lasem,      daerah).
instance_of(madura,     daerah).
instance_of(banyuwangi, daerah).
instance_of(magetan,    daerah).
instance_of(banten,     daerah).

% --- Acara (9 individual) ---
instance_of(jumenengan,      upacara_sakral).    % penobatan / peringatan naik takhta raja
instance_of(labuhan,         upacara_sakral).    % sesaji keraton ke laut/gunung
instance_of(ruwatan,         upacara_sakral).    % upacara tolak bala
instance_of(tingkeban,       upacara_adat).      % tujuh bulanan kehamilan
instance_of(layatan,         upacara_adat).      % melayat / upacara kematian
instance_of(midodareni,      pernikahan).        % malam sebelum akad, rangkaian pernikahan
instance_of(panggih_rakyat,  pernikahan_rakyat). % upacara temu pengantin rakyat
instance_of(panggih_keraton, pernikahan_keraton).% upacara temu pengantin di keraton/pura
instance_of(kegiatan_harian, acara_harian).

/* ======================================================================
   3. MOTIF (37 individual)
   Format per motif: motif/1, instance_of/2 (kelas bentuk + kelas lingkungan),
   berasal_dari/2, menggunakan_teknik/2, periode/2, warna_dominan/2, filosofi/2.
   periode/2 = perkiraan tahun awal abad motif dikenal (integer, untuk ORDER BY).
   Motif tanpa filosofi/2: filosofinya belum tercatat di sumber.
   ====================================================================== */

% ---------- Keluarga Parang (Yogyakarta & Surakarta) ----------
motif(parang_rusak).
instance_of(parang_rusak, parang).        instance_of(parang_rusak, motif_keraton).
berasal_dari(parang_rusak, yogyakarta).
menggunakan_teknik(parang_rusak, tulis).  menggunakan_teknik(parang_rusak, cap).
periode(parang_rusak, 1600).
warna_dominan(parang_rusak, soga).
filosofi(parang_rusak, "Perjuangan melawan kejahatan yang tidak pernah putus, seperti ombak yang terus menghantam karang.").

motif(parang_barong).
instance_of(parang_barong, parang).       instance_of(parang_barong, motif_keraton).
berasal_dari(parang_barong, yogyakarta).
menggunakan_teknik(parang_barong, tulis).
periode(parang_barong, 1600).
warna_dominan(parang_barong, soga).
filosofi(parang_barong, "Kekuasaan dan kewibawaan raja; pemimpin harus selalu waspada dan mengendalikan diri.").

motif(parang_gendreh).
instance_of(parang_gendreh, parang).      instance_of(parang_gendreh, motif_keraton).
berasal_dari(parang_gendreh, yogyakarta).
menggunakan_teknik(parang_gendreh, tulis).
periode(parang_gendreh, 1700).
warna_dominan(parang_gendreh, soga).
% filosofi parang_gendreh belum tercatat

motif(parang_klitik).
instance_of(parang_klitik, parang).       instance_of(parang_klitik, motif_keraton).
berasal_dari(parang_klitik, yogyakarta).
menggunakan_teknik(parang_klitik, tulis). menggunakan_teknik(parang_klitik, cap).
periode(parang_klitik, 1700).
warna_dominan(parang_klitik, soga).
filosofi(parang_klitik, "Kehalusan budi dan kelembutan; dahulu dikenakan putri keraton.").

motif(parang_kusumo).
instance_of(parang_kusumo, parang).       instance_of(parang_kusumo, motif_keraton).
berasal_dari(parang_kusumo, surakarta).
menggunakan_teknik(parang_kusumo, tulis). menggunakan_teknik(parang_kusumo, cap).
periode(parang_kusumo, 1700).
warna_dominan(parang_kusumo, soga).
filosofi(parang_kusumo, "Hidup dilandasi perjuangan untuk mencari keharuman (kusuma) lahir dan batin.").

motif(parang_curigo).
instance_of(parang_curigo, parang).       instance_of(parang_curigo, motif_keraton).
berasal_dari(parang_curigo, surakarta).
menggunakan_teknik(parang_curigo, tulis). menggunakan_teknik(parang_curigo, kombinasi).
periode(parang_curigo, 1800).
warna_dominan(parang_curigo, soga).
filosofi(parang_curigo, "Curigo (keris) melambangkan kecerdasan dan ketajaman pikir pemakainya.").

% ---------- Golongan lereng (garis miring), langsung di bawah motif_geometris ----------
motif(udan_liris).
instance_of(udan_liris, motif_geometris). instance_of(udan_liris, motif_keraton).
berasal_dari(udan_liris, yogyakarta).
menggunakan_teknik(udan_liris, tulis).    menggunakan_teknik(udan_liris, cap).
periode(udan_liris, 1700).
warna_dominan(udan_liris, soga).
filosofi(udan_liris, "Hujan gerimis pembawa kesuburan; harapan akan kesejahteraan.").

motif(rujak_senthe).
instance_of(rujak_senthe, motif_geometris). instance_of(rujak_senthe, motif_keraton).
berasal_dari(rujak_senthe, yogyakarta).
menggunakan_teknik(rujak_senthe, tulis).
periode(rujak_senthe, 1800).
warna_dominan(rujak_senthe, soga).
% filosofi rujak_senthe belum tercatat

% ---------- Keluarga Kawung ----------
motif(kawung_picis).
instance_of(kawung_picis, kawung).        instance_of(kawung_picis, motif_keraton).
berasal_dari(kawung_picis, yogyakarta).
menggunakan_teknik(kawung_picis, tulis).  menggunakan_teknik(kawung_picis, cap).
periode(kawung_picis, 900).               % ornamen kawung sudah ada pada relief candi abad ke-9
warna_dominan(kawung_picis, putih).
filosofi(kawung_picis, "Kesucian dan pengendalian diri; empat penjuru dengan satu pusat (sedulur papat lima pancer).").

motif(kawung_bribil).
instance_of(kawung_bribil, kawung).       instance_of(kawung_bribil, motif_keraton).
berasal_dari(kawung_bribil, yogyakarta).
menggunakan_teknik(kawung_bribil, tulis). menggunakan_teknik(kawung_bribil, cap).
periode(kawung_bribil, 1700).
warna_dominan(kawung_bribil, soga).
filosofi(kawung_bribil, "Harapan agar pemakai menjadi manusia yang berguna, seperti pohon aren yang seluruh bagiannya bermanfaat.").

motif(kawung_sen).
instance_of(kawung_sen, kawung).          instance_of(kawung_sen, motif_keraton).
berasal_dari(kawung_sen, yogyakarta).
menggunakan_teknik(kawung_sen, tulis).    menggunakan_teknik(kawung_sen, cap).
periode(kawung_sen, 1800).
warna_dominan(kawung_sen, soga).
filosofi(kawung_sen, "Keadilan dan kesederhanaan; bulatan sebesar uang sen.").

% ---------- Ceplok ----------
motif(truntum).
instance_of(truntum, ceplok).             instance_of(truntum, motif_keraton).
berasal_dari(truntum, surakarta).
menggunakan_teknik(truntum, tulis).       menggunakan_teknik(truntum, cap).
periode(truntum, 1700).                   % Kanjeng Ratu Kencana, permaisuri Pakubuwono III
warna_dominan(truntum, hitam).
filosofi(truntum, "Cinta yang tumbuh kembali (tumaruntum); dipakai orang tua pengantin sebagai teladan.").

motif(grompol).
instance_of(grompol, ceplok).             instance_of(grompol, motif_keraton).
berasal_dari(grompol, yogyakarta).
menggunakan_teknik(grompol, tulis).       menggunakan_teknik(grompol, cap).
periode(grompol, 1800).
warna_dominan(grompol, soga).
filosofi(grompol, "Berkumpulnya segala hal baik: rezeki, kebahagiaan, dan keluarga.").

motif(nitik).
instance_of(nitik, ceplok).               instance_of(nitik, motif_keraton).
berasal_dari(nitik, yogyakarta).
menggunakan_teknik(nitik, tulis).
periode(nitik, 1700).
warna_dominan(nitik, soga).
% filosofi nitik belum tercatat

motif(slobog).
instance_of(slobog, ceplok).              instance_of(slobog, motif_keraton).
berasal_dari(slobog, yogyakarta).
menggunakan_teknik(slobog, tulis).        menggunakan_teknik(slobog, cap).
periode(slobog, 1700).
warna_dominan(slobog, soga).
filosofi(slobog, "Harapan agar arwah lancar (lobok) menghadap Tuhan; dipakai saat melayat.").

motif(sidoluhur).
instance_of(sidoluhur, ceplok).           instance_of(sidoluhur, motif_keraton).
berasal_dari(sidoluhur, surakarta).
menggunakan_teknik(sidoluhur, tulis).     menggunakan_teknik(sidoluhur, cap).
periode(sidoluhur, 1700).
warna_dominan(sidoluhur, soga).
filosofi(sidoluhur, "Harapan mencapai kedudukan dan budi pekerti yang luhur.").

motif(sidomukti).
instance_of(sidomukti, ceplok).           instance_of(sidomukti, motif_keraton).
berasal_dari(sidomukti, surakarta).
menggunakan_teknik(sidomukti, tulis).     menggunakan_teknik(sidomukti, cap).
periode(sidomukti, 1800).
warna_dominan(sidomukti, soga).
filosofi(sidomukti, "Harapan hidup mukti: bahagia, makmur, dan dihormati; dipakai pengantin.").

motif(sidoasih).
instance_of(sidoasih, ceplok).            instance_of(sidoasih, motif_keraton).
berasal_dari(sidoasih, surakarta).
menggunakan_teknik(sidoasih, tulis).      menggunakan_teknik(sidoasih, cap).
periode(sidoasih, 1800).
warna_dominan(sidoasih, soga).
filosofi(sidoasih, "Rumah tangga yang dipenuhi kasih sayang.").

motif(sidomulyo).
instance_of(sidomulyo, ceplok).           instance_of(sidomulyo, motif_keraton).
berasal_dari(sidomulyo, surakarta).
menggunakan_teknik(sidomulyo, tulis).
periode(sidomulyo, 1800).
warna_dominan(sidomulyo, soga).
% filosofi sidomulyo belum tercatat

motif(jlamprang).
instance_of(jlamprang, ceplok).           instance_of(jlamprang, motif_pesisiran).
berasal_dari(jlamprang, pekalongan).
menggunakan_teknik(jlamprang, tulis).     menggunakan_teknik(jlamprang, cap).
periode(jlamprang, 1800).                 % pengaruh kain patola India
warna_dominan(jlamprang, merah).
filosofi(jlamprang, "Ragam geometris tanpa makhluk bernyawa; perpaduan pengaruh India dan Islam.").

% ---------- Semen dan non-geometris keraton ----------
motif(semen_rama).
instance_of(semen_rama, semen).           instance_of(semen_rama, motif_keraton).
berasal_dari(semen_rama, surakarta).
menggunakan_teknik(semen_rama, tulis).    menggunakan_teknik(semen_rama, cap).
periode(semen_rama, 1700).
warna_dominan(semen_rama, soga).
filosofi(semen_rama, "Ajaran Asta Brata dari Rama kepada Wibisana: delapan sifat pemimpin.").

motif(semen_gede_sawat_gurdo).
instance_of(semen_gede_sawat_gurdo, semen). instance_of(semen_gede_sawat_gurdo, motif_keraton).
berasal_dari(semen_gede_sawat_gurdo, yogyakarta).
menggunakan_teknik(semen_gede_sawat_gurdo, tulis).
periode(semen_gede_sawat_gurdo, 1700).
warna_dominan(semen_gede_sawat_gurdo, soga).
filosofi(semen_gede_sawat_gurdo, "Sayap garuda (sawat) melambangkan kekuatan dan kebesaran penguasa.").

motif(wahyu_tumurun).
instance_of(wahyu_tumurun, semen).        instance_of(wahyu_tumurun, motif_keraton).
berasal_dari(wahyu_tumurun, surakarta).
menggunakan_teknik(wahyu_tumurun, tulis). menggunakan_teknik(wahyu_tumurun, cap).
periode(wahyu_tumurun, 1800).
warna_dominan(wahyu_tumurun, soga).
filosofi(wahyu_tumurun, "Harapan mendapat petunjuk dan rahmat (wahyu) dari Tuhan.").

motif(alas_alasan).
instance_of(alas_alasan, semen).          instance_of(alas_alasan, motif_keraton).
berasal_dari(alas_alasan, surakarta).
menggunakan_teknik(alas_alasan, tulis).
periode(alas_alasan, 1700).
warna_dominan(alas_alasan, hijau).
filosofi(alas_alasan, "Isi hutan (alas) melambangkan kesuburan dan kemakmuran alam semesta; dipakai sebagai dodot.").

motif(cemukiran).
instance_of(cemukiran, motif_nongeometris). instance_of(cemukiran, motif_keraton).
berasal_dari(cemukiran, yogyakarta).
menggunakan_teknik(cemukiran, tulis).
periode(cemukiran, 1700).
warna_dominan(cemukiran, soga).
filosofi(cemukiran, "Lidah api atau sinar yang melambangkan keagungan raja.").

motif(huk).
instance_of(huk, motif_nongeometris).     instance_of(huk, motif_keraton).
berasal_dari(huk, yogyakarta).
menggunakan_teknik(huk, tulis).
periode(huk, 1700).
warna_dominan(huk, soga).
filosofi(huk, "Pemimpin yang berbudi luhur, cerdas, dan melindungi rakyatnya.").

motif(sekar_jagad).
instance_of(sekar_jagad, motif_nongeometris). instance_of(sekar_jagad, motif_keraton).
berasal_dari(sekar_jagad, yogyakarta).    % juga diklaim Surakarta (tidak dicatat di sini)
menggunakan_teknik(sekar_jagad, tulis).   menggunakan_teknik(sekar_jagad, cap).
periode(sekar_jagad, 1700).
warna_dominan(sekar_jagad, soga).
filosofi(sekar_jagad, "Keindahan dan keragaman dunia (jagad); kebahagiaan yang dirangkai.").

motif(bango_tulak).
instance_of(bango_tulak, motif).          instance_of(bango_tulak, motif_keraton).  % tidak masuk kelas bentuk mana pun
berasal_dari(bango_tulak, surakarta).
menggunakan_teknik(bango_tulak, tulis).
periode(bango_tulak, 1600).
warna_dominan(bango_tulak, biru_tua).
filosofi(bango_tulak, "Paduan putih dan gelap sebagai penolak bala (tulak).").

% ---------- Pesisiran ----------
motif(mega_mendung_klasik).
instance_of(mega_mendung_klasik, mega_mendung). instance_of(mega_mendung_klasik, motif_pesisiran).
berasal_dari(mega_mendung_klasik, cirebon).
menggunakan_teknik(mega_mendung_klasik, tulis). menggunakan_teknik(mega_mendung_klasik, cap).
periode(mega_mendung_klasik, 1500).       % pengaruh Tiongkok, masa Sunan Gunung Jati
warna_dominan(mega_mendung_klasik, biru).
filosofi(mega_mendung_klasik, "Awan pembawa hujan yang menyejukkan: kesabaran dan pengendalian emosi.").

motif(wadasan).
instance_of(wadasan, motif_nongeometris). instance_of(wadasan, motif_pesisiran).
berasal_dari(wadasan, cirebon).
menggunakan_teknik(wadasan, tulis).       menggunakan_teknik(wadasan, cap).
periode(wadasan, 1500).
warna_dominan(wadasan, biru).
filosofi(wadasan, "Batu cadas (wadas) melambangkan keteguhan dan kekokohan.").

motif(paksi_naga_liman).
instance_of(paksi_naga_liman, motif_nongeometris). instance_of(paksi_naga_liman, motif_keraton).
berasal_dari(paksi_naga_liman, cirebon).  % motif keraton Kasepuhan Cirebon
menggunakan_teknik(paksi_naga_liman, tulis).
periode(paksi_naga_liman, 1600).
warna_dominan(paksi_naga_liman, merah).
filosofi(paksi_naga_liman, "Persatuan tiga kekuatan: burung (paksi), naga, dan gajah (liman).").

motif(buketan).
instance_of(buketan, motif_nongeometris). instance_of(buketan, motif_pesisiran).
berasal_dari(buketan, pekalongan).
menggunakan_teknik(buketan, tulis).       menggunakan_teknik(buketan, cap). menggunakan_teknik(buketan, kombinasi).
periode(buketan, 1800).                   % pengaruh Indo-Eropa
warna_dominan(buketan, merah_muda).
% filosofi buketan belum tercatat

motif(tiga_negeri).
instance_of(tiga_negeri, motif_nongeometris). instance_of(tiga_negeri, motif_pesisiran).
berasal_dari(tiga_negeri, lasem).         % pewarnaan juga di Pekalongan & Surakarta (tidak dicatat di sini)
menggunakan_teknik(tiga_negeri, tulis).
periode(tiga_negeri, 1900).
warna_dominan(tiga_negeri, merah).
filosofi(tiga_negeri, "Perpaduan tiga budaya: merah Lasem, biru Pekalongan, dan soga Surakarta.").

motif(gentongan).
instance_of(gentongan, motif_nongeometris). instance_of(gentongan, motif_pesisiran).
berasal_dari(gentongan, madura).
menggunakan_teknik(gentongan, tulis).
periode(gentongan, 1800).
warna_dominan(gentongan, merah).
% filosofi gentongan belum tercatat

motif(gajah_oling).
instance_of(gajah_oling, motif_nongeometris). instance_of(gajah_oling, motif_pesisiran).
berasal_dari(gajah_oling, banyuwangi).
menggunakan_teknik(gajah_oling, tulis).   menggunakan_teknik(gajah_oling, cap).
periode(gajah_oling, 1800).
warna_dominan(gajah_oling, hitam).
filosofi(gajah_oling, "Pengingat (eling) kepada Tuhan Yang Maha Besar.").

motif(pring_sedapur).
instance_of(pring_sedapur, motif_nongeometris). instance_of(pring_sedapur, motif_pesisiran).
berasal_dari(pring_sedapur, magetan).
menggunakan_teknik(pring_sedapur, tulis). menggunakan_teknik(pring_sedapur, cap).
periode(pring_sedapur, 1900).
warna_dominan(pring_sedapur, hijau).
filosofi(pring_sedapur, "Serumpun bambu: kerukunan dan saling melindungi.").

motif(simbut).
instance_of(simbut, motif_nongeometris).  instance_of(simbut, motif_pesisiran).
berasal_dari(simbut, banten).
menggunakan_teknik(simbut, cap).
periode(simbut, 2000).
warna_dominan(simbut, coklat).
% filosofi simbut belum tercatat

/* ======================================================================
   4. RELASI ANTAR-MOTIF
   ====================================================================== */

% --- turunan_dari(Turunan, Induk) : transitive di ontologi. Wajib ada sumber. ---
turunan_dari(parang_barong,  parang_rusak).   % [D02] Parang Rusak Barong: bentuk besar Parang Rusak, khusus raja
turunan_dari(parang_gendreh, parang_rusak).   % [PD27] disebut "Parang Rusak Gendreh" dalam daftar larangan
turunan_dari(parang_klitik,  parang_rusak).   % [D02] versi kecil dan halus dari Parang Rusak
turunan_dari(parang_kusumo,  parang_rusak).   % [MDH] pengembangan Parang Rusak di Surakarta
turunan_dari(parang_curigo,  parang_klitik).  % [KURASI] ukuran bilah kecil + isen keris; verifikasi
turunan_dari(kawung_bribil,  kawung_picis).   % [MBY] varian ukuran bulatan kawung
turunan_dari(kawung_sen,     kawung_bribil).  % [KURASI] urutan ukuran picis < bribil < sen; verifikasi
turunan_dari(sidomukti,      sidoluhur).      % [D02] Sidomukti dikembangkan dari Sidoluhur
turunan_dari(sidoasih,       sidoluhur).      % [MDH] keluarga motif "sido"
turunan_dari(sidomulyo,      sidomukti).      % [KURASI] keluarga motif "sido"; verifikasi
turunan_dari(wadasan,        mega_mendung_klasik). % [KURASI] sering dipadukan pada batik Cirebon; verifikasi

/* ======================================================================
   5. ATURAN PEMAKAIAN (dipangkas ~30% pada versi tidak lengkap)
   ====================================================================== */

% --- dilarang_untuk(Motif, Status) : [PD27] motif larangan Keraton Yogyakarta ---
dilarang_untuk(parang_rusak,           rakyat).
% [DIHAPUS] dilarang_untuk(parang_barong,          rakyat).
dilarang_untuk(parang_barong,          bangsawan).  % khusus raja
dilarang_untuk(parang_gendreh,         rakyat).
% [DIHAPUS] dilarang_untuk(parang_klitik,          rakyat).
dilarang_untuk(udan_liris,             rakyat).
dilarang_untuk(rujak_senthe,           rakyat).
% [DIHAPUS] dilarang_untuk(kawung_picis,           rakyat).
dilarang_untuk(kawung_bribil,          rakyat).
dilarang_untuk(kawung_sen,             rakyat).
dilarang_untuk(semen_gede_sawat_gurdo, rakyat).
% [DIHAPUS] dilarang_untuk(cemukiran,              rakyat).
dilarang_untuk(huk,                    rakyat).

% --- cocok_untuk(Motif, Acara) ---
% [DIHAPUS] cocok_untuk(parang_barong,          jumenengan).
cocok_untuk(parang_rusak,           jumenengan).
cocok_untuk(semen_gede_sawat_gurdo, jumenengan).
% [DIHAPUS] cocok_untuk(alas_alasan,            jumenengan).
cocok_untuk(kawung_picis,           labuhan).
cocok_untuk(bango_tulak,            ruwatan).
% [DIHAPUS] cocok_untuk(bango_tulak,            labuhan).
% tingkeban: tradisi tujuh kain
cocok_untuk(sidomukti,              tingkeban).
cocok_untuk(sidoluhur,              tingkeban).
cocok_untuk(parang_kusumo,          tingkeban).
% [DIHAPUS] cocok_untuk(semen_rama,             tingkeban).
cocok_untuk(udan_liris,             tingkeban).
cocok_untuk(grompol,                tingkeban).
% [DIHAPUS] cocok_untuk(slobog,                 layatan).
% pernikahan
cocok_untuk(truntum,                midodareni).
cocok_untuk(truntum,                panggih_rakyat).
% [DIHAPUS] cocok_untuk(truntum,                panggih_keraton).
cocok_untuk(sidomukti,              panggih_rakyat).
cocok_untuk(sidomukti,              panggih_keraton).
cocok_untuk(sidoluhur,              panggih_rakyat).
% [DIHAPUS] cocok_untuk(sidoasih,               panggih_rakyat).
cocok_untuk(grompol,                panggih_rakyat).
cocok_untuk(wahyu_tumurun,          panggih_rakyat).
% [DIHAPUS] cocok_untuk(sekar_jagad,            panggih_rakyat).
cocok_untuk(parang_kusumo,          panggih_keraton).
cocok_untuk(alas_alasan,            panggih_keraton).
% harian
% [DIHAPUS] cocok_untuk(mega_mendung_klasik,    kegiatan_harian).
cocok_untuk(buketan,                kegiatan_harian).
cocok_untuk(jlamprang,              kegiatan_harian).
cocok_untuk(gajah_oling,            kegiatan_harian).
% [DIHAPUS] cocok_untuk(pring_sedapur,          kegiatan_harian).

/* ======================================================================
   6. RULE UMUM
   Semua rule rekursif membawa daftar simpul yang sudah dikunjungi,
   sehingga tetap berhenti walaupun data mengandung siklus.
   ====================================================================== */

% subkelas_trans(A, B): A subclass (langsung/tidak langsung) dari B
subkelas_trans(A, B) :- subkelas_trans(A, B, [A]).
subkelas_trans(A, B, _) :- subkelas(A, B).
subkelas_trans(A, C, Dikunjungi) :-
    subkelas(A, B), \+ memberchk(B, Dikunjungi),
    subkelas_trans(B, C, [B|Dikunjungi]).

% is_a(X, Kelas): X individual/kelas yang termasuk Kelas (inheritance). Dipakai CQ1, CQ2, CQ4.
is_a(X, K) :- instance_of(X, K).
is_a(X, K) :- instance_of(X, K0), subkelas_trans(K0, K).
is_a(X, K) :- subkelas_trans(X, K).

% turunan(T, Induk): rekursif, aman dari siklus (CQ1)
turunan(T, Induk) :- turunan_(T, Induk, [T]).
turunan_(T, I, _) :- turunan_dari(T, I).
turunan_(T, I, Dikunjungi) :-
    turunan_dari(T, Antara), \+ memberchk(Antara, Dikunjungi),
    turunan_(Antara, I, [Antara|Dikunjungi]).

% Status sosial "lebih tinggi" tidak otomatis mewarisi larangan status lain:
% dilarang_untuk dicatat eksplisit per status.

% boleh_rakyat(M): motif yang tidak tercatat dilarang bagi rakyat (CWA, negation-as-failure). Dipakai CQ3.
boleh_rakyat(M) :- motif(M), \+ dilarang_untuk(M, rakyat).

% sakral(M): padanan defined class MotifSakral ≡ Motif ⊓ ∃cocokUntuk.UpacaraSakral. Dipakai CQ4.
sakral(M) :- motif(M), cocok_untuk(M, A), is_a(A, upacara_sakral).

/* ======================================================================
   6b. FAKTA DAN RULE CQ5-CQ6
   dilarang_pada/2 <-> dilarangPada (Motif -> Acara)
   mirip_dengan/2  <-> miripDengan  (symmetric di ontologi)
   Fakta di sini sama dengan individual di ontologi/batik.owl.
   ====================================================================== */
:- dynamic   dilarang_pada/2, mirip_dengan/2.
:- multifile dilarang_pada/2, mirip_dengan/2.

% --- dilarang_pada(Motif, Acara): pengecualian per acara, bukan per status ---
dilarang_pada(parang_rusak,  panggih_rakyat).  % [PD27] parang larangan tidak dipakai pengantin rakyat
dilarang_pada(parang_barong, panggih_rakyat).  % [PD27]
dilarang_pada(parang_klitik, panggih_rakyat).  % [PD27]
dilarang_pada(parang_kusumo, panggih_rakyat).  % [KURASI] parang_kusumo dipakai di panggih keraton; verifikasi

% --- mirip_dengan(A, B): dicatat SATU arah saja, seperti di ontologi ---
mirip_dengan(kawung_bribil, kawung_picis).    % [KURASI] varian ukuran bulatan kawung
mirip_dengan(kawung_picis,  kawung_sen).      % [KURASI] varian ukuran bulatan kawung

% CQ5 -- Exception (default + pengecualian, lewat negation-as-failure).
% Default: motif yang cocok untuk acara pernikahan apa pun boleh dipakai di pernikahan.
% Pengecualian: (a) motif dilarang untuk status itu, atau
%               (b) motif dilarang pada jenis pernikahan milik status itu.
% Di OWL tidak bisa ditulis sebagai default; kelas Pernikahan harus dipecah
% (PernikahanRakyat vs PernikahanKeraton) dan larangan dicatat per acara.
pernikahan_untuk_status(rakyat,    pernikahan_rakyat).
pernikahan_untuk_status(bangsawan, pernikahan_keraton).
pernikahan_untuk_status(raja,      pernikahan_keraton).

boleh_di_pernikahan(M, Status) :-
    pernikahan_untuk_status(Status, _),
    motif(M), cocok_untuk(M, A), is_a(A, pernikahan),
    \+ pengecualian_pernikahan(M, Status).

pengecualian_pernikahan(M, Status) :- dilarang_untuk(M, Status).
pengecualian_pernikahan(M, Status) :-
    pernikahan_untuk_status(Status, JenisPernikahan),
    dilarang_pada(M, A), is_a(A, JenisPernikahan).

% CQ6 -- Symmetry. Rule dua arah TANPA rekursi, sehingga tidak bisa loop.
% (Versi naif  mirip(X,Y) :- mirip(Y,X).  akan loop tanpa henti; lihat cq6.pl.)
mirip(X, Y) :- mirip_dengan(X, Y).
mirip(X, Y) :- mirip_dengan(Y, X), \+ mirip_dengan(X, Y).

/* ======================================================================
   7. RULE CQ7-CQ9 (PJ: Indra)
   Data pemakaian (CQ7) dan klaim daerah ganda (CQ9) disimpan di file
   terpisah, sama seperti di ontologi (di OWL keduanya membuat ontologi
   inconsistent atau mengubah jawaban CQ lain):
       batik_cq7_pelanggaran.pl  <-> ontologi/batik_cq7_pelanggaran.ttl
       batik_cq9_una.pl          <-> ontologi/batik_cq9_una.ttl
   ====================================================================== */

% Predikat data pemakaian (n-ary relation Pemakaian di ontologi).
% Dinyatakan dynamic agar query tetap gagal dengan tenang jika data CQ7 belum dimuat.
:- dynamic   pemakai/2, berstatus/2, motif_dipakai/2, pada_acara/2.
:- multifile pemakai/2, berstatus/2, motif_dipakai/2, pada_acara/2.

% motif_larangan(M): padanan defined class
%   MotifLarangan ≡ Motif ⊓ ∃dilarangUntuk.{rakyat}
motif_larangan(M) :- motif(M), dilarang_untuk(M, rakyat).

% pelanggaran(P, Orang, Motif, Status): pemakaian P oleh Orang berstatus Status
% memakai Motif yang dilarang untuk Status. Berlaku untuk status apa pun
% (rakyat dan bangsawan); aksioma OWL hanya menulis kasus rakyat. Dipakai CQ7.
pelanggaran(P, O, M, S) :-
    instance_of(P, pemakaian), pemakai(P, O), motif_dipakai(P, M),
    berstatus(O, S), dilarang_untuk(M, S).

% status_belum_diketahui(P, Orang, Motif): pemakaian motif larangan oleh orang
% yang statusnya tidak tercatat. CWA: bukan pelanggaran, karena berstatus/2 gagal.
% OWL juga tidak menyimpulkan apa-apa (OWA), tetapi karena alasan berbeda. Dipakai CQ7.
status_belum_diketahui(P, O, M) :-
    instance_of(P, pemakaian), pemakai(P, O), motif_dipakai(P, M),
    motif_larangan(M), \+ berstatus(O, _).

% filosofi_belum_tercatat(M): motif tanpa fakta filosofi/2 (negation-as-failure). Dipakai CQ8.
filosofi_belum_tercatat(M) :- motif(M), \+ filosofi(M, _).

% klaim_daerah_ganda(M, Daerah): motif dengan lebih dari satu daerah asal tercatat.
% Prolog memakai Unique Name Assumption: yogyakarta \== surakarta, jadi hasilnya
% hanya daftar klaim, tanpa kesimpulan lain. Dipakai CQ9.
klaim_daerah_ganda(M, Ds) :-
    motif(M), setof(D, berasal_dari(M, D), Ds), Ds = [_, _|_].

% --- Simulasi inferensi OWL untuk CQ9 (bahan pembanding, bukan perilaku asli Prolog) ---
% berasalDari functional + tanpa UNA => dua daerah dari motif yang sama disimpulkan
% sebagai individu yang sama (owl:sameAs). Di Prolog hal ini harus ditulis eksplisit.
daerah_sama_langsung(D1, D2) :-
    berasal_dari(M, D1), berasal_dari(M, D2), D1 \== D2.
% daerah_sama(D1, D2): penutupan transitif sameAs, aman dari siklus
daerah_sama(D1, D2) :- daerah_sama_(D1, D2, [D1]).
daerah_sama_(D1, D2, _) :- daerah_sama_langsung(D1, D2).
daerah_sama_(D1, D3, Dikunjungi) :-
    daerah_sama_langsung(D1, D2), \+ memberchk(D2, Dikunjungi),
    daerah_sama_(D2, D3, [D2|Dikunjungi]).
% asal_menurut_owl(M, D): berasal_dari ditambah semua daerah yang "sama" (perilaku reasoner)
asal_menurut_owl(M, D) :- berasal_dari(M, D).
asal_menurut_owl(M, D) :- berasal_dari(M, D0), daerah_sama(D0, D).
