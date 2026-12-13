% =====================================================================
%  CI-3661 — Proyecto 2: Mundo Chiquito en Prolog (Sep–Dic 2026)
%  Módulo: nucleo.pl — Reglas núcleo de Mundo Chiquito
%  Autor: Ángel Pacheco C. (20-10479)
% =====================================================================
:- encoding(utf8).

% ------------------------------------------------- 3.1 Núcleo

% coincide(+V1, +V2, -N): N es 1 si V1 y V2 son iguales, 0 si son distintos.
coincide(V, V, 1) :- !.  % Corte verde: las cláusulas son mutuamente excluyentes; solo elimina el choicepoint.
coincide(V1, V2, 0) :- V1 \= V2.

% compatibles(?A, ?B): los mostros A y B del catálogo son distintos y
% comparten exactamente una característica (nivel, atributo o poder).
compatibles(A, B) :-
    mostro(A, NA, AtA, PA),
    mostro(B, NB, AtB, PB),
    A \= B,
    coincide(NA, NB, C1),
    coincide(AtA, AtB, C2),
    coincide(PA, PB, C3),
    Total is C1 + C2 + C3,
    Total =:= 1.

% terna(?M, ?P, ?B): jugada válida de Mundo Chiquito donde M es un mostro
% de la mano, P es un mostro del mazo compatible con M, y B es un mostro
% del mazo compatible con P. Los conjuros nunca forman parte de una terna.
terna(M, P, B) :-
    en_mano(M),
    mostro(M, _, _, _),
    en_mazo(P, KP), KP > 0,
    mostro(P, _, _, _),
    compatibles(M, P),
    en_mazo(B, KB), KB > 0,
    mostro(B, _, _, _),
    compatibles(P, B).

% puentes(+M, +B, -Ps): Ps es la lista ordenada y sin repetidos de los
% mostros del mazo que sirven de puente entre M y B (vacía si no hay).
puentes(M, B, Ps) :-
    findall(P,
        ( en_mazo(P, K), K > 0,
          mostro(P, _, _, _),
          compatibles(M, P),
          compatibles(P, B)
        ),
        Ps0),
    sort(Ps0, Ps).

% mundo_chiquito/0: imprime todas las ternas válidas, una por línea,
% sin repetidos y en orden lexicográfico.
mundo_chiquito :-
    findall(Linea,
        ( terna(M, P, B),
          format(string(Linea), '~w ~w ~w', [M, P, B])
        ),
        Lineas0),
    sort(Lineas0, Lineas),
    maplist(writeln, Lineas).
