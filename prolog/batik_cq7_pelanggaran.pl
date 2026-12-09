:- encoding(utf8).
/*  batik_cq7_pelanggaran.pl -- data pemakaian untuk CQ7 (PJ: Indra)
    Padanan ontologi/batik_cq7_pelanggaran.ttl (individual dan nama identik).
    Dimuat otomatis oleh cq7.pl. Muat manual: ?- [batik_kb, batik_cq7_pelanggaran].

    Pemakaian = n-ary relation: siapa memakai motif apa di acara apa.
      pemakaian_1  pak_budi   (rakyat)     parang_rusak  panggih_rakyat   -> PELANGGARAN (rakyat)
      pemakaian_2  bu_sri     (rakyat)     truntum       panggih_rakyat   -> boleh
      pemakaian_3  sang_raja  (raja)       parang_barong jumenengan       -> boleh
      pemakaian_4  raden_arya (bangsawan)  parang_barong jumenengan       -> PELANGGARAN (bangsawan);
                                                                             aksioma OWL hanya untuk rakyat
      pemakaian_5  tamu_anonim (?)         kawung_picis  labuhan          -> status tidak tercatat
      pemakaian_6  bu_sri     (rakyat)     kawung_sen    kegiatan_harian  -> PELANGGARAN (rakyat)
      pemakaian_7  mas_joko   (rakyat)     parang_klitik panggih_rakyat   -> PELANGGARAN, tetapi hilang di
                                                                             KB tidak lengkap (larangan
                                                                             parang_klitik ikut dihapus)
    Nama orang adalah tokoh rekaan, bukan data nyata.
*/
:- discontiguous instance_of/2, berstatus/2, pemakai/2, motif_dipakai/2, pada_acara/2.

% --- Orang dan status sosialnya ---
instance_of(pak_budi,    orang).   berstatus(pak_budi,   rakyat).
instance_of(bu_sri,      orang).   berstatus(bu_sri,     rakyat).
instance_of(mas_joko,    orang).   berstatus(mas_joko,   rakyat).
instance_of(sang_raja,   orang).   berstatus(sang_raja,  raja).
instance_of(raden_arya,  orang).   berstatus(raden_arya, bangsawan).
instance_of(tamu_anonim, orang).   % status sosial tidak tercatat

% --- Pemakaian ---
instance_of(pemakaian_1, pemakaian).
pemakai(pemakaian_1, pak_budi).     motif_dipakai(pemakaian_1, parang_rusak).   pada_acara(pemakaian_1, panggih_rakyat).
instance_of(pemakaian_2, pemakaian).
pemakai(pemakaian_2, bu_sri).       motif_dipakai(pemakaian_2, truntum).        pada_acara(pemakaian_2, panggih_rakyat).
instance_of(pemakaian_3, pemakaian).
pemakai(pemakaian_3, sang_raja).    motif_dipakai(pemakaian_3, parang_barong).  pada_acara(pemakaian_3, jumenengan).
instance_of(pemakaian_4, pemakaian).
pemakai(pemakaian_4, raden_arya).   motif_dipakai(pemakaian_4, parang_barong).  pada_acara(pemakaian_4, jumenengan).
instance_of(pemakaian_5, pemakaian).
pemakai(pemakaian_5, tamu_anonim).  motif_dipakai(pemakaian_5, kawung_picis).   pada_acara(pemakaian_5, labuhan).
instance_of(pemakaian_6, pemakaian).
pemakai(pemakaian_6, bu_sri).       motif_dipakai(pemakaian_6, kawung_sen).     pada_acara(pemakaian_6, kegiatan_harian).
instance_of(pemakaian_7, pemakaian).
pemakai(pemakaian_7, mas_joko).     motif_dipakai(pemakaian_7, parang_klitik).  pada_acara(pemakaian_7, panggih_rakyat).
