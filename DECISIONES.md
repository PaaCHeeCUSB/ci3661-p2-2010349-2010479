# Decisiones de diseño

## D1. Sin repetidos y manejo de copias en `mundo_chiquito`
**Autor:** Ángel Pacheco (`20-10479`)

**Contexto:** `mundo_chiquito/0` tiene que imprimir todas las ternas válidas una por línea, en orden lexicográfico y sin repetidos. Además, el enunciado aclara que la carta buscada `B` puede llamarse igual que la carta de la mano `M` solo si esa carta también está en el mazo, y nunca puede haber conjuros en una terna. Si simplemente se imprimen las soluciones de `terna/3` con backtracking, aparecen repetidos cuando una carta está duplicada en los hechos (por ejemplo dos hechos `en_mazo` o `mostro` con el mismo nombre) o si hay varias maneras de demostrar la misma terna, y además salen en el orden en que están los hechos en memoria y no en orden lexicográfico.

**Opciones:**
1. Usar `setof/3` sobre `terna(M, P, B)` para obtener las ternas ordenadas y sin duplicados, manejando el caso vacío cuando no hay ninguna jugada válida.
2. Recolectar las líneas formateadas de `terna(M, P, B)` con `findall/3`, aplicar `sort/2` para ordenar lexicográficamente y quitar repetidos de una sola vez, y luego imprimir con `imprimir_lineas/1`.

**Decisión:** Elegí la opción 2 en `nucleo.pl`. En `terna/3` pido explícitamente `en_mano(M)`, `en_mazo(P, KP)` con `KP > 0` y `en_mazo(B, KB)` con `KB > 0`, además de `mostro/4` para los tres para descartar conjuros. Así `M` y `B` solo pueden coincidir si `M` también tiene copias en el mazo (como pasa con `kyubey` en `mitakihara.pl`, pero no con `madoka`). En `mundo_chiquito/0` recolecto cada línea con `findall/3` y `format/3`, aplico `sort/2` y la imprimo.

**Consecuencias:** `mundo_chiquito/0` siempre termina con éxito incluso si no hay ninguna terna válida (con `setof/3` fallaría si no se protege el caso vacío) y garantiza el orden lexicográfico exacto sobre las líneas impresas. Como contra, se construye la lista completa en memoria antes de imprimir, aunque para mazos de 40 a 60 cartas eso es despreciable.

---

## D2. Cortes usados en el núcleo y en la búsqueda
**Autor:** Ángel Pacheco (`20-10479`)

**Contexto:** En Prolog es fácil meter cortes de más y romper la lectura declarativa sin darse cuenta. Además, el enunciado exige documentar si cada corte es verde o rojo y por qué hace falta.

**Opciones:**
1. Usar un predicado auxiliar con corte para contar coincidencias en `compatibles/2` (devolver 1 si dos atributos son iguales y cortar antes de devolver 0) y usar cortes en `busqueda.pl` para detener la BFS.
2. Evitar cortes por completo en `nucleo.pl` escribiendo los tres casos excluyentes directamente en `una_caracteristica_igual/6`, y dejar cortes únicamente en `busqueda.pl` donde realmente aportan algo.

**Decisión:** Elegí la opción 2. En `nucleo.pl` no quedó ningún corte porque `una_caracteristica_igual/6` separa los tres casos (solo nivel igual, solo atributo igual, solo poder igual) usando `\=`. En `busqueda.pl` quedaron dos cortes: uno verde en el caso base `cadena_minima(X, X, [X])` (la otra cláusula exige `X \= Y`, así que el corte no cambia las soluciones) y uno rojo en `bfs/4` cuando la cabeza de la frontera llega a `Destino`.

**Consecuencias:** El código de `nucleo.pl` queda puramente declarativo y funciona en cualquier modo sin sorpresas. El único corte rojo en mi parte es el de `bfs/4`, que sí es necesario porque sin él el backtracking seguiría sacando caminos más largos de la cola después de haber encontrado el camino mínimo. Se podría evitar guardando la longitud mínima y filtrando, pero complicaría bastante el código sin ganar nada práctico.

---

## D3. Representación de la frontera en la búsqueda en anchura
**Autor:** Ángel Pacheco (`20-10479`)

**Contexto:** `cadena_minima/3` tiene que devolver el camino más corto entre dos mostros del catálogo y terminar siempre, incluso aunque el grafo de compatibilidad tenga ciclos (lo cual pasa todo el tiempo porque `compatibles/2` es simétrica).

**Opciones:**
1. Representar la frontera como una lista de caminos en orden normal y verificar solo que un vecino no esté en el camino actual.
2. Representar la frontera como una cola FIFO de caminos guardados al revés (`[Actual | Resto]`) y mantener aparte una lista global `Visitados` con todos los mostros que ya entraron a la frontera.

**Decisión:** Elegí la opción 2 en `busqueda.pl`. Cada vez que se expande `Actual`, se buscan con `findall/3` y `sort/2` todos los vecinos compatibles que no estén en `Visitados`, se anteponen al camino actual con `armar_caminos/3`, se agregan al final de la cola con `append/3` y se suman inmediatamente a `Visitados`. Al llegar a `Destino`, solo se invierte el camino con `reverse/2`.

**Consecuencias:** Guardar el camino al revés permite leer el nodo actual y extenderlo en tiempo constante sin recorrer la lista. Llevar `Visitados` de forma global evita re-explorar nodos que ya fueron alcanzados a menor o igual distancia, lo que garantiza que la frontera se vacíe y la búsqueda siempre termine (aunque no haya camino) porque el catálogo es finito y cada mostro entra a la cola a lo sumo una vez. Lo único menos óptimo es el `append/3` sobre la cola, que en lugar de listas de diferencia es lineal en el tamaño de la frontera, pero para el tamaño de un catálogo de cartas es muy rápido y mucho más fácil de leer.
