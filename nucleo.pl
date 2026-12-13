% Predicados del núcleo de Mundo Chiquito

:- encoding(utf8).

% una_caracteristica_igual(+N1, +At1, +P1, +N2, +At2, +P2): exactamente una de las tres características coincide entre dos mostros.
una_caracteristica_igual(N, At1, P1, N, At2, P2) :-
    At1 \= At2,
    P1 \= P2.
una_caracteristica_igual(N1, At, P1, N2, At, P2) :-
    N1 \= N2,
    P1 \= P2.
una_caracteristica_igual(N1, At1, P, N2, At2, P) :-
    N1 \= N2,
    At1 \= At2.

% compatibles(?A, ?B): A y B son mostros distintos del catálogo que comparten exactamente una característica.
compatibles(A, B) :-
    mostro(A, NA, AtA, PA),
    mostro(B, NB, AtB, PB),
    A \= B,
    una_caracteristica_igual(NA, AtA, PA, NB, AtB, PB).

% terna(?M, ?P, ?B): M es un mostro de la mano, P y B son mostros del mazo, y P sirve de puente entre M y B.
terna(M, P, B) :-
    en_mano(M),
    mostro(M, _, _, _),
    en_mazo(P, KP),
    KP > 0,
    mostro(P, _, _, _),
    compatibles(M, P),
    en_mazo(B, KB),
    KB > 0,
    mostro(B, _, _, _),
    compatibles(P, B).

% puentes(+M, +B, -Ps): Ps es la lista ordenada sin repetidos de los mostros del mazo que sirven de puente entre M y B.
puentes(M, B, Ps) :-
    findall(P,
        ( en_mazo(P, K),
          K > 0,
          mostro(P, _, _, _),
          compatibles(M, P),
          compatibles(P, B)
        ),
        Lista),
    sort(Lista, Ps).

% imprimir_lineas(+Lineas): imprime cada elemento de Lineas en una línea aparte.
imprimir_lineas([]).
imprimir_lineas([L | Ls]) :-
    writeln(L),
    imprimir_lineas(Ls).

% mundo_chiquito/0: imprime todas las ternas válidas, una por línea, ordenadas y sin repetidos.
mundo_chiquito :-
    findall(Linea,
        ( terna(M, P, B),
          format(string(Linea), '~w ~w ~w', [M, P, B])
        ),
        Lineas0),
    sort(Lineas0, Lineas),
    imprimir_lineas(Lineas).
