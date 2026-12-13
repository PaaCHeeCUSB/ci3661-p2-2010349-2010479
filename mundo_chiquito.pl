% =====================================================================
%  CI-3661 — Proyecto 2: Mundo Chiquito en Prolog (Sep–Dic 2026)
%  Integrantes:
%    - Víctor Hernández (20-10349)
%    - Ángel Pacheco C. (20-10479)
% =====================================================================
:- encoding(utf8).

% ------------------------------------------------- Base de conocimiento dinámica
:- dynamic mostro/4.
:- dynamic conjuro/1.
:- dynamic en_mazo/2.
:- dynamic en_mano/1.

% ------------------------------------------------- Operadores de consulta (Sec. 3.5a)
:- op(900, fy, no).
:- op(950, xfy, y).
:- op(960, xfy, o).

% ------------------------------------------------- Carga de módulos
:- ensure_loaded(nucleo).
:- ensure_loaded(busqueda).
