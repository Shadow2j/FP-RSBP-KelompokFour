:- encoding(utf8).
/*  cq1.pl -- CQ1 Transitivity (PJ: Raymond)
    Turunan langsung/tidak langsung dari motif induk. Rule turunan/2 ada di batik_kb.pl.
        swipl -g demo_cq1 -t halt cq1.pl
*/
% Muat KB lengkap hanya jika belum ada KB yang dimuat (versi tidak lengkap boleh dimuat lebih dulu)
:- ( current_predicate(motif/1) -> true ; ensure_loaded(batik_kb) ).

% CQ1 -- Transitivity: semua turunan (langsung & tidak langsung) dari Induk
cq1(Induk, Daftar) :-
    setof(T, turunan(T, Induk), Daftar), !.
cq1(_, []).
% keluarga besar Parang: semua individual kelas parang beserta turunannya
cq1_keluarga(Kelas, Daftar) :-
    setof(M, I^( is_a(I, Kelas), motif(I), (M = I ; turunan(M, I)) ), Daftar), !.
cq1_keluarga(_, []).

% pisahkan turunan langsung (fakta) dan tidak langsung (lewat rekursi)
cq1_rinci(Induk, Langsung, TidakLangsung) :-
    findall(T, turunan_dari(T, Induk), L0), sort(L0, Langsung),
    cq1(Induk, Semua),
    subtract(Semua, Langsung, TidakLangsung).

% jalur T -> ... -> Induk, untuk menjelaskan hasil tidak langsung
jalur_turunan(T, Induk, [T, Induk]) :- turunan_dari(T, Induk).
jalur_turunan(T, Induk, [T|J]) :-
    turunan_dari(T, Antara), Antara \== Induk,
    jalur_turunan(Antara, Induk, J).

demo_cq1 :- demo_cq1(parang_rusak).
demo_cq1(Induk) :-
    format("== CQ1 Transitivity: turunan ~w ==~n", [Induk]),
    call_time(cq1(Induk, Semua), W),
    cq1_rinci(Induk, L, TL),
    format("  semua          : ~w~n  langsung       : ~w~n  tidak langsung : ~w~n", [Semua, L, TL]),
    forall(member(T, TL), ( jalur_turunan(T, Induk, J),
                            atomic_list_concat(J, ' -> ', S), format("    jalur: ~w~n", [S]) )),
    cq1_keluarga(parang, K), length(K, NK),
    format("  keluarga besar Parang (~w): ~w~n  [~w inferensi]~n", [NK, K, W.inferences]).
