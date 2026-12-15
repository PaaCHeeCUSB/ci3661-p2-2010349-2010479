% Operadores, evaluación de condiciones y DCG de consultas

:- encoding(utf8).

% Operadores
:- op(900, fy, no).
:- op(950, xfy, y).
:- op(960, xfy, o).

% valor_caracteristica(+Car, +Niv, +Atr, +Pod, -Val): extrae la característica pedida.
valor_caracteristica(nivel,    Niv, _,   _,   Niv).
valor_caracteristica(atributo, _,   Atr, _,   Atr).
valor_caracteristica(poder,    _,   _,   Pod, Pod).

% cumple(+Cond, +Niv, +Atr, +Pod): verdadero si un mostro con (Niv, Atr, Pod) cumple Cond.
cumple(C1 y C2, Niv, Atr, Pod) :-
    cumple(C1, Niv, Atr, Pod),
    cumple(C2, Niv, Atr, Pod).
cumple(C1 o C2, Niv, Atr, Pod) :-
    ( cumple(C1, Niv, Atr, Pod)
    ; cumple(C2, Niv, Atr, Pod)
    ).
cumple(no C, Niv, Atr, Pod) :-
    \+ cumple(C, Niv, Atr, Pod).
cumple(Car = Val, Niv, Atr, Pod) :-
    valor_caracteristica(Car, Niv, Atr, Pod, V),
    V = Val.
cumple(Car \= Val, Niv, Atr, Pod) :-
    valor_caracteristica(Car, Niv, Atr, Pod, V),
    V \= Val.
cumple(Car < Val, Niv, Atr, Pod) :-
    valor_caracteristica(Car, Niv, Atr, Pod, V),
    number(V), number(Val),
    V < Val.
cumple(Car > Val, Niv, Atr, Pod) :-
    valor_caracteristica(Car, Niv, Atr, Pod, V),
    number(V), number(Val),
    V > Val.
cumple(Car =< Val, Niv, Atr, Pod) :-
    valor_caracteristica(Car, Niv, Atr, Pod, V),
    number(V), number(Val),
    V =< Val.
cumple(Car >= Val, Niv, Atr, Pod) :-
    valor_caracteristica(Car, Niv, Atr, Pod, V),
    number(V), number(Val),
    V >= Val.

% cartas(+Cond, -L): L es la lista ordenada y sin repetidos de los mostros
% del catálogo que satisfacen la condición Cond.
cartas(Cond, L) :-
    findall(Nombre,
        ( mostro(Nombre, Niv, Atr, Pod),
          cumple(Cond, Niv, Atr, Pod)
        ),
        L0),
    sort(L0, L).

% DCG de consultas en español

% string_a_token(+Str, -Tok): convierte Str en entero si es numérico, o en átomo.
string_a_token(Str, Num) :-
    number_string(Num, Str),
    integer(Num),
    !.  % Corte rojo: si el token es un entero, impide interpretarlo también como átomo.
string_a_token(Str, Atom) :-
    atom_string(Atom, Str).

% tokenizar(+Texto, -Tokens): normaliza a minúsculas, separa por espacios y convierte tokens.
tokenizar(Texto, Tokens) :-
    string_lower(Texto, Minus),
    split_string(Minus, " \t\n\r", " \t\n\r", Partes0),
    exclude(==(""), Partes0, Partes),
    maplist(string_a_token, Partes, Tokens).

% palabra_reservada(+Tok): palabras clave de la gramática que no pueden ser valores.
palabra_reservada(y).
palabra_reservada(o).
palabra_reservada(no).
palabra_reservada(mayor).
palabra_reservada(menor).
palabra_reservada(que).

% DCG principal
dcg_consulta(ternas(Carta)) -->
    [ternas, con, Carta],
    { atom(Carta) }.
dcg_consulta(puentes(A, B)) -->
    [puentes, de, A, a, B],
    { atom(A), atom(B) }.
dcg_consulta(cadena(A, B)) -->
    [cadena, de, A, a, B],
    { atom(A), atom(B) }.
dcg_consulta(cartas(Cond)) -->
    [cartas, con],
    expr_o(Cond).
dcg_consulta(cuantas(Cond)) -->
    tok_cuantas, [cartas, con],
    expr_o(Cond).

tok_cuantas --> [cuantas].
tok_cuantas --> ['cuántas'].

% Precedencia: no (900) > y (950) > o (960), sin recursión por la izquierda.
expr_o(A o B) --> expr_y(A), [o], expr_o(B).
expr_o(A)     --> expr_y(A).

expr_y(A y B) --> expr_no(A), [y], expr_y(B).
expr_y(A)     --> expr_no(A).

expr_no(no A) --> [no], expr_no(A).
expr_no(A)    --> cond_simple(A).

cond_simple(Car > Val) -->
    tok_car(Car), [mayor, que], tok_val(Val).
cond_simple(Car < Val) -->
    tok_car(Car), [menor, que], tok_val(Val).
cond_simple(Car = Val) -->
    tok_car(Car), tok_val(Val).

tok_car(nivel)    --> [nivel].
tok_car(atributo) --> [atributo].
tok_car(poder)    --> [poder].

tok_val(V) -->
    [V],
    { \+ palabra_reservada(V) }.

% leer_consulta(+Texto, -Consulta): reconoce una consulta en español mediante
% la DCG propia y la traduce al término correspondiente.
leer_consulta(Texto, Consulta) :-
    string(Texto),
    tokenizar(Texto, Tokens),
    phrase(dcg_consulta(Consulta), Tokens),
    !.  % Corte verde: la gramática es determinista para entradas válidas, así que elimina choicepoints residuales
