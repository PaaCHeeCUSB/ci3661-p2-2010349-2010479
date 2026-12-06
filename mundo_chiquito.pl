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

% ------------------------------------------------- 3.1 Núcleo
% compatibles(?A, ?B)
% terna(?M, ?P, ?B)
% mundo_chiquito/0
% puentes(+M, +B, -Ps)

% ------------------------------------------------- 3.2 Búsqueda (BFS)
% cadena_minima(+X, +Y, -Cadena)

% ------------------------------------------------- 3.3 Validación
% errores_mazo(-Es)
% mazo_valido/0

% ------------------------------------------------- 3.4 Archivo de mazo
% cargar_mazo(+Archivo)
% guardar_mazo(+Archivo)

% ------------------------------------------------- 3.5 Consultas y DCG
% cartas(+Cond, -L)
% leer_consulta(+Texto, -Consulta)
