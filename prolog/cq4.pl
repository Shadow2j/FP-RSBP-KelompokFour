:- encoding(utf8).
/*  cq4.pl -- CQ4 Rule vs defined class (PJ: Justin)
    Motif sakral (MotifSakral ≡ Motif ⊓ ∃cocokUntuk.UpacaraSakral). Rule sakral/1 ada di batik_kb.pl.
        swipl -g demo_cq4 -t halt cq4.pl
    Versi tidak lengkap: ?- [batik_kb_tidak_lengkap, cq4].
*/
% Muat KB lengkap hanya jika belum ada KB yang dimuat (versi tidak lengkap boleh dimuat lebih dulu)
:- ( current_predicate(motif/1) -> true ; ensure_loaded(batik_kb) ).

% CQ4 -- Motif sakral: semua M yang memenuhi sakral/1
cq4(Daftar) :- setof(M, sakral(M), Daftar), !.
cq4([]).

% motif sakral beserta upacara sakral yang membuatnya sakral
cq4_rinci(Pasangan) :-
    setof(M-A, (motif(M), cocok_untuk(M, A), is_a(A, upacara_sakral)), Pasangan), !.
cq4_rinci([]).

demo_cq4 :-
    format("== CQ4 Rule vs defined class: motif sakral ==~n"),
    call_time(cq4(L), W), cq4_rinci(R),
    format("  ~w~n  alasan (motif-upacara): ~w~n  [~w inferensi]~n", [L, R, W.inferences]).
