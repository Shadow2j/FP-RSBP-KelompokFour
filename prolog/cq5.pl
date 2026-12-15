:- encoding(utf8).
/*  cq5.pl -- CQ5 Exception (PJ: Farrel (OWL), Justin (Prolog))
    Motif apa yang boleh dipakai di pernikahan oleh rakyat, dan apa bedanya bagi keluarga raja?
    Rule boleh_di_pernikahan/2 dan pengecualian_pernikahan/2 ada di batik_kb.pl (bagian 6b).
        swipl -g demo_cq5 -t halt cq5.pl
    Versi tidak lengkap: ?- [batik_kb_tidak_lengkap, cq5].
    Padanan SPARQL: CQ5a dan CQ5b di ontologi/queries_snap.sparql.
*/
% Muat KB lengkap hanya jika belum ada KB yang dimuat (versi tidak lengkap boleh dimuat lebih dulu)
:- ( current_predicate(motif/1) -> true ; ensure_loaded(batik_kb) ).

% CQ5 -- motif yang boleh dipakai Status di pernikahan
cq5(Status, Daftar) :- setof(M, boleh_di_pernikahan(M, Status), Daftar), !.
cq5(_, []).

% CQ5 bagian kedua -- motif yang boleh bagi raja tetapi tidak bagi rakyat
cq5_beda(Daftar) :-
    cq5(raja, Raja), cq5(rakyat, Rakyat),
    subtract(Raja, Rakyat, Daftar).

% motif pernikahan yang terkena pengecualian bagi Status, beserta alasannya
cq5_alasan(Status, Pasangan) :-
    setof(M-Alasan,
          A^( motif(M), cocok_untuk(M, A), is_a(A, pernikahan),
              alasan_pengecualian(M, Status, Alasan) ),
          Pasangan), !.
cq5_alasan(_, []).

alasan_pengecualian(M, Status, dilarang_untuk(Status)) :- dilarang_untuk(M, Status).
alasan_pengecualian(M, Status, dilarang_pada(A)) :-
    pernikahan_untuk_status(Status, Jenis), dilarang_pada(M, A), is_a(A, Jenis).

demo_cq5 :-
    format("== CQ5 Exception: motif untuk pernikahan ==~n"),
    call_time(cq5(rakyat, LR), W),
    cq5(raja, LJ), cq5_beda(B), cq5_alasan(rakyat, AR),
    format("  rakyat: ~w~n  raja:   ~w~n", [LR, LJ]),
    format("  boleh bagi raja, tidak bagi rakyat: ~w~n", [B]),
    format("  pengecualian bagi rakyat (motif-alasan): ~w~n", [AR]),
    format("  [~w inferensi]~n", [W.inferences]),
    format("  Catatan: jika fakta dilarang_pada dihapus, motif itu MUNCUL lagi bagi rakyat~n"),
    format("  (non-monoton). OWL tidak punya default; kelas Pernikahan perlu dipecah.~n").
