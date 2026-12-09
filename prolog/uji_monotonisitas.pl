:- encoding(utf8).
/*  uji_monotonisitas.pl
    Muat versi tidak lengkap, catat jawaban CQ1-CQ4, CQ7, CQ8, lalu tambahkan fakta yang dihapus
    (batik_aturan_dihapus.pl) dan bandingkan. Jawaban yang HILANG setelah fakta
    ditambah = bukti non-monotonisitas negation-as-failure.
    Jalankan:  swipl -g uji_monotonisitas -t halt uji_monotonisitas.pl            */
:- ensure_loaded([batik_kb_tidak_lengkap, semua_cq]).

jawaban(cq1, L) :- cq1(parang_rusak, L).
jawaban(cq2, L) :- cq2(yogyakarta, L).
jawaban(cq3, L) :- cq3(L).
jawaban(cq4, L) :- cq4(L).
jawaban(cq7, L) :- cq7(L).
jawaban(cq8, L) :- cq8(L).

uji_monotonisitas :-
    findall(Q-L, jawaban(Q, L), Sebelum),
    load_files(batik_aturan_dihapus, []),
    findall(Q-L, jawaban(Q, L), Sesudah),
    format("~w~t~25|~w~t~12+~w~n", ['CQ', hilang, 'bertambah']),
    forall(member(Q-A, Sebelum),
           ( memberchk(Q-B, Sesudah),
             subtract(A, B, Hilang), subtract(B, A, Tambah),
             length(Hilang, NH), length(Tambah, NT),
             format("~w~t~25|~w~t~12+~w~n", [Q, NH, NT]),
             ( Hilang == [] -> true ; format("    hilang:    ~w~n", [Hilang]) ),
             ( Tambah == [] -> true ; format("    bertambah: ~w~n", [Tambah]) ) )).
