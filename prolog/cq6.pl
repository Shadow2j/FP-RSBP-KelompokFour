:- encoding(utf8).
/*  cq6.pl -- CQ6 Symmetry (PJ: Farrel (OWL), Justin (Prolog))
    Motif yang mirip Kawung (dua arah)? Rule mirip/2 ada di batik_kb.pl (bagian 6b).
    Fakta mirip_dengan/2 dicatat satu arah, sama seperti di ontologi.
        swipl -g demo_cq6 -t halt cq6.pl
    Padanan SPARQL: CQ6 (reasoner, symmetric) dan CQ6-UNION di ontologi/queries_snap.sparql.
*/
:- ( current_predicate(motif/1) -> true ; ensure_loaded(batik_kb) ).
:- use_module(library(time)).

% CQ6 -- motif yang mirip Motif (dua arah)
cq6(Motif, Daftar) :- setof(X, mirip(Motif, X), Daftar), !.
cq6(_, []).

% hanya arah yang tercatat sebagai fakta (padanan SPARQL tanpa reasoner dan tanpa UNION)
cq6_satu_arah(Motif, Daftar) :- setof(X, mirip_dengan(X, Motif), Daftar), !.
cq6_satu_arah(_, []).

% motif yang mirip dengan motif mana pun dari kelas Kelas (misalnya kawung)
cq6_kelas(Kelas, Daftar) :-
    setof(X, M^(is_a(M, Kelas), motif(M), mirip(M, X), \+ is_a(X, Kelas)), Daftar), !.
cq6_kelas(_, []).

% Versi naif: rule simetri rekursif. Tidak pernah berhenti untuk pasangan yang tidak mirip.
mirip_naif(X, Y) :- mirip_dengan(X, Y).
mirip_naif(X, Y) :- mirip_naif(Y, X).

% naif_loop(+X, +Y): true jika mirip_naif(X, Y) tidak selesai dalam 1 detik
% (time limit, atau stack habis jika SWI tidak memakai last-call optimization)
naif_loop(X, Y) :-
    catch(( call_with_time_limit(1, mirip_naif(X, Y)), Berhenti = true ),
          E, ( tanda_loop(E), Berhenti = false )),
    Berhenti == false.
tanda_loop(time_limit_exceeded).
tanda_loop(error(resource_error(_), _)).

demo_cq6 :-
    format("== CQ6 Symmetry: motif yang mirip kawung_picis ==~n"),
    call_time(cq6(kawung_picis, L), W),
    cq6_satu_arah(kawung_picis, L1),
    format("  dua arah (rule mirip/2): ~w~n", [L]),
    format("  hanya fakta satu arah:    ~w~n", [L1]),
    format("  [~w inferensi]~n", [W.inferences]),
    (   naif_loop(kawung_picis, parang_rusak)
    ->  format("  rule naif mirip(X,Y) :- mirip(Y,X) untuk pasangan tidak mirip: LOOP (dihentikan 1 dtk)~n")
    ;   format("  rule naif berhenti (tidak diharapkan)~n")
    ).
