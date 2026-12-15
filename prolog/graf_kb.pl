:- encoding(utf8).
/*  graf_kb.pl -- ekspor knowledge di batik_kb.pl ke Graphviz DOT (gambar di README).
    Cara pakai (dari folder prolog/, Graphviz terpasang):
      swipl -g main -t halt graf_kb.pl
      dot -Tpng ../docs/graf_hierarki.dot  -o ../docs/graf_hierarki.png
      dot -Tpng ../docs/graf_hierarki_acara.dot -o ../docs/graf_hierarki_acara.png
      dot -Tpng ../docs/graf_turunan.dot   -o ../docs/graf_turunan.png
      dot -Tpng ../docs/graf_pemakaian.dot -o ../docs/graf_pemakaian.png
*/
:- consult(batik_kb).

main :-
    tulis('../docs/graf_hierarki.dot',  hierarki),
    tulis('../docs/graf_hierarki_acara.dot', hierarki_acara),
    tulis('../docs/graf_turunan.dot',   turunan_graf),
    tulis('../docs/graf_pemakaian.dot', pemakaian).

tulis(File, Goal) :-
    setup_call_cleanup(open(File, write, S, [encoding(utf8)]),
                       with_output_to(S, Goal),
                       close(S)).

header(Nama, Rankdir) :-
    format("digraph ~w {~n  rankdir=~w; fontname=\"Helvetica\"; nodesep=0.15; ranksep=0.5; dpi=150;~n", [Nama, Rankdir]),
    format("  node [fontname=\"Helvetica\", fontsize=11, style=\"rounded,filled\", shape=box];~n"),
    format("  edge [fontname=\"Helvetica\", fontsize=9, color=\"#555555\"];~n").

warna_lingkungan(M, C) :-
    (   instance_of(M, motif_pesisiran) -> C = '#cfe3f7' ; C = '#f3dfc1' ).

% Kelas bentuk motif (sumbu lingkungan keraton/pesisiran ditampilkan lewat warna)
kelas_bentuk(K) :- ( K = motif ; subkelas_trans(K, motif) ), K \== motif_keraton, K \== motif_pesisiran.

legenda_motif :-
    format("  subgraph cluster_legenda { label=\"Legenda\"; style=dashed; fontsize=10;~n"),
    format("    lg_c [label=\"class\", style=filled, fillcolor=\"#444444\", fontcolor=white];~n"),
    format("    lg_k [label=\"motif keraton\", fillcolor=\"#f3dfc1\"];~n"),
    format("    lg_p [label=\"motif pesisiran\", fillcolor=\"#cfe3f7\"]; }~n").

%% 1. Hierarki class motif + 37 motif (instance_of kelas bentuk), label (daerah, periode)
hierarki :-
    header(hierarki, 'RL'),
    legenda_motif,
    forall(kelas_bentuk(K),
           format("  ~w [style=filled, fillcolor=\"#444444\", fontcolor=white];~n", [K])),
    forall(( subkelas(A, B), kelas_bentuk(A), kelas_bentuk(B) ),
           format("  ~w -> ~w [label=\"subClassOf\"];~n", [A, B])),
    forall(motif(M),
           ( warna_lingkungan(M, C), berasal_dari(M, D), periode(M, P),
             once(( instance_of(M, K), kelas_bentuk(K) )),
             format("  ~w [label=\"~w\\n~w, ~w\", fillcolor=\"~w\"];~n  ~w -> ~w [style=dashed, arrowhead=empty];~n",
                    [M, M, D, P, C, M, K]) )),
    format("}~n").

%% 1b. Hierarki class acara + individual acara (instance_of)
kelas_acara(K) :- ( K = acara ; subkelas_trans(K, acara) ).

hierarki_acara :-
    header(hierarki_acara, 'RL'),
    format("  subgraph cluster_legenda { label=\"Legenda\"; style=dashed; fontsize=10;~n"),
    format("    lg_c [label=\"class\", style=filled, fillcolor=\"#444444\", fontcolor=white];~n"),
    format("    lg_a [label=\"individual acara\", fillcolor=\"#d8ecd3\"]; }~n"),
    forall(kelas_acara(K),
           format("  ~w [style=filled, fillcolor=\"#444444\", fontcolor=white];~n", [K])),
    forall(( subkelas(A, B), kelas_acara(A) ),
           format("  ~w -> ~w [label=\"subClassOf\"];~n", [A, B])),
    forall(( instance_of(I, K), kelas_acara(K) ),
           format("  ~w [fillcolor=\"#d8ecd3\"];~n  ~w -> ~w [style=dashed, arrowhead=empty];~n", [I, I, K])),
    format("}~n").

