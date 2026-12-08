:- encoding(utf8).
/*  cq3.pl -- CQ3 CWA vs OWA (PJ: Justin)
    Motif yang boleh dipakai rakyat. Rule boleh_rakyat/1 ada di batik_kb.pl.
        swipl -g demo_cq3 -t halt cq3.pl
    Versi tidak lengkap: ?- [batik_kb_tidak_lengkap, cq3].
*/
% Muat KB lengkap hanya jika belum ada KB yang dimuat (versi tidak lengkap boleh dimuat lebih dulu)
:- ( current_predicate(motif/1) -> true ; ensure_loaded(batik_kb) ).

% CQ3 -- CWA: motif yang boleh dipakai rakyat = tidak tercatat dilarang
cq3(Daftar) :- setof(M, boleh_rakyat(M), Daftar), !.
cq3([]).

demo_cq3 :-
    format("== CQ3 CWA: motif yang boleh dipakai rakyat ==~n"),
    call_time(cq3(L), W), length(L, N),
    aggregate_all(count, motif(_), NM),
    format("  ~w dari ~w motif: ~w~n", [N, NM, L]),
    findall(M, dilarang_untuk(M, rakyat), Lr), length(Lr, NL),
    format("  tercatat larangan (~w): ~w~n  [~w inferensi]~n", [NL, Lr, W.inferences]).
