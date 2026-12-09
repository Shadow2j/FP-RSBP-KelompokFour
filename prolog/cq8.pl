:- encoding(utf8).
/*  cq8.pl -- CQ8 Informasi tidak lengkap (PJ: Indra)
    Motif yang filosofinya belum tercatat. Rule filosofi_belum_tercatat/1 ada di batik_kb.pl.
        swipl -g demo_cq8 -t halt cq8.pl
*/
% Muat KB lengkap hanya jika belum ada KB yang dimuat (versi tidak lengkap boleh dimuat lebih dulu)
:- ( current_predicate(motif/1) -> true ; ensure_loaded(batik_kb) ).

% CQ8 -- motif tanpa fakta filosofi/2 (negation-as-failure)
cq8(Daftar) :- setof(M, filosofi_belum_tercatat(M), Daftar), !.
cq8([]).

demo_cq8 :-
    format("== CQ8 Informasi tidak lengkap: motif yang filosofinya belum tercatat ==~n"),
    call_time(cq8(L), W), length(L, N),
    aggregate_all(count, motif(_), NM),
    format("  ~w dari ~w motif: ~w~n  [~w inferensi]~n", [N, NM, L, W.inferences]).
