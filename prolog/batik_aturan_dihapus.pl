:- encoding(utf8).
/* Fakta aturan pemakaian yang dihapus dari batik_kb_tidak_lengkap.pl.
   Uji monotonisitas: ?- [batik_kb_tidak_lengkap]. lalu ?- [batik_aturan_dihapus].
   (predikat sudah dinyatakan dynamic + multifile di file utama) */

dilarang_untuk(parang_barong,          rakyat).
dilarang_untuk(parang_klitik,          rakyat).
dilarang_untuk(kawung_picis,           rakyat).
dilarang_untuk(cemukiran,              rakyat).
cocok_untuk(parang_barong,          jumenengan).
cocok_untuk(alas_alasan,            jumenengan).
cocok_untuk(bango_tulak,            labuhan).
cocok_untuk(semen_rama,             tingkeban).
cocok_untuk(slobog,                 layatan).
cocok_untuk(truntum,                panggih_keraton).
cocok_untuk(sidoasih,               panggih_rakyat).
cocok_untuk(sekar_jagad,            panggih_rakyat).
cocok_untuk(mega_mendung_klasik,    kegiatan_harian).
cocok_untuk(pring_sedapur,          kegiatan_harian).
