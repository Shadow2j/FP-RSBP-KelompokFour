# Basis pengetahuan Prolog: motif batik Nusantara (RSBP 2026)

Diuji dengan SWI-Prolog 9.0.4 dan 11.0.1. Semua 86 unit test lulus (`uji_kb.pl`).

Cakupan: CQ1–CQ9. CQ5–CQ6 (`cq5.pl`, `cq6.pl`, fakta `dilarang_pada/2` dan `mirip_dengan/2` di bagian 6b KB) masih draft.

| File | Isi |
|---|---|
| `batik_kb.pl` | KB utama: 37 motif, 9 daerah, 9 acara, hierarki class, rule. Hanya knowledge, tanpa query |
| `batik_kb_tidak_lengkap.pl` | Salinan KB utama dengan 14 dari 44 fakta aturan pemakaian (32%) dihapus |
| `batik_aturan_dihapus.pl` | 14 fakta yang dihapus, untuk ditambahkan kembali |
| `uji_kb.pl` | Unit test plunit, termasuk uji rule tetap berhenti walau data mengandung siklus |
| `uji_monotonisitas.pl` | Membandingkan jawaban CQ sebelum/sesudah fakta yang dihapus dikembalikan |
| `cq1.pl` … `cq4.pl`, `cq7.pl` … `cq9.pl` | Query + demo per CQ, satu file per CQ. Memuat `batik_kb.pl` otomatis jika belum ada KB yang dimuat |
| `batik_cq7_pelanggaran.pl` | Data pemakaian untuk CQ7 (dimuat otomatis oleh `cq7.pl`) |
| `batik_cq9_una.pl` | Klaim daerah ganda untuk CQ9 (dimuat manual, karena mengubah jawaban CQ lain) |
| `semua_cq.pl` | Memuat semua `cqN.pl` + `tampilkan_semua_cq` |
| `hierarki.pl` | Hierarki class sebagai pohon teks (`?- hierarki.`, `?- hierarki(acara).`), padanan tab Classes di Protégé |
| `CQ1_4_penjelasan.md` | Bahan laporan CQ1–CQ4: rule, query, hasil, analisis hipotesis |

## Melihat keseluruhan knowledge

Semua knowledge ada di **`batik_kb.pl`**. Buka file itu di editor apa pun (VS Code, Notepad), atau dari Prolog dengan `?- edit(batik_kb).`

| Bagian di `batik_kb.pl` | Baris | Isi |
|---|---|---|
| Header | 1–57 | Konvensi nama Prolog ↔ OWL, kode sumber ([D02], [PD27], …), deklarasi predikat |
| 1. Hierarki class | 58–81 | `subkelas/2`: motif (geometris/nongeometris, keraton/pesisiran) dan acara |
| 2. Individual non-motif | 82–117 | `instance_of/2`: teknik, status sosial, 9 daerah, 9 acara |
| 3. Motif | 118–427 | 37 motif: kelas, `berasal_dari`, `menggunakan_teknik`, `periode`, `warna_dominan`, `filosofi` |
| 4. Relasi antar-motif | 428–444 | `turunan_dari/2`, masing-masing dengan sumber |
| 5. Aturan pemakaian | 445–499 | `dilarang_untuk/2`, `cocok_untuk/2` |
| 6. Rule umum | 500–532 | `subkelas_trans`, `is_a`, `turunan`, `boleh_rakyat`, `sakral` |

Dari prompt Prolog (setelah `?- [batik_kb].` atau membuka salah satu `cqN.pl`):

```prolog
% SATU PROMPT, seluruh knowledge yang sedang dimuat (fakta + rule, tanpa komentar,
% hanya predikat dari batik_kb.pl; ganti batik_kb jadi batik_kb_tidak_lengkap jika versi itu yang dimuat)
?- absolute_file_name(batik_kb, F, [file_type(prolog), access(read)]), forall(source_file(H, F), (functor(H, N, A), listing(N/A))).

% SATU PROMPT, isi file batik_kb.pl apa adanya (termasuk komentar dan sumber)
?- read_file_to_string('batik_kb.pl', S, []), write(S).
```

Bedanya: `listing` menampilkan apa yang benar-benar **diketahui Prolog saat ini**, termasuk fakta yang ditambah setelahnya (misalnya setelah `[batik_aturan_dihapus]`). `read_file_to_string` hanya menampilkan teks file. `?- listing.` saja juga bisa, tapi ikut menampilkan predikat sistem SWI-Prolog.

Per bagian:

