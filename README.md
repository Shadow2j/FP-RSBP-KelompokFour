# Representasi Pengetahuan Motif Batik Nusantara

Final Project RSBP 2026, Kelompok 4. Pasangan A: **Rule-based (SWI-Prolog) vs Ontologi (Protégé + SPARQL)**.

Domain: motif batik Nusantara dan aturan pemakaiannya (hierarki motif, daerah asal, teknik, filosofi, turunan motif, motif larangan keraton, kecocokan motif untuk acara adat). Domain ini dipakai untuk membandingkan *closed world assumption* (Prolog) dengan *open world assumption* (OWL). Detail ada di [proposal](docs/proposal_kelompok4.pdf).

## Struktur repo

```
.
├── README.md
├── docs/
│   └── proposal_kelompok4.pdf
└── prolog/                      model rule-based (SWI-Prolog)
    ├── README.md                cara demo + isi knowledge
    ├── CQ1_4_penjelasan.md      bahan laporan CQ1–CQ4
    ├── batik_kb.pl              knowledge base (fakta + rule)
    ├── batik_kb_tidak_lengkap.pl
    ├── batik_aturan_dihapus.pl
    ├── cq1.pl … cq4.pl          query + demo per CQ
    ├── semua_cq.pl
    ├── uji_kb.pl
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
