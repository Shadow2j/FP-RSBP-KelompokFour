:- encoding(utf8).
/*  hierarki.pl -- hierarki class KB sebagai pohon teks (padanan tab Classes di Protégé).
    Dibaca langsung dari subkelas/2 dan instance_of/2, jadi selalu sama dengan KB yang dimuat.
        ?- [batik_kb, hierarki].
        ?- hierarki.            % semua class; angka = jumlah individual (termasuk lewat subclass)
        ?- hierarki(acara).     % satu class beserta subclass dan individualnya
*/
:- ( current_predicate(motif/1) -> true ; ensure_loaded(batik_kb) ).

kelas(K) :- subkelas(K, _) ; subkelas(_, K) ; instance_of(_, K).
akar(K)  :- setof(K0, kelas(K0), Ks), member(K, Ks), \+ subkelas(K, _).

hierarki    :- forall(akar(K), hierarki_(K, false)).
hierarki(K) :- hierarki_(K, true).

hierarki_(K, DenganIndividu) :-
    label(kelas(K), L), format("~w~n", [L]),
    cabang(K, DenganIndividu, [K], '').

% Anak sebuah class: subclass dulu, lalu (jika diminta) individual langsung; masing-masing urut abjad
anak(K, DenganIndividu, Anak) :-
    findall(kelas(S), subkelas(S, K), S0), sort(S0, Ss),
    (   DenganIndividu == true
    ->  findall(individu(I), instance_of(I, K), I0), sort(I0, Is)
    ;   Is = [] ),
    append(Ss, Is, Anak).

cabang(K, DenganIndividu, Jalur, Prefix) :-
    anak(K, DenganIndividu, Anak),
    cetak(Anak, DenganIndividu, Jalur, Prefix).

cetak([], _, _, _).
cetak([X|Xs], DenganIndividu, Jalur, Prefix) :-
    (   Xs == [] -> Cabang = '└── ', Lanjut = '    ' ; Cabang = '├── ', Lanjut = '│   ' ),
    label(X, L), format("~w~w~w~n", [Prefix, Cabang, L]),
    (   X = kelas(S), \+ memberchk(S, Jalur)       % daftar jalur: tetap berhenti walau ada siklus
    ->  atom_concat(Prefix, Lanjut, P2),
        cabang(S, DenganIndividu, [S|Jalur], P2)
    ;   true ),
    cetak(Xs, DenganIndividu, Jalur, Prefix).

label(kelas(K), L) :-
    aggregate_all(set(I), ( instance_of(I, K0), ( K0 = K ; subkelas_trans(K0, K) ) ), Is),
    length(Is, N),
    format(atom(L), "~w (~w)", [K, N]).
label(individu(I), L) :- format(atom(L), "• ~w", [I]).
