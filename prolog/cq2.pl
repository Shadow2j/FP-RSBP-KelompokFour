:- encoding(utf8).
/*  cq2.pl -- CQ2 Fakta + inheritance (PJ: Raymond)
    Motif geometris asal Daerah beserta teknik, urut periode. Rule is_a/2 ada di batik_kb.pl.
        swipl -g demo_cq2 -t halt cq2.pl
*/
% Muat KB lengkap hanya jika belum ada KB yang dimuat (versi tidak lengkap boleh dimuat lebih dulu)
:- ( current_predicate(motif/1) -> true ; ensure_loaded(batik_kb) ).

% CQ2 -- Motif geometris asal Daerah, dengan teknik, urut periode
%        Hasil: daftar Periode-Motif-[Teknik...]
cq2(Daerah, Hasil) :-
    findall(P-M-Ts,
            ( motif(M), is_a(M, motif_geometris), berasal_dari(M, Daerah),
              periode(M, P),
              findall(T, menggunakan_teknik(M, T), Ts) ),
            L0),
    sort(0, @=<, L0, L1),          % urut periode, lalu nama (ORDER BY ?periode ?motif)
    list_to_set(L1, Hasil).

demo_cq2 :- demo_cq2(yogyakarta).
demo_cq2(Daerah) :-
    format("== CQ2 Fakta + inheritance: geometris asal ~w, urut periode ==~n", [Daerah]),
    call_time(cq2(Daerah, L), W),
    forall(member(P-M-Ts, L), format("  ~w~t~8|~w~t~32|~w~n", [P, M, Ts])),
    length(L, N),
    format("  (~w motif) [~w inferensi]~n", [N, W.inferences]).
