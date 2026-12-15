# CQ1–CQ4 di Prolog (rule-based)

Diuji dengan SWI-Prolog 11.0.1. Demo per CQ (satu file per CQ; `batik_kb.pl` dimuat otomatis jika belum ada KB yang dimuat):

```
swipl -g demo_cq1 -t halt cq1.pl     % Raymond
swipl -g demo_cq2 -t halt cq2.pl     % Raymond
swipl -g demo_cq3 -t halt cq3.pl     % Justin
swipl -g demo_cq4 -t halt cq4.pl     % Justin
```

Pembagian file: `batik_kb.pl` hanya berisi knowledge (fakta + rule umum seperti `is_a/2`, `turunan/2`, `boleh_rakyat/1`, `sakral/1`). Query `cqN` dan demonya ada di `cqN.pl`. KB versi tidak lengkap dipakai dengan `?- [batik_kb_tidak_lengkap, semua_cq].`

## Ringkasan untuk matriks

| CQ | Jenis | Baris rule Prolog | Ekspresivitas | Inferensi | Versi tidak lengkap | Hipotesis |
|---|---|---|---|---|---|---|
| CQ1 | Transitivity | 7 (`turunan/2` + `cq1/2`) | perlu trik: rule rekursif + daftar simpul dikunjungi | ±105 | sama (tak ada fakta turunan yang dihapus) | terbukti |
| CQ2 | Fakta + inheritance | 16 (`subkelas_trans` 5, `is_a` 3, `cq2` 8) | perlu trik: rule subclass rekursif + `sort/4` | ±1.370 | sama | terbukti (hasil 12 motif) |
| CQ3 | CWA vs OWA | 3 (`boleh_rakyat/1` + `cq3/1`) | langsung: `\+` | ±100 | 29 motif (lengkap: 25) | terbukti, non-monoton |
| CQ4 | Rule vs defined class | 3 (`sakral/1` + `cq4/1`), memakai ulang `is_a` | langsung | ±765 | 4 motif (lengkap: 6) | terbukti, monoton |

Inferensi diukur dengan `call_time/2` pada KB lengkap; angkanya bergeser beberapa inferensi antar-run. Panggilan pertama dalam satu sesi lebih mahal karena SWI-Prolog memuat otomatis predikat library yang dipakai (mis. CQ2 ±33.000 karena `list_to_set/2`); angka di tabel diambil dari panggilan kedua.

---

## CQ1: turunan langsung/tidak langsung dari motif induk

**Rule** (`batik_kb.pl:526-530`, query `cq1.pl:10-12`):

```prolog
turunan(T, Induk) :- turunan_(T, Induk, [T]).
turunan_(T, I, _) :- turunan_dari(T, I).
turunan_(T, I, Dikunjungi) :-
    turunan_dari(T, Antara), \+ memberchk(Antara, Dikunjungi),
    turunan_(Antara, I, [Antara|Dikunjungi]).

cq1(Induk, Daftar) :- setof(T, turunan(T, Induk), Daftar), !.
cq1(_, []).
```

**Query:** `?- cq1(parang_rusak, L).`

**Hasil:**
- semua: `[parang_barong, parang_curigo, parang_gendreh, parang_klitik, parang_kusumo]`
- langsung (fakta): `parang_barong, parang_gendreh, parang_klitik, parang_kusumo`
- tidak langsung (hasil rekursi): `parang_curigo`, lewat jalur `parang_curigo -> parang_klitik -> parang_rusak`
- keluarga besar Parang (`cq1_keluarga(parang, L)`): 6 motif, termasuk `parang_rusak`
- contoh lain: `cq1(sidoluhur, L)` → `[sidoasih, sidomukti, sidomulyo]` (`sidomulyo` lewat `sidomukti`)

**Analisis:** Prolog tidak tahu bahwa `turunan_dari` transitif. Sifat itu harus ditulis sendiri sebagai rule rekursif. Daftar `Dikunjungi` diperlukan agar query tetap berhenti jika data mengandung siklus (diuji di `uji_kb.pl`, unit `tanpa_loop`). Di OWL cukup satu aksioma: `turunanDari` dideklarasikan `TransitiveProperty`, dan reasoner menyimpulkan `parang_curigo turunanDari parang_rusak` sendiri. **Hipotesis terbukti.**

