% Punto de entrada de Mundo Chiquito en Prolog

:- encoding(utf8).

% Hechos dinámicos del catálogo, mazo y mano
:- dynamic mostro/4.
:- dynamic conjuro/1.
:- dynamic en_mazo/2.
:- dynamic en_mano/1.

% Operadores para consultas de cartas
:- op(900, fy, no).
:- op(950, xfy, y).
:- op(960, xfy, o).

% Módulos del proyecto
:- ensure_loaded(nucleo).
:- ensure_loaded(busqueda).
:- ensure_loaded(archivo).
:- ensure_loaded(validacion).
:- ensure_loaded(consultas).
