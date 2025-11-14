% Tarea 2 - Problema 2: Base de Datos Académica
% CI-3661 Laboratorio de Lenguajes de Programación I
%
% Este archivo modela relaciones académicas entre profesores,
% estudiantes y materias, incluyendo uso de negación.

% =========================================================
% BASE DE CONOCIMIENTO - Hechos
% =========================================================

% dicta(Profesor, Materia)
% Indica qué profesor dicta qué materia
dicta(leonardo, ci3661).
dicta(maria, ci3725).
dicta(pedro, ci2691).

% cursa(Estudiante, Materia)
% Indica qué estudiante cursa qué materia
cursa(ana, ci3661).
cursa(ana, ci3725).
cursa(juan, ci3661).
cursa(elena, ci2691).
cursa(elena, ci3725).

% nota(Estudiante, Materia, Nota)
% Registra la nota de un estudiante en una materia
nota(ana, ci3661, 88).
nota(ana, ci3725, 70).
nota(juan, ci3661, 40).
nota(elena, ci2691, 51).
% Nota: elena no tiene nota en ci3725 (la está cursando actualmente)

% =========================================================
% PREDICADOS IMPLEMENTADOS
% =========================================================

% profesor_de(Prof, Est)
% Es verdadero si Prof le da (o dio) clases a Est en al menos una materia
% 
% Busca si existe una materia M tal que:
% - El profesor Prof dicta M
% - El estudiante Est cursa M
profesor_de(Prof, Est) :-
    dicta(Prof, M),
    cursa(Est, M).

% aprobado(Est, Mat)
% Es verdadero si Est cursó la materia Mat y obtuvo nota >= 50
%
% Verifica que exista una nota para el estudiante en esa materia
% y que sea mayor o igual a 50
aprobado(Est, Mat) :-
    nota(Est, Mat, Nota),
    Nota >= 50.

% aplazado(Est)
% Es verdadero si Est ha aplazado al menos una materia
% (obtuvo menos de 50 en alguna materia para la cual tiene nota)
%
% Busca si existe alguna materia donde el estudiante tenga nota < 50
aplazado(Est) :-
    nota(Est, _, Nota),
    Nota < 50.

% cursando_sin_nota(Est, Mat)
% Es verdadero si Est cursa la materia Mat pero no tiene nota registrada
%
% Debe cumplirse que:
% 1. El estudiante cursa la materia
% 2. NO existe registro de nota para esa combinación estudiante-materia
cursando_sin_nota(Est, Mat) :-
    cursa(Est, Mat),
    \+ nota(Est, Mat, _).
