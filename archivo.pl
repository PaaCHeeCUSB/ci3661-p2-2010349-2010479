% Carga y guardado de mazos en archivos .pl

:- encoding(utf8).

% cargar_mazo(+Archivo): borra el catálogo, el mazo y la mano actuales
% y carga los hechos Prolog definidos en Archivo.
cargar_mazo(Archivo) :-
    retractall(mostro(_, _, _, _)),
    retractall(conjuro(_)),
    retractall(en_mazo(_, _)),
    retractall(en_mano(_)),
    setup_call_cleanup(
        open(Archivo, read, Stream, [encoding(utf8)]),
        leer_hechos(Stream),
        close(Stream)
    ).

% leer_hechos(+Stream): lee términos de Stream hasta end_of_file y los inserta.
leer_hechos(Stream) :-
    read(Stream, Term),
    procesar_termino(Term, Stream).

% procesar_termino(+Term, +Stream): detiene la lectura en end_of_file o inserta el hecho.
procesar_termino(end_of_file, _) :- !.  % Corte verde: end_of_file y Term \= end_of_file son mutuamente excluyentes, así que solo evita el choicepoint
procesar_termino(Term, Stream) :-
    Term \= end_of_file,
    assertz(Term),
    leer_hechos(Stream).

% guardar_mazo(+Archivo): escribe el catálogo, el mazo y la mano actuales
% en Archivo como hechos Prolog (uno por línea terminado en punto).
guardar_mazo(Archivo) :-
    setup_call_cleanup(
        open(Archivo, write, Stream, [encoding(utf8)]),
        escribir_todos_los_hechos(Stream),
        close(Stream)
    ).

% escribir_todos_los_hechos(+Stream): escribe cada hecho dinámico actual con writeq/2.
escribir_todos_los_hechos(Stream) :-
    forall(mostro(N, Niv, Atr, Pod),
           escribir_hecho(Stream, mostro(N, Niv, Atr, Pod))),
    forall(conjuro(N),
           escribir_hecho(Stream, conjuro(N))),
    forall(en_mazo(N, K),
           escribir_hecho(Stream, en_mazo(N, K))),
    forall(en_mano(N),
           escribir_hecho(Stream, en_mano(N))).

% escribir_hecho(+Stream, +Hecho): escribe Hecho preservando comillas y acentos.
escribir_hecho(Stream, Hecho) :-
    writeq(Stream, Hecho),
    write(Stream, '.\n').