Catatan data: hasil tidak langsung bergantung pada `turunan_dari(parang_curigo, parang_klitik)` yang bertanda `[KURASI]` dan belum diverifikasi.

---

## CQ2: motif geometris asal Yogyakarta beserta teknik, urut periode

**Rule** (`batik_kb.pl:514-523`, query `cq2.pl:11-18`):

```prolog
subkelas_trans(A, B) :- subkelas_trans(A, B, [A]).
subkelas_trans(A, B, _) :- subkelas(A, B).
subkelas_trans(A, C, Dikunjungi) :-
    subkelas(A, B), \+ memberchk(B, Dikunjungi),
    subkelas_trans(B, C, [B|Dikunjungi]).

is_a(X, K) :- instance_of(X, K).
is_a(X, K) :- instance_of(X, K0), subkelas_trans(K0, K).
is_a(X, K) :- subkelas_trans(X, K).

cq2(Daerah, Hasil) :-
    findall(P-M-Ts,
            ( motif(M), is_a(M, motif_geometris), berasal_dari(M, Daerah),
              periode(M, P),
              findall(T, menggunakan_teknik(M, T), Ts) ),
            L0),
    sort(0, @=<, L0, L1),
    list_to_set(L1, Hasil).
```

**Query:** `?- cq2(yogyakarta, L).`

**Hasil (12 motif):**

| Periode | Motif | Teknik |
|---|---|---|
| 900 | kawung_picis | tulis, cap |
| 1600 | parang_barong | tulis |
| 1600 | parang_rusak | tulis, cap |
| 1700 | kawung_bribil | tulis, cap |
| 1700 | nitik | tulis |
| 1700 | parang_gendreh | tulis |
| 1700 | parang_klitik | tulis, cap |
| 1700 | slobog | tulis, cap |
| 1700 | udan_liris | tulis, cap |
| 1800 | grompol | tulis, cap |
| 1800 | kawung_sen | tulis, cap |
| 1800 | rujak_senthe | tulis |

**Analisis:** Tidak ada motif yang tercatat langsung sebagai `motif_geometris` kecuali `udan_liris` dan `rujak_senthe`. Sisanya masuk lewat `parang`, `kawung`, atau `ceplok`. Jadi Prolog butuh `is_a/2` dan `subkelas_trans/2` yang rekursif. Urutan dibuat dengan `sort/4` (periode, lalu nama). Di OWL, keanggotaan `MotifGeometris` langsung didapat dari hierarki class (`rdfs:subClassOf`). SPARQL memakai `FILTER` dan `ORDER BY ?periode ?motif`. Hasilnya harus sama. **Hipotesis terbukti di sisi Prolog**; kesamaan hasil dicek setelah query SPARQL jadi.

Biaya: sekitar 1.370 inferensi, paling mahal dari CQ1–CQ4 karena `is_a/2` (dengan `subkelas_trans/2` rekursif) dicoba untuk semua 37 motif sebelum filter daerah. Pada panggilan pertama dalam satu sesi angkanya sekitar 33.000, tetapi selisih itu ongkos autoload `list_to_set/2` dari `library(lists)`, bukan ongkos query: jika library dimuat lebih dulu, panggilan pertama pun 1.370. Urutan goal tidak ditukar (`berasal_dari` dulu) agar tetap sejajar dengan definisi CQ.


---

## CQ3: motif yang boleh dipakai rakyat biasa

**Rule** (`batik_kb.pl:536`, query `cq3.pl:11-12`):

```prolog
boleh_rakyat(M) :- motif(M), \+ dilarang_untuk(M, rakyat).
cq3(Daftar) :- setof(M, boleh_rakyat(M), Daftar), !.
cq3([]).
```

**Query:** `?- cq3(L).`

**Hasil:** 25 dari 37 motif boleh dipakai rakyat:
`alas_alasan, bango_tulak, buketan, gajah_oling, gentongan, grompol, jlamprang, mega_mendung_klasik, nitik, paksi_naga_liman, parang_curigo, parang_kusumo, pring_sedapur, sekar_jagad, semen_rama, sidoasih, sidoluhur, sidomukti, sidomulyo, simbut, slobog, tiga_negeri, truntum, wadasan, wahyu_tumurun`.

