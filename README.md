# Representasi Pengetahuan Motif Batik Nusantara

Final Project RSBP 2026, Kelompok 4. Pasangan A: **Rule-based (SWI-Prolog) vs Ontologi (Protégé + SPARQL)**.

Domain: motif batik Nusantara dan aturan pemakaiannya (hierarki motif, daerah asal, teknik, filosofi, turunan motif, motif larangan keraton, kecocokan motif untuk acara adat). Domain ini dipakai untuk membandingkan *closed world assumption* (Prolog) dengan *open world assumption* (OWL). Detail ada di [proposal](docs/proposal_kelompok4.pdf).

## Knowledge kasus

Sumber kebenaran: [`prolog/batik_kb.pl`](prolog/batik_kb.pl). Ringkasan di bawah mengikuti isi file itu; kode sumber ([D02], [PD27], [MDH], [MBY], [KURASI]) dijelaskan di header file.

Diagram dibuat otomatis dari KB oleh [`prolog/graf_kb.pl`](prolog/graf_kb.pl) (perintah ada di header file itu, butuh Graphviz).

### Hierarki class

```
motif
├── motif_geometris
│   ├── parang
│   ├── kawung
│   └── ceplok
├── motif_nongeometris
│   ├── semen
│   └── mega_mendung
├── motif_keraton          (sumbu kedua: lingkungan asal)
└── motif_pesisiran

acara
├── upacara_adat
│   ├── upacara_sakral
│   └── pernikahan
│       ├── pernikahan_rakyat
│       └── pernikahan_keraton
└── acara_harian
```

![Hierarki class dan 37 motif](docs/graf_hierarki.png)

### Individual non-motif

| Kelas | Individual |
|---|---|
| teknik | tulis, cap, kombinasi |
| status_sosial | raja, bangsawan, rakyat |
| daerah (9) | yogyakarta, surakarta, cirebon, pekalongan, lasem, madura, banyuwangi, magetan, banten |
| upacara_sakral | jumenengan, labuhan, ruwatan |
| upacara_adat | tingkeban, layatan |
| pernikahan | midodareni |
| pernikahan_rakyat / pernikahan_keraton | panggih_rakyat / panggih_keraton |
| acara_harian | kegiatan_harian |

### Motif (37)

Setiap motif juga punya `warna_dominan` dan (kecuali 7 motif) `filosofi`; lihat KB.

| Motif | Kelas bentuk | Lingkungan | Daerah | Periode | Teknik |
|---|---|---|---|---|---|
| parang_rusak | parang | keraton | yogyakarta | 1600 | tulis, cap |
| parang_barong | parang | keraton | yogyakarta | 1600 | tulis |
| parang_gendreh | parang | keraton | yogyakarta | 1700 | tulis |
| parang_klitik | parang | keraton | yogyakarta | 1700 | tulis, cap |
| parang_kusumo | parang | keraton | surakarta | 1700 | tulis, cap |
| parang_curigo | parang | keraton | surakarta | 1800 | tulis, kombinasi |
| udan_liris | motif_geometris | keraton | yogyakarta | 1700 | tulis, cap |
| rujak_senthe | motif_geometris | keraton | yogyakarta | 1800 | tulis |
| kawung_picis | kawung | keraton | yogyakarta | 900 | tulis, cap |
| kawung_bribil | kawung | keraton | yogyakarta | 1700 | tulis, cap |
| kawung_sen | kawung | keraton | yogyakarta | 1800 | tulis, cap |
| truntum | ceplok | keraton | surakarta | 1700 | tulis, cap |
| grompol | ceplok | keraton | yogyakarta | 1800 | tulis, cap |
| nitik | ceplok | keraton | yogyakarta | 1700 | tulis |
| slobog | ceplok | keraton | yogyakarta | 1700 | tulis, cap |
| sidoluhur | ceplok | keraton | surakarta | 1700 | tulis, cap |
| sidomukti | ceplok | keraton | surakarta | 1800 | tulis, cap |
| sidoasih | ceplok | keraton | surakarta | 1800 | tulis, cap |
| sidomulyo | ceplok | keraton | surakarta | 1800 | tulis |
| jlamprang | ceplok | pesisiran | pekalongan | 1800 | tulis, cap |
| semen_rama | semen | keraton | surakarta | 1700 | tulis, cap |
| semen_gede_sawat_gurdo | semen | keraton | yogyakarta | 1700 | tulis |
| wahyu_tumurun | semen | keraton | surakarta | 1800 | tulis, cap |
| alas_alasan | semen | keraton | surakarta | 1700 | tulis |
| cemukiran | motif_nongeometris | keraton | yogyakarta | 1700 | tulis |
| huk | motif_nongeometris | keraton | yogyakarta | 1700 | tulis |
| sekar_jagad | motif_nongeometris | keraton | yogyakarta | 1700 | tulis, cap |
| bango_tulak | motif (tanpa kelas bentuk) | keraton | surakarta | 1600 | tulis |
| paksi_naga_liman | motif_nongeometris | keraton | cirebon | 1600 | tulis |
| mega_mendung_klasik | mega_mendung | pesisiran | cirebon | 1500 | tulis, cap |
| wadasan | motif_nongeometris | pesisiran | cirebon | 1500 | tulis, cap |
| buketan | motif_nongeometris | pesisiran | pekalongan | 1800 | tulis, cap, kombinasi |
| tiga_negeri | motif_nongeometris | pesisiran | lasem | 1900 | tulis |
| gentongan | motif_nongeometris | pesisiran | madura | 1800 | tulis |
| gajah_oling | motif_nongeometris | pesisiran | banyuwangi | 1800 | tulis, cap |
| pring_sedapur | motif_nongeometris | pesisiran | magetan | 1900 | tulis, cap |
| simbut | motif_nongeometris | pesisiran | banten | 2000 | cap |

