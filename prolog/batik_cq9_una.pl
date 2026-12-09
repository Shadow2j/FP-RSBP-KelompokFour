:- encoding(utf8).
/*  batik_cq9_una.pl -- klaim daerah ganda untuk CQ9 (PJ: Indra)
    Padanan ontologi/batik_cq9_una.ttl.
    TIDAK dimuat otomatis, karena mengubah jawaban CQ lain (mis. cq2(surakarta, L)).
        ?- [batik_kb, cq9].
        ?- demo_cq9.                 % 0 motif: KB utama mencatat satu daerah per motif
        ?- [batik_cq9_una].
        ?- demo_cq9.                 % parang_rusak diklaim yogyakarta dan surakarta
*/

% [RISET] Parang Rusak berasal dari Mataram dan dipakai kedua keraton pecahannya
% (Yogyakarta dan Surakarta, setelah Perjanjian Giyanti 1755); kedua kota mengklaimnya.
berasal_dari(parang_rusak, surakarta).