12 motif tercatat larangan [PD27]: `parang_rusak, parang_barong, parang_gendreh, parang_klitik, udan_liris, rujak_senthe, kawung_picis, kawung_bribil, kawung_sen, semen_gede_sawat_gurdo, cemukiran, huk`.

**Versi tidak lengkap:** 29 motif boleh. Empat motif larangan (`cemukiran, kawung_picis, parang_barong, parang_klitik`) ikut dianggap boleh karena faktanya dihapus. Saat fakta dikembalikan, keempatnya **hilang** dari jawaban.

**Analisis:** `\+` adalah negation-as-failure dengan closed world assumption: yang tidak tercatat dilarang dianggap boleh. Akibatnya:
1. Kesimpulan **non-monoton**: menambah fakta bisa menghapus jawaban (terbukti di `uji_monotonisitas.pl`).
2. Data yang tidak lengkap menghasilkan jawaban yang salah tanpa peringatan (`parang_barong`, motif khusus raja, dinyatakan boleh bagi rakyat).

SPARQL `FILTER NOT EXISTS` (query CQ3 di `ontologi/queries_snap.sparql`) berperilaku sama (CWA pada data): hasilnya 25 motif, sama dengan Prolog. DL Query `Motif and not (dilarangUntuk value rakyat)` dengan open world assumption menghasilkan **kosong**, karena reasoner tidak bisa menyimpulkan bahwa larangan *tidak ada*, kecuali ditambah closure axiom per motif. **Hipotesis terbukti di sisi Prolog.**

---

## CQ4: motif yang tergolong sakral

**Rule** (`batik_kb.pl:539`, query `cq4.pl:11-12`):

```prolog
% padanan defined class MotifSakral ≡ Motif ⊓ ∃cocokUntuk.UpacaraSakral
sakral(M) :- motif(M), cocok_untuk(M, A), is_a(A, upacara_sakral).
cq4(Daftar) :- setof(M, sakral(M), Daftar), !.
cq4([]).
```

**Query:** `?- cq4(L).`

**Hasil:** `[alas_alasan, bango_tulak, kawung_picis, parang_barong, parang_rusak, semen_gede_sawat_gurdo]`

| Motif | Upacara sakral |
|---|---|
| alas_alasan | jumenengan |
| bango_tulak | labuhan, ruwatan |
| kawung_picis | labuhan |
| parang_barong | jumenengan |
| parang_rusak | jumenengan |
| semen_gede_sawat_gurdo | jumenengan |

**Versi tidak lengkap:** 4 motif (`alas_alasan` dan `parang_barong` tidak muncul). Saat fakta dikembalikan, jawaban hanya **bertambah**.

**Analisis:** Rule `sakral/1` adalah terjemahan langsung defined class: satu klausa, tanpa negasi, jadi monoton seperti OWL. Bedanya ada pada cara menulis dan menjalankan:
- Prolog: rule dievaluasi saat query (backward chaining). Hasil tidak tersimpan sebagai pengetahuan; untuk "apakah X sakral?" rule dijalankan ulang.
- OWL: `MotifSakral` didefinisikan dengan `owl:equivalentClass`, lalu reasoner (HermiT/Pellet) mengklasifikasikan individual ke class itu. Hasilnya bisa dipakai aksioma lain, dan reasoner juga bisa menyimpulkan subsumption antar-class.

Hasil kedua model harus sama. **Hipotesis terbukti di sisi Prolog**; kesamaan dicek setelah ontologi jadi.

---

## Kesimpulan CQ1–CQ4

- CQ1 dan CQ2: Prolog harus menulis sendiri sifat transitif dan inheritance (rekursi + pencegah siklus). OWL mendapatkannya dari deklarasi property/class.
- CQ3: satu-satunya CQ di kelompok ini yang memakai negasi, dan satu-satunya yang non-monoton.
- CQ4: rule dan defined class setara secara logika; yang berbeda adalah kapan dan bagaimana kesimpulan dihitung.