```prolog
% semua fakta satu predikat
?- listing(motif/1).
?- listing(turunan_dari/2).
?- listing(dilarang_untuk/2).
?- listing(cocok_untuk/2).
?- listing(subkelas/2).

% isi rule
?- listing(is_a/2).
?- listing(sakral/1).

% semua yang diketahui tentang satu motif (ganti parang_rusak dengan motif lain)
?- M = parang_rusak, forall((member(P, [instance_of, berasal_dari, menggunakan_teknik, periode, warna_dominan, filosofi, turunan_dari, dilarang_untuk, cocok_untuk]), call(P, M, V)), format("~w: ~w~n", [P, V])).

% jumlah fakta per predikat (ringkasan isi KB)
?- forall(member(N/A, [motif/1, subkelas/2, instance_of/2, berasal_dari/2, menggunakan_teknik/2, turunan_dari/2, dilarang_untuk/2, cocok_untuk/2, periode/2, warna_dominan/2, filosofi/2]), (functor(G, N, A), aggregate_all(count, G, C), format("~w~t~22|~w~n", [N/A, C]))).
```

Ringkasan isi KB lengkap: 37 `motif`, 15 `subkelas`, 98 `instance_of`, 37 `berasal_dari`, 61 `menggunakan_teknik`, 11 `turunan_dari`, 13 `dilarang_untuk`, 31 `cocok_untuk`, 37 `periode`, 37 `warna_dominan`, 30 `filosofi` (7 motif belum punya filosofi).

## Cara demo

### 1. Membuka SWI-Prolog di folder ini

- **Paling mudah:** klik dua kali `cq1.pl` (atau file `.pl` lain). Jendela SWI-Prolog terbuka dan file langsung dimuat.
- **Dari Start Menu:** buka SWI-Prolog, lalu pindah folder dan muat file:
  ```prolog
  ?- working_directory(_, 'C:/.../FP/prolog').   % pakai '/', bukan '\'
  ?- [cq1, cq2, cq3, cq4].
  ```
- **Terminal:** `swipl cq1.pl cq2.pl cq3.pl cq4.pl`. Di Windows, jika `swipl` belum ada di PATH: `& "C:\Program Files\swipl\bin\swipl.exe" ...`

Setiap query diakhiri titik (`.`). Tekan `;` untuk jawaban berikutnya, dan `w` untuk menampilkan daftar yang terpotong `...`.

### 2. Demo CQ1–CQ4 (satu file per CQ)

| CQ | PJ | Perintah | Yang ditampilkan |
|---|---|---|---|
| CQ1 | Raymond | `demo_cq1.` / `demo_cq1(sidoluhur).` | turunan langsung vs tidak langsung + jalurnya |
| CQ2 | Raymond | `demo_cq2.` / `demo_cq2(surakarta).` | tabel periode-motif-teknik |
| CQ3 | Justin | `demo_cq3.` | motif boleh vs motif tercatat larangan |
| CQ4 | Justin | `demo_cq4.` | motif sakral + upacara penyebabnya |
| CQ7 | Indra | `demo_cq7.` | pelanggaran oleh rakyat, pelanggaran semua status, status tidak tercatat |
| CQ8 | Indra | `demo_cq8.` | motif yang filosofinya belum tercatat |
| CQ9 | Indra | `demo_cq9.` lalu `[batik_cq9_una].` dan `demo_cq9.` lagi | klaim daerah ganda (UNA) vs simulasi `owl:sameAs` |

Semua CQ1–CQ4 sekaligus: `?- [semua_cq].` lalu `?- tampilkan_semua_cq.`

Struktur: `batik_kb.pl` hanya berisi knowledge (fakta + rule). Query ada di `cqN.pl`, jadi KB yang sama bisa ditanya dengan query yang sama, baik versi lengkap maupun tidak lengkap.

### 3. Demo data tidak lengkap dan monotonisitas (CQ3 vs CQ4)

Buka sesi baru, muat versi tidak lengkap, lalu kembalikan fakta yang dihapus:
```prolog
?- [batik_kb_tidak_lengkap, semua_cq].
?- cq3(L), length(L, N).        % N = 29 (motif larangan ikut dianggap boleh)
?- cq4(L).                      % 4 motif
?- [batik_aturan_dihapus].
?- cq3(L), length(L, N).        % N = 25 -> jawaban HILANG: NAF tidak monoton
?- cq4(L).                      % 6 motif -> jawaban hanya BERTAMBAH
```
Ringkasan otomatis CQ1–CQ4: `swipl -g uji_monotonisitas -t halt uji_monotonisitas.pl`

### 4. Melihat langkah inferensi (tracer grafis)

Awali query dengan `gtrace,`. Pilih query kecil supaya langkahnya sedikit:
```prolog
?- gtrace, turunan(parang_curigo, parang_rusak).        % CQ1: rekursi curigo -> klitik -> rusak
?- gtrace, is_a(kawung_picis, motif_geometris).        % CQ2: inheritance lewat kelas kawung
?- gtrace, boleh_rakyat(truntum).                      % CQ3: dilarang_untuk FAIL, \+ jadi true
?- gtrace, sakral(bango_tulak).                        % CQ4: cocok_untuk + is_a upacara_sakral
?- nodebug.                                            % matikan mode debug
```
Tombol: `Spasi` = creep (masuk satu langkah), `s` = skip, `n` = lanjut sampai selesai, `a` = abort.
Breakpoint di satu rule: `?- gspy(turunan_/3).` lalu jalankan query biasa; hapus dengan `?- nospyall.`

