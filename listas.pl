% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 3: compresión de listas
%  Nombre: Ángel Pacheco C.
%  Carnet: 20-10479
% =====================================================================
:- encoding(utf8).

% comprimir(+Lista, ?Comprimida): Comprimida es la codificación por longitud de corridas de Lista.
comprimir([], []).
comprimir([A], [A-1]).
comprimir([A, A | Resto], [A-N1 | Cola]) :-
    comprimir([A | Resto], [A-N | Cola]),
    N1 is N + 1.
comprimir([A, B | Resto], [A-1 | Cola]) :-
    A \== B,
    comprimir([B | Resto], Cola).

% expandir(+Comprimida, ?Lista): Lista es la expansión de los pares Elemento-Cantidad de Comprimida (con cantidades positivas).
expandir([], []).
expandir([A-1 | Cola], [A | Resto]) :-
    expandir(Cola, Resto).
expandir([A-N | Cola], [A | Resto]) :-
    N > 1,
    N1 is N - 1,
    expandir([A-N1 | Cola], Resto).