### Turunan motif (`turunan_dari`, transitif)

```
parang_rusak ── parang_barong, parang_gendreh, parang_kusumo
             └─ parang_klitik ── parang_curigo*
kawung_picis ── kawung_bribil ── kawung_sen*
sidoluhur    ── sidoasih
             └─ sidomukti ── sidomulyo*
mega_mendung_klasik ── wadasan*
```
![Turunan motif](docs/graf_turunan.png)

`*` = [KURASI], dugaan tim dari kemiripan bentuk, perlu verifikasi.

### Aturan pemakaian

**Dilarang untuk rakyat** ([PD27], 12 motif): parang_rusak, parang_barong, parang_gendreh, parang_klitik, udan_liris, rujak_senthe, kawung_picis, kawung_bribil, kawung_sen, semen_gede_sawat_gurdo, cemukiran, huk. **parang_barong** juga dilarang untuk bangsawan (khusus raja).

**Cocok untuk acara:**

| Acara | Motif |
|---|---|
| jumenengan | parang_barong, parang_rusak, semen_gede_sawat_gurdo, alas_alasan |
| labuhan | kawung_picis, bango_tulak |
| ruwatan | bango_tulak |
| tingkeban | sidomukti, sidoluhur, parang_kusumo, semen_rama, udan_liris, grompol |
| layatan | slobog |
| midodareni | truntum |
| panggih_rakyat | truntum, sidomukti, sidoluhur, sidoasih, grompol, wahyu_tumurun, sekar_jagad |
| panggih_keraton | truntum, sidomukti, parang_kusumo, alas_alasan |
| kegiatan_harian | mega_mendung_klasik, buketan, jlamprang, gajah_oling, pring_sedapur |

![Aturan pemakaian: cocok_untuk dan dilarang_untuk](docs/graf_pemakaian.png)

### Rule

| Rule | Arti | Dipakai |
|---|---|---|
| `subkelas_trans(A, B)` | A subclass langsung/tidak langsung dari B | `is_a` |
| `is_a(X, K)` | X termasuk kelas K lewat inheritance | CQ1, CQ2, CQ4 |
| `turunan(T, I)` | T turunan langsung/tidak langsung dari I | CQ1 |
| `boleh_rakyat(M)` | motif tidak tercatat dilarang bagi rakyat (CWA, `\+`) | CQ3 |
| `sakral(M)` | motif cocok untuk acara yang `is_a` upacara_sakral (padanan defined class `MotifSakral`) | CQ4 |

Rule rekursif membawa daftar simpul dikunjungi, jadi tetap berhenti walau data mengandung siklus.

## Struktur repo

```
.
├── README.md
├── docs/
│   ├── proposal_kelompok4.pdf
│   └── graf_*.png / .dot         diagram knowledge (dari graf_kb.pl)
└── prolog/                      model rule-based (SWI-Prolog)
    ├── README.md                cara demo + isi knowledge
    ├── CQ1_4_penjelasan.md      bahan laporan CQ1–CQ4
    ├── batik_kb.pl              knowledge base (fakta + rule)
    ├── batik_kb_tidak_lengkap.pl
    ├── batik_aturan_dihapus.pl
    ├── cq1.pl … cq4.pl          query + demo per CQ
    ├── semua_cq.pl
    ├── uji_kb.pl
    ├── graf_kb.pl               ekspor KB ke diagram Graphviz
    └── uji_monotonisitas.pl
```

## Menjalankan (Prolog)

Butuh [SWI-Prolog](https://www.swi-prolog.org/) 9 atau lebih baru.

```
cd prolog
swipl semua_cq.pl
?- tampilkan_semua_cq.
?- demo_cq1.

swipl -g run_tests -t halt uji_kb.pl
swipl -g uji_monotonisitas -t halt uji_monotonisitas.pl
```

Panduan lengkap ada di [prolog/README.md](prolog/README.md).

## Status

| CQ | Topik | PJ | Prolog | OWL / SPARQL |
|---|---|---|---|---|
| CQ1 | Transitivity | Raymond | selesai | belum |
| CQ2 | Fakta + inheritance | Raymond | selesai | belum |
| CQ3 | CWA vs OWA | Justin | selesai | belum |
| CQ4 | Rule vs defined class | Justin | selesai | belum |
| CQ5 | Exception | Farrel | belum | belum |
| CQ6 | Symmetry | Farrel | belum | belum |
| CQ7 | Deteksi pelanggaran | Indra | belum | belum |
| CQ8 | Informasi tidak lengkap | Indra | belum | belum |
| CQ9 | Unique Name Assumption | Indra | belum | belum |
