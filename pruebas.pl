% =====================================================================
%  CI-3661 — Proyecto 2: Pruebas propias (plunit)
%  Ejecución: swipl -g run_tests -t halt pruebas.pl
% =====================================================================
:- encoding(utf8).
:- consult(mundo_chiquito).
:- use_module(library(plunit)).

% TODO: Agregar al menos 10 pruebas cubriendo:
%  - ternas con copias
%  - errores de validación
%  - ida y vuelta de guardar_mazo y cargar_mazo
%  - precedencia de las consultas (no, y, o)
%  - mazo propio (>= 6 ternas)
