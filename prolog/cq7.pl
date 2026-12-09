:- encoding(utf8).
/*  cq7.pl -- CQ7 Deteksi pelanggaran (PJ: Indra)
    Adakah pemakaian motif larangan oleh rakyat? Rule pelanggaran/4 ada di batik_kb.pl,
    data pemakaian di batik_cq7_pelanggaran.pl (dimuat otomatis).
        swipl -g demo_cq7 -t halt cq7.pl
    Versi tidak lengkap: ?- [batik_kb_tidak_lengkap, cq7].
*/
% Muat KB lengkap hanya jika belum ada KB yang dimuat (versi tidak lengkap boleh dimuat lebih dulu)
:- ( current_predicate(motif/1) -> true ; ensure_loaded(batik_kb) ).
:- ensure_loaded(batik_cq7_pelanggaran).

% CQ7 -- pelanggaran oleh rakyat: daftar Pemakaian-Orang-Motif
cq7(Daftar) :- setof(P-O-M, pelanggaran(P, O, M, rakyat), Daftar), !.
cq7([]).

% semua pelanggaran, status apa pun: Pemakaian-Orang-Status-Motif
cq7_semua(Daftar) :- setof(P-O-S-M, pelanggaran(P, O, M, S), Daftar), !.
cq7_semua([]).

% pemakaian motif larangan yang status pemakainya tidak tercatat (CWA: tidak dianggap pelanggaran)
cq7_status_tidak_diketahui(Daftar) :- setof(P-O-M, status_belum_diketahui(P, O, M), Daftar), !.
cq7_status_tidak_diketahui([]).

demo_cq7 :-
    format("== CQ7 Deteksi pelanggaran: pemakaian motif larangan oleh rakyat ==~n"),
    call_time(cq7(L), W), length(L, N),
    format("  ~w pelanggaran oleh rakyat:~n", [N]),
    forall(member(P-O-M, L), format("    ~w: ~w memakai ~w~n", [P, O, M])),
    cq7_semua(LS),
    format("  semua status (pemakaian-orang-status-motif):~n"),
    forall(member(X, LS), format("    ~w~n", [X])),
    cq7_status_tidak_diketahui(LU),
    format("  status tidak tercatat (bukan pelanggaran di bawah CWA): ~w~n", [LU]),
    format("  [~w inferensi]~n", [W.inferences]).