### 5. Biaya query (kriteria "waktu query" di matriks)

```prolog
?- time(cq2(yogyakarta, L)).     % jumlah inferensi + waktu CPU
?- profile(demo_cq2).            % jendela profiler: predikat paling mahal (is_a, subkelas_trans)
```
Query di KB ini selesai dalam milidetik, jadi angka inferensi dari `time/1` lebih stabil daripada persentase profiler.

### 6. Mengubah data saat demo

`?- edit(batik_kb).` membuka editor bawaan (PceEmacs). Bisa juga dengan VS Code. Setelah menyimpan perubahan, ketik `?- make.` untuk memuat ulang tanpa menutup Prolog.

### 7. Unit test

```
swipl -g run_tests -t halt uji_kb.pl
swipl -g uji_monotonisitas -t halt uji_monotonisitas.pl
```

## Query per CQ

| CQ | Query | Catatan |
|---|---|---|
| CQ1 | `cq1(parang_rusak, L)`, `cq1_keluarga(parang, L)` | `turunan/2` rekursif dengan daftar simpul dikunjungi |
| CQ2 | `cq2(yogyakarta, L)` | hasil `Periode-Motif-[Teknik]`, urut periode lalu nama |
| CQ3 | `cq3(L)`, `boleh_rakyat(M)` | `\+ dilarang_untuk(M, rakyat)` |
| CQ4 | `cq4(L)`, `sakral(M)` | `cocok_untuk(M, A), is_a(A, upacara_sakral)` |
| CQ7 | `cq7(L)`, `cq7_semua(L)`, `cq7_status_tidak_diketahui(L)` | `pelanggaran/4`: `berstatus(O, S), dilarang_untuk(M, S)` |
| CQ8 | `cq8(L)` | `\+ filosofi(M, _)` |
| CQ9 | `cq9(L)`, `cq9_simulasi_owl(L)` | `setof(D, berasal_dari(M, D), Ds)`, panjang > 1 |

## Keputusan pemodelan

- `rakyat`, `raja`, `bangsawan` adalah individual (`instance_of(_, status_sosial)`).
- `pernikahan` adalah class dengan subclass `pernikahan_rakyat` dan `pernikahan_keraton`. Individual acara: `panggih_rakyat`, `panggih_keraton`, `midodareni`, `jumenengan`, `labuhan`, `ruwatan`, `tingkeban`, `layatan`, `kegiatan_harian`.
- `periode/2` berupa integer (perkiraan tahun awal abad) agar bisa diurutkan, padanan `xsd:integer`.
- Tiap motif hanya punya satu `berasal_dari/2` (padanan `berasalDari` functional). Klaim daerah tambahan belum dicatat.
- Tiap `turunan_dari/2` punya komentar sumber. Yang bertanda `[KURASI]` adalah dugaan dari kemiripan bentuk dan perlu diverifikasi; `[RISET]` perlu dicek ke sumber primer.

## Hasil KB utama

```
CQ1  turunan parang_rusak: [parang_barong,parang_curigo,parang_gendreh,parang_klitik,parang_kusumo]
CQ1  turunan sidoluhur:    [sidoasih,sidomukti,sidomulyo]
CQ2  geometris Yogyakarta (periode-motif-teknik):
       900-kawung_picis-[tulis,cap]
       1600-parang_barong-[tulis]
       1600-parang_rusak-[tulis,cap]
       1700-kawung_bribil-[tulis,cap]
       1700-nitik-[tulis]
       1700-parang_gendreh-[tulis]
       1700-parang_klitik-[tulis,cap]
       1700-slobog-[tulis,cap]
       1700-udan_liris-[tulis,cap]
       1800-grompol-[tulis,cap]
       1800-kawung_sen-[tulis,cap]
       1800-rujak_senthe-[tulis]
CQ3  boleh rakyat (25): [alas_alasan,bango_tulak,buketan,gajah_oling,gentongan,grompol,jlamprang,mega_mendung_klasik,nitik,paksi_naga_liman,parang_curigo,parang_kusumo,pring_sedapur,sekar_jagad,semen_rama,sidoasih,sidoluhur,sidomukti,sidomulyo,simbut,slobog,tiga_negeri,truntum,wadasan,wahyu_tumurun]
CQ4  sakral: [alas_alasan,bango_tulak,kawung_picis,parang_barong,parang_rusak,semen_gede_sawat_gurdo]
```

## Uji monotonisitas (tidak lengkap → ditambah fakta yang dihapus)

```
CQ                       hilang      bertambah
cq1                      0           0
cq2                      0           0
cq3                      4           0
    hilang:    [cemukiran,kawung_picis,parang_barong,parang_klitik]
cq4                      0           2
    bertambah: [alas_alasan,parang_barong]
```

Jawaban CQ3 **hilang** saat fakta ditambah: kesimpulan negation-as-failure tidak monoton. CQ4 hanya bertambah.
