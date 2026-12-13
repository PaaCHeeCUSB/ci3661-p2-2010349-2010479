% Camino mínimo entre mostros con búsqueda en anchura

:- encoding(utf8).

% cadena_minima(+X, +Y, -Cadena): Cadena es el camino más corto de X a Y pasando por mostros compatibles.
cadena_minima(X, X, [X]) :-
    mostro(X, _, _, _),
    !. % Corte verde: la otra cláusula pide X \= Y, así que solo evita buscar más opciones
cadena_minima(X, Y, Cadena) :-
    X \= Y,
    mostro(X, _, _, _),
    mostro(Y, _, _, _),
    bfs([[X]], Y, [X], Cadena).

% bfs(+Frontera, +Destino, +Visitados, -Cadena): busca por anchura el camino más corto hasta Destino llevando los caminos invertidos y los nodos visitados.
bfs([[Destino | Resto] | _], Destino, _, Cadena) :-
    !, % Corte rojo: el primer camino encontrado en BFS es el más corto, el corte evita devolver caminos más largos al hacer backtracking
    reverse([Destino | Resto], Cadena).
bfs([[Actual | Resto] | Cola], Destino, Visitados, Cadena) :-
    findall(Sig,
        ( compatibles(Actual, Sig),
          \+ member(Sig, Visitados)
        ),
        Sigs0),
    sort(Sigs0, Sigs),
    armar_caminos(Sigs, [Actual | Resto], Nuevos),
    append(Cola, Nuevos, ColaNueva),
    append(Sigs, Visitados, VisitadosNuevos),
    bfs(ColaNueva, Destino, VisitadosNuevos, Cadena).

% armar_caminos(+Vecinos, +CaminoActual, -NuevosCaminos): antepone cada vecino de Vecinos a CaminoActual.
armar_caminos([], _, []).
armar_caminos([V | Vs], Camino, [[V | Camino] | Resto]) :-
    armar_caminos(Vs, Camino, Resto).
