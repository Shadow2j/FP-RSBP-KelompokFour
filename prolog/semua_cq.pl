:- encoding(utf8).
/*  semua_cq.pl -- memuat cq1.pl ... cq9.pl dan menampilkan semua jawaban sekaligus.
        ?- [batik_kb, semua_cq].                 % KB lengkap
        ?- [batik_kb_tidak_lengkap, semua_cq].   % KB tidak lengkap
        ?- tampilkan_semua_cq.
    Jika belum ada KB yang dimuat, batik_kb.pl dimuat otomatis.
*/
:- ensure_loaded([cq1, cq2, cq3, cq4, cq5, cq6, cq7, cq8, cq9]).

tampilkan_semua_cq :-
    cq1(parang_rusak, C1),           format("CQ1  turunan parang_rusak: ~w~n", [C1]),
    cq1(sidoluhur, C1b),             format("CQ1  turunan sidoluhur:    ~w~n", [C1b]),
    cq2(yogyakarta, C2),             format("CQ2  geometris Yogyakarta (periode-motif-teknik):~n", []),
    forall(member(X, C2), format("       ~w~n", [X])),
    cq3(C3), length(C3, N3),         format("CQ3  boleh rakyat (~w): ~w~n", [N3, C3]),
    cq4(C4),                         format("CQ4  sakral: ~w~n", [C4]),
    cq5(rakyat, C5r),                format("CQ5  pernikahan, rakyat: ~w~n", [C5r]),
    cq5(raja, C5j),                  format("CQ5  pernikahan, raja:   ~w~n", [C5j]),
    cq5_beda(C5b),                   format("CQ5  hanya bagi raja:    ~w~n", [C5b]),
    cq6(kawung_picis, C6),           format("CQ6  mirip kawung_picis: ~w~n", [C6]),
    cq7(C7),                         format("CQ7  pelanggaran oleh rakyat: ~w~n", [C7]),
    cq8(C8), length(C8, N8),         format("CQ8  filosofi belum tercatat (~w): ~w~n", [N8, C8]),
    cq9(C9),                         format("CQ9  klaim daerah ganda: ~w~n", [C9]).
