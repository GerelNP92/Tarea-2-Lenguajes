% Tarea 2 - Problema 1: El Árbol de Prelaciones
% CI-3661 Laboratorio de Lenguajes de Programación I
% 
% Este archivo modela las prelaciones del pensum y permite
% consultar dependencias entre materias.

% =========================================================
% BASE DE CONOCIMIENTO - Hechos
% =========================================================
% prela(Materia, Prelacion) significa:
% "Prelacion es prelación directa de Materia"

prela(ci2691, ci3661).
prela(ci2525, ci2691).
prela(ci2691, ci3641).
prela(ci3641, ci3725).
prela(ci3725, ci3825).
prela(ma1111, ci2525).

% =========================================================
% PREDICADOS IMPLEMENTADOS
% =========================================================

% prelacion_directa(A, B)
% Es verdadero si A es una prelación directa de B
% Simplemente consulta el hecho prela/2
prelacion_directa(A, B) :-
    prela(A, B).

% prelacion_total(A, B)
% Es verdadero si A es prelación de B (directa o indirecta)
% 
% Caso base: si A es prelación directa de B
prelacion_total(A, B) :-
    prela(A, B).

% Caso recursivo: si A es prelación de alguna materia C
% y C es prelación (directa o indirecta) de B
prelacion_total(A, B) :-
    prela(A, C),
    prelacion_total(C, B).
