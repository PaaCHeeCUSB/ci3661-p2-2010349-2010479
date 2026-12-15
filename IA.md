# Declaración de uso de IA

En este proyecto (Mundo Chiquito en Prolog, CI-3661) usamos **Gemini Neon (Medium)** como apoyo puntual durante el desarrollo.

## Para qué se usó
- Consultar detalles de SWI-Prolog 9 (`setup_call_cleanup/3`, `writeq/2` con UTF-8, `plunit` y precedencia de operadores con `op/3`).
- Contrastar casos borde en la validación de mazos, la búsqueda en anchura y la gramática DCG de `leer_consulta/2`.
- Revisar advertencias del intérprete y redacción de la documentación.

## Ejemplos de sugerencias que descartamos

1. **Listas de diferencia en la frontera de `busqueda.pl`:** nuestra implementación de `bfs/4` usa una cola normal y agrega los caminos nuevos al final con `append/3`. Al revisar el módulo, el asistente sugirió reescribir la cola con listas de diferencia para evitar el costo lineal de `append/3`. Lo descartamos porque en catálogos de 40 a 60 cartas la diferencia de rendimiento no se nota y las listas de diferencia restan claridad al código y complican la lectura de `bfs/4`.
2. **Evaluación dinámica con `=..` y `call/1` en `consultas.pl`:** al revisar `cumple/4` para `cartas/2`, el asistente propuso compactar las cláusulas de comparación (`<`, `>`, `=<`, `>=`, `=`, `\=`) armando la meta dinámicamente con `=..` y `call/1`. Rechazamos esa opción y dejamos una cláusula explícita por operador comprobando `number(V), number(Val)` antes de comparar, porque resulta más expresivo para quien lee el código y además permite que comparaciones sin sentido como `atributo > luz` fallen limpiamente en lugar de lanzar un `type_error`.
