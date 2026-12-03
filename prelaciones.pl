% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 1: prelaciones
%  Nombre: Ángel Pacheco C.
%  Carnet: 20-10479
% =====================================================================
:- encoding(utf8).
:- dynamic prela/2.     % para que las pruebas puedan agregar un ciclo

% ------------------------------------------------- hechos (no los cambies)
% prela(A, B): la materia A prela a la materia B, es decir, hay que
% aprobar A antes de poder inscribir B.
prela(ma1111, ma1112).
prela(ma1111, ci2525).
prela(ci2525, ci2526).
prela(ci2525, ci2611).
prela(ci2526, ci2527).
prela(ci2611, ci2612).
prela(ci2612, ci2613).
prela(ci2612, ci3641).
prela(ci2613, ci3661).
prela(ci3641, ci3661).
prela(ci3641, ci3725).
prela(ci2527, ci3725).
prela(ci2613, ci3825).
prela(ci3725, ci4721).

% ------------------------------------------------- tus predicados

% prelacion_total(?A, ?B): A prela a B directa o indirectamente.
prelacion_total(A, B) :- prela(A, B).
prelacion_total(A, B) :-
    prela(A, C),
    prelacion_total(C, B).

% cadena(?A, ?B, ?Camino): Camino es una lista de materias de A a B donde cada una prela directamente a la siguiente.
cadena(A, B, [A, B]) :- prela(A, B).
cadena(A, B, [A | Resto]) :-
    prela(A, C),
    cadena(C, B, Resto).

% no_miembro(+X, +Lista): X no pertenece a Lista.
no_miembro(_, []).
no_miembro(X, [A | Resto]) :-
    X \== A,
    no_miembro(X, Resto).

% cadena_segura(+A, ?B, ?Camino): Camino es una cadena que une A y B sin materias repetidas.
cadena_segura(A, B, Camino) :- cadena_segura_aux(A, B, [A], Camino).

% cadena_segura_aux(+A, ?B, +Visitados, ?Camino): Camino es una cadena de prelaciones de A a B sin repetir materias de Visitados.
cadena_segura_aux(A, B, Visitados, [A, B]) :- 
    prela(A, B),
    no_miembro(B, Visitados).
cadena_segura_aux(A, B, Visitados, [A | Resto]) :-
    prela(A, C),
    no_miembro(C, Visitados),
    cadena_segura_aux(C, B, [C | Visitados], Resto).