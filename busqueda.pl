% =====================================================================
%  CI-3661 — Proyecto 2: Mundo Chiquito en Prolog (Sep–Dic 2026)
%  Módulo: busqueda.pl — Búsqueda en anchura (BFS) para cadena_minima/3
%  Autor: Ángel Pacheco C. (20-10479)
% =====================================================================
:- encoding(utf8).

% ------------------------------------------------- 3.2 Búsqueda (BFS)

% cadena_minima(+X, +Y, -Cadena): Cadena es la lista de mostros del catálogo
% de menor longitud que empieza en X, termina en Y y donde cada par
% consecutivo es compatible. Usa búsqueda en anchura y termina siempre.
cadena_minima(X, X, [X]) :-
    mostro(X, _, _, _),
    !.  % Corte verde: la segunda cláusula exige X \= Y; solo evita el choicepoint.
cadena_minima(X, Y, Cadena) :-
    X \= Y,
    mostro(X, _, _, _),
    mostro(Y, _, _, _),
    bfs([[X]], Y, [X], Cadena).

% bfs(+Frontera, +Destino, +Visitados, -Cadena): recorre el grafo de
% compatibilidad por niveles usando una cola FIFO de caminos invertidos.
bfs([[Destino | Resto] | _], Destino, _, Cadena) :-
    !,  % Corte rojo: detiene la BFS al hallar el primer camino (longitud mínima) y evita devolver caminos más largos por backtracking.
    reverse([Destino | Resto], Cadena).
bfs([[Actual | Resto] | Cola], Destino, Visitados, Cadena) :-
    findall(Vecino,
        ( compatibles(Actual, Vecino),
          \+ member(Vecino, Visitados)
        ),
        Vecinos0),
    sort(Vecinos0, Vecinos),
    extender_caminos(Vecinos, [Actual | Resto], NuevosCaminos),
    append(Cola, NuevosCaminos, NuevaCola),
    append(Vecinos, Visitados, NuevosVisitados),
    bfs(NuevaCola, Destino, NuevosVisitados, Cadena).

% extender_caminos(+Vecinos, +CaminoActual, -NuevosCaminos): antepone cada
% vecino nuevo al camino invertido actual.
extender_caminos([], _, []).
extender_caminos([V | Vs], Camino, [[V | Camino] | Resto]) :-
    extender_caminos(Vs, Camino, Resto).
