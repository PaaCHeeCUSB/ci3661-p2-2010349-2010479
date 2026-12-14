% Validación de catálogo, mazo y mano

:- encoding(utf8).

% atributo_valido(?Atributo): uno de los siete atributos permitidos.
atributo_valido(agua).
atributo_valido(fuego).
atributo_valido(viento).
atributo_valido(tierra).
atributo_valido(luz).
atributo_valido(oscuridad).
atributo_valido(divino).

% en_catalogo(?Nombre): Nombre está definido como mostro o como conjuro.
en_catalogo(N) :- mostro(N, _, _, _).
en_catalogo(N) :- conjuro(N).

% error_mazo(-Error): genera cada error presente en el estado actual.
error_mazo(copias_invalidas(N, K)) :-
    en_mazo(N, K),
    (\+ integer(K) ; K < 1 ; K > 3).

error_mazo(repetida_en_mazo(N)) :-
    en_mazo(N, _),
    findall(K, en_mazo(N, K), Ks),
    length(Ks, Cant),
    Cant > 1.

error_mazo(desconocida(N)) :-
    ( en_mazo(N, _) ; en_mano(N) ),
    \+ en_catalogo(N).

error_mazo(mano_no_mostro(N)) :-
    en_mano(N),
    conjuro(N).

error_mazo(duplicada(N)) :-
    en_catalogo(N),
    findall(1, en_catalogo(N), Defs),
    length(Defs, Cant),
    Cant > 1.

error_mazo(nivel_invalido(N, V)) :-
    mostro(N, V, _, _),
    (\+ integer(V) ; V < 1 ; V > 12).

error_mazo(poder_invalido(N, V)) :-
    mostro(N, _, _, V),
    (\+ integer(V) ; V < 0 ; V mod 50 =\= 0).

error_mazo(atributo_invalido(N, V)) :-
    mostro(N, _, V, _),
    \+ atributo_valido(V).

% errores_mazo(-Es): lista ordenada (con sort/2) de todos los errores actuales.
errores_mazo(Es) :-
    findall(E, error_mazo(E), Es0),
    sort(Es0, Es).

% mazo_valido/0: tiene éxito si el mazo actual no tiene ningún error.
mazo_valido :-
    errores_mazo([]).
