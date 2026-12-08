:- encoding(utf8).
/*  uji_kb.pl -- unit test untuk batik_kb.pl
    Jalankan:  swipl -g run_tests -t halt uji_kb.pl                                */
:- use_module(library(plunit)).
:- use_module(library(time)).
:- ensure_loaded([batik_kb, semua_cq]).

:- begin_tests(skala).
test(jumlah_motif)  :- aggregate_all(count, motif(_), N), N >= 30.
test(jumlah_daerah) :- aggregate_all(count, instance_of(_, daerah), N), N >= 8.
test(jumlah_acara)  :- aggregate_all(count, (instance_of(_, K), (K == acara ; subkelas_trans(K, acara))), N), N >= 6.
test(motif_punya_daerah, [forall(motif(M))]) :- once(berasal_dari(M, _)).
test(motif_punya_periode, [forall(motif(M))]) :- once(periode(M, _)).
:- end_tests(skala).

:- begin_tests(cq).
test(cq1_transitif) :- cq1(parang_rusak, L), memberchk(parang_curigo, L).  % lewat parang_klitik
test(cq1_kawung)    :- cq1(kawung_picis, [kawung_bribil, kawung_sen]).
test(cq2_urut)      :- cq2(yogyakarta, [900-kawung_picis-_|R]), last(R, P-_-_), P =:= 1800.
test(cq2_hanya_geometris, [forall(cq2(yogyakarta, L)), true]) :-
    forall(member(_-M-_, L), is_a(M, motif_geometris)).
test(cq3_cwa)       :- cq3(L), \+ memberchk(parang_rusak, L), memberchk(parang_kusumo, L).
test(cq4) :- cq4([alas_alasan, bango_tulak, kawung_picis, parang_barong, parang_rusak, semen_gede_sawat_gurdo]).
:- end_tests(cq).

% Rule rekursif harus berhenti walau data mengandung siklus
:- begin_tests(tanpa_loop, [setup(tambah_siklus), cleanup(hapus_siklus)]).
tambah_siklus :-
    assertz(user:turunan_dari(parang_rusak, parang_curigo)),   % siklus rusak->curigo->klitik->rusak
    assertz(user:subkelas(motif, parang)).                     % siklus di hierarki class
hapus_siklus :-
    retract(user:turunan_dari(parang_rusak, parang_curigo)),
    retract(user:subkelas(motif, parang)).
test(turunan_siklus) :- call_with_time_limit(2, cq1(parang_rusak, L)), memberchk(parang_rusak, L).
test(is_a_siklus)    :- call_with_time_limit(2, findall(K, is_a(parang_rusak, K), _)).
test(semua_cq_berhenti) :- call_with_time_limit(5, with_output_to(string(_), tampilkan_semua_cq)).
:- end_tests(tanpa_loop).
