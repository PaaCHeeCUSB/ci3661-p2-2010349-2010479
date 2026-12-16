# Proyecto 2: Mundo Chiquito en Prolog

**Universidad Simón Bolívar**  
**CI-3661 — Laboratorio de Lenguajes de Programación I (Sep–Dic 2026)**  
**Profesor:** Leonardo López Almazán

## Integrantes
- **Víctor Hernández** — Carnet: `20-10349`
- **Ángel Pacheco C.** — Carnet: `20-10479`

## Estructura del proyecto
```text
.
├── mundo_chiquito.pl      # Punto de entrada, dynamic y op/3
├── nucleo.pl              # compatibles/2, terna/3, puentes/3, mundo_chiquito/0
├── busqueda.pl            # cadena_minima/3 (BFS)
├── archivo.pl             # cargar_mazo/1, guardar_mazo/1
├── validacion.pl          # errores_mazo/1, mazo_valido/0
├── consultas.pl           # cartas/2 y DCG leer_consulta/2
├── pruebas.pl             # Pruebas propias (plunit)
├── pruebas_proyecto2.pl   # Pruebas públicas
├── mazos/
│   ├── mitakihara.pl
│   ├── invalido_validacion.pl
│   └── mazo_propio.pl
├── DECISIONES.md
├── IA.md
└── README.md
```

## Requisitos
- SWI-Prolog 9 (probado en SWI-Prolog 9.2.9).

## Uso y pruebas

Cargar el proyecto en SWI-Prolog:
```bash
swipl mundo_chiquito.pl
```

Ejemplo rápido:
```prolog
?- cargar_mazo('mazos/mitakihara.pl').
?- mazo_valido.
?- mundo_chiquito.
?- cadena_minima(kyubey, walpurgis, C).
?- cartas(nivel > 5 y no atributo = oscuridad, L).
?- leer_consulta("cartas con nivel 1 o nivel 2 y atributo luz", Q).
```

Pruebas públicas:
```bash
swipl -g run_tests -t halt pruebas_proyecto2.pl
```

Pruebas propias:
```bash
swipl -g run_tests -t halt pruebas.pl
```
