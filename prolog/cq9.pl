:- encoding(utf8).
/*  cq9.pl -- CQ9 Unique Name Assumption (PJ: Indra)
    Motif yang diklaim lebih dari satu daerah. Rule klaim_daerah_ganda/2 ada di batik_kb.pl.
    Data klaim ganda ada di batik_cq9_una.pl dan TIDAK dimuat otomatis:
        ?- [cq9].  ?- demo_cq9.  ?- [batik_cq9_una].  ?- demo_cq9.
*/
% Muat KB lengkap hanya jika belum ada KB yang dimuat (versi tidak lengkap boleh dimuat lebih dulu)
:- ( current_predicate(motif/1) -> true ; ensure_loaded(batik_kb) ).

% CQ9 -- motif dengan >1 daerah asal tercatat: Motif-[Daerah]
cq9(Daftar) :- setof(M-Ds, klaim_daerah_ganda(M, Ds), Daftar), !.
cq9([]).

% pembanding: motif yang akan dilaporkan reasoner OWL punya >1 daerah,
% setelah dua daerah disimpulkan owl:sameAs (simulasi, lihat asal_menurut_owl/2)
cq9_simulasi_owl(Daftar) :-
    setof(M, D1^D2^(motif(M), asal_menurut_owl(M, D1), asal_menurut_owl(M, D2), D1 \== D2), Daftar), !.
cq9_simulasi_owl([]).

demo_cq9 :-
    format("== CQ9 UNA: motif yang diklaim lebih dari satu daerah ==~n"),
    call_time(cq9(L), W), length(L, N),
    format("  Prolog (UNA): ~w motif: ~w~n", [N, L]),
    (   N =:= 0
    ->  format("  KB utama mencatat satu daerah per motif. Muat ?- [batik_cq9_una]. lalu ulangi.~n")
    ;   setof(D1=D2, (daerah_sama_langsung(D1, D2), D1 @< D2), Sama),
        cq9_simulasi_owl(LO), length(LO, NO),
        format("  simulasi OWL (berasalDari functional, tanpa UNA):~n"),
        format("    disimpulkan sameAs: ~w~n", [Sama]),
        format("    ~w motif punya >1 daerah: ~w~n", [NO, LO])
    ),
    format("  [~w inferensi]~n", [W.inferences]).
