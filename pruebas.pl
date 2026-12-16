:- encoding(utf8).
:- consult(mundo_chiquito).
:- use_module(library(plunit)).

% Pruebas de validación, archivo y consultas

:- begin_tests(victor_validacion).

test(todos_los_9_errores_invalido) :-
    cargar_mazo('mazos/invalido_validacion.pl'),
    \+ mazo_valido,
    errores_mazo(Es),
    Es == [
        desconocida(sayaka),
        duplicada(madoka),
        mano_no_mostro(contrato),
        repetida_en_mazo(mami),
        atributo_invalido(homura, tiempo),
        copias_invalidas(homura, 0),
        copias_invalidas(kyubey, 4),
        nivel_invalido(walpurgis, 13),
        poder_invalido(kyubey, 75)
    ].

test(mazo_ejemplo_valido) :-
    cargar_mazo('mazos/mitakihara.pl'),
    mazo_valido.

:- end_tests(victor_validacion).

:- begin_tests(victor_archivo).

test(ida_y_vuelta_con_acentos) :-
    cargar_mazo('mazos/mitakihara.pl'),
    findall(mostro(N,A,B,C), mostro(N,A,B,C), M1), sort(M1, SM1),
    findall(conjuro(N), conjuro(N), C1), sort(C1, SC1),
    findall(en_mazo(N,K), en_mazo(N,K), Z1), sort(Z1, SZ1),
    findall(en_mano(N), en_mano(N), H1), sort(H1, SH1),
    tmp_file(mazo_test, F),
    guardar_mazo(F),
    cargar_mazo(F),
    findall(mostro(N,A,B,C), mostro(N,A,B,C), M2), sort(M2, SM2),
    findall(conjuro(N), conjuro(N), C2), sort(C2, SC2),
    findall(en_mazo(N,K), en_mazo(N,K), Z2), sort(Z2, SZ2),
    findall(en_mano(N), en_mano(N), H2), sort(H2, SH2),
    SM1 == SM2, SC1 == SC2, SZ1 == SZ2, SH1 == SH2,
    conjuro('semilla_de_aflicción').

:- end_tests(victor_archivo).

:- begin_tests(victor_consultas, [setup(cargar_mazo('mazos/mitakihara.pl'))]).

test(cartas_compleja) :-
    cartas(poder >= 2400 y no atributo = oscuridad, L),
    L == [madoka, oktavia].

test(cartas_comparacion_sin_sentido_vacia) :-
    cartas(atributo > luz, L),
    L == [].

test(leer_precedencia_no_y_o) :-
    leer_consulta("  CARTAS   con no nivel 1 y atributo luz o poder menor que 100  ", Q),
    Q == cartas((no nivel = 1 y atributo = luz) o poder < 100).

test(leer_cuantas_sin_tilde) :-
    leer_consulta("cuantas cartas con nivel mayor que 7", Q),
    Q == cuantas(nivel > 7).

test(leer_puentes_y_cadena) :-
    leer_consulta("puentes de madoka a homura", Q1), Q1 == puentes(madoka, homura),
    leer_consulta("cadena de kyubey a walpurgis", Q2), Q2 == cadena(kyubey, walpurgis).

:- end_tests(victor_consultas).

% Pruebas de núcleo, búsqueda y mazo propio

cadena_consecutiva([_]).
cadena_consecutiva([A, B | Resto]) :-
    compatibles(A, B),
    cadena_consecutiva([B | Resto]).

:- begin_tests(angel_nucleo, [setup(cargar_mazo('mazos/mitakihara.pl'))]).

test(terna_con_copia_en_mazo, [nondet]) :-
    terna(kyubey, mami, kyubey).

test(terna_sin_copia_en_mazo_falla, fail) :-
    terna(madoka, mami, madoka).

test(terna_sin_conjuros, fail) :-
    ( terna(_, mundo_chiquito, _)
    ; terna(_, _, contrato)
    ).

test(puentes_vacio_y_ordenado) :-
    puentes(madoka, homura, Ps1),
    Ps1 == [mami],
    puentes(walpurgis, kyubey, Ps2),
    Ps2 == [].

test(mundo_chiquito_sin_repetidos) :-
    with_output_to(string(Salida), mundo_chiquito),
    split_string(Salida, "\n", "", Lineas0),
    exclude(==(""), Lineas0, Lineas),
    sort(Lineas, UnicasOrdenadas),
    Lineas == UnicasOrdenadas,
    length(Lineas, 8).

:- end_tests(angel_nucleo).

:- begin_tests(angel_busqueda, [setup(cargar_mazo('mazos/mitakihara.pl'))]).

test(cadena_trivial_e_inexistente) :-
    cadena_minima(homura, homura, C),
    C == [homura],
    \+ cadena_minima(no_existe, no_existe, _).

test(cadena_varios_saltos, [nondet]) :-
    cadena_minima(kyubey, walpurgis, C),
    C = [kyubey | _],
    last(C, walpurgis),
    cadena_consecutiva(C),
    length(C, 4).

test(cadena_sin_camino_termina, [
    setup(assertz(user:mostro(aislado, 11, divino, 9950))),
    cleanup(retract(user:mostro(aislado, 11, divino, 9950))),
    fail
]) :-
    cadena_minima(madoka, aislado, _).

:- end_tests(angel_busqueda).

:- begin_tests(angel_mazo_propio).

test(mazo_propio_valido_y_ternas, [nondet]) :-
    cargar_mazo('mazos/mazo_propio.pl'),
    mazo_valido,
    errores_mazo([]),
    findall(t(M, P, B), terna(M, P, B), Ts0),
    sort(Ts0, Ts),
    length(Ts, N),
    N >= 6,
    cadena_minima(estudiante_trasnochado, flavo_supremo, C),
    C = [estudiante_trasnochado | _],
    last(C, flavo_supremo),
    cadena_consecutiva(C).

:- end_tests(angel_mazo_propio).