%% 2. Turunan motif; garis putus = [KURASI] (dibaca dari komentar di batik_kb.pl)
turunan_graf :-
    header(turunan, 'BT'),
    format("  label=\"turunan_dari: panah dari turunan ke induk. Garis putus = [KURASI], perlu verifikasi\"; labelloc=t; fontsize=11;~n"),
    setof(X, T^I^( turunan_dari(T, I), ( X = T ; X = I ) ), Ms),
    forall(member(M, Ms), ( warna_lingkungan(M, C), format("  ~w [fillcolor=\"~w\"];~n", [M, C]) )),
    fakta_kurasi(Kurasi),
    forall(turunan_dari(T, I),
           (   memberchk(T-I, Kurasi) -> format("  ~w -> ~w [style=dashed];~n", [T, I])
           ;   format("  ~w -> ~w;~n", [T, I]) )),
    format("}~n").

% Baris turunan_dari(...) di batik_kb.pl yang komentarnya memuat [KURASI]
fakta_kurasi(L) :-
    read_file_to_string('batik_kb.pl', S, []),
    split_string(S, "\n", "", Baris),
    findall(T-I,
            ( member(B, Baris),
              sub_string(B, 0, _, _, "turunan_dari("),
              sub_string(B, _, _, _, "[KURASI]"),
              once(sub_string(B, Pos, _, _, ").")),
              Len is Pos + 1, sub_string(B, 0, Len, _, F),
              term_string(turunan_dari(T, I), F) ),
            L).

%% 3. Aturan pemakaian: cocok_untuk (motif -> acara) dan dilarang_untuk (motif -> status)
grup_acara(A, upacara_sakral) :- is_a(A, upacara_sakral), !.
grup_acara(A, pernikahan)     :- is_a(A, pernikahan), !.
grup_acara(A, acara_harian)   :- is_a(A, acara_harian), !.
grup_acara(_, upacara_adat).

pemakaian :-
    header(pemakaian, 'LR'),
    format("  ranksep=1.6; nodesep=0.08; splines=true;~n"),
    format("  subgraph cluster_legenda { label=\"Legenda\"; style=dashed; fontsize=10;~n"),
    format("    lg_s [label=\"motif sakral (rule sakral/1)\", fillcolor=\"#f3dfc1\", color=\"#b8860b\", penwidth=3];~n"),
    format("    lg_p [label=\"motif pesisiran\", fillcolor=\"#cfe3f7\"];~n"),
    format("    lg_a [label=\"acara\", fillcolor=\"#d8ecd3\"];~n"),
    format("    lg_r [label=\"status sosial\", shape=octagon, style=filled, fillcolor=\"#f4c7c3\"];~n"),
    format("    lg_s -> lg_a [label=\"cocok_untuk\", color=\"#2e7d32\"];~n"),
    format("    lg_s -> lg_r [label=\"dilarang_untuk\", color=\"#c62828\", style=dashed]; }~n"),
    setof(M, X^( cocok_untuk(M, X) ; dilarang_untuk(M, X) ), Ms),
    forall(member(M, Ms),
           ( warna_lingkungan(M, C),
             (   sakral(M) -> Extra = ", color=\"#b8860b\", penwidth=3" ; Extra = "" ),
             format("  ~w [fillcolor=\"~w\"~w];~n", [M, C, Extra]) )),
    setof(A, M^cocok_untuk(M, A), As),
    forall(member(G, [upacara_sakral, upacara_adat, pernikahan, acara_harian]),
           ( format("  subgraph cluster_~w { label=\"~w\"; style=\"rounded\"; color=\"#888888\"; fontsize=10;~n", [G, G]),
             forall(( member(A, As), grup_acara(A, G0), G0 == G ),
                    format("    ~w [fillcolor=\"#d8ecd3\"];~n", [A])),
             format("  }~n") )),
    forall(( instance_of(S, status_sosial), once(dilarang_untuk(_, S)) ),
           format("  ~w [shape=octagon, style=filled, fillcolor=\"#f4c7c3\"];~n", [S])),
    forall(cocok_untuk(M, A), format("  ~w -> ~w [color=\"#2e7d32\"];~n", [M, A])),
    forall(dilarang_untuk(M, S), format("  ~w -> ~w [color=\"#c62828\", style=dashed];~n", [M, S])),
    format("}~n").
