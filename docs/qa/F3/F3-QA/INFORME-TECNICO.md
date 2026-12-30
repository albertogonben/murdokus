# Informe técnico independiente · F3-QA

**Resultado del alcance F3 ejecutado:** 7.462 comprobaciones espaciales y 15 de guardado y reanudación, todas conformes. Se reprodujo por separado una sobrescritura de formato futuro que la hoja de ruta sitúa en F8-T02. La cobertura de este informe se limita al alcance técnico indicado y no acredita la puerta global F3-QA.

## Identidad y entorno

- Rama `f3`, base histórica `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4`. Candidata congelada = árbol local reconciliado, incluidos archivos no rastreados, documentado por el manifiesto de 199 archivos `CANDIDATE.sha256`, con SHA-256 `B5B67DA7A065799D02A37F062F746311C00D6E3C76912B1E1C456C3C62D8EC74`.
- El fixture ejecutable `content/prototypes/board-9x9.json` de la copia coincide con el fixture de la candidata y con `tests/fixtures/mis001_candidate_9x9.json`. SHA-256 `3DF05E943C571BFC12E2CACABE6722D68209EA8D96E914ADDD64A3A9625231DB`. Esquema 3, misión MIS-001 v0.2, plano MIS-001-R03 v0.1. Casos deterministas sin RNG ni generador.
- Windows NT 10.0.26300.0, PowerShell 7.7.0, Godot `4.8.stable.official.6b1d9928d`. Ejecutado sobre copia `spatial-project` con perfil de usuario separado. No se editaron archivos de la candidata.
- Oráculo fijado antes de inspeccionar fixtures, código o resultados. `ORACULO-TECNICO.md`, SHA-256 `8947A5E3BD6358B3D72AE9CF45EC43623290AE0B6C2875E83D163B47D4671A65`. La primera ejecución detectó un error de tipos del script de QA. Se corrigió el arnés y se repitió entero, con verificación adicional de ausencia de errores en el log. El informe cita únicamente la ejecución completa.

## Evidencia

| Área | Esperado y observado |
| --- | --- |
| R02, RET-001 | Ocho fichas requeridas. Hipótesis de víctima opcional en estados alive, dead y unknown, con y sin ubicación. Casilla, fila, columna y ocupabilidad producen los conflictos previstos. Retirar conserva el estado y la completitud, y participa de deshacer y rehacer. Dos colocaciones distintas pero legales son completas. |
| R03, RET-002 | 81 celdas, 8 zonas, 78 celdas ocupables, 1 solo transitable y 2 obstáculos. 206 aristas dirigidas abiertas, 50 dirigidas de pared y 16 dirigidas de puerta abierta. Las ocho conexiones entre zonas coinciden con la topología conceptual de MIS-001. |
| R03, caminos | Los 6.561 pares ordenados coinciden con Floyd–Warshall independiente. Pared A3–A4 con rodeo mínimo 3, puerta B3–B4 con paso 1, E5 transitable sin permitir colocar ficha. En la topología manual, cerrar la puerta corta los caminos esperados, se rechazan pasos implícitos y la longitud de un bucle documentado es 4 aunque el mínimo entre sus extremos sea 0. |
| R04, CSP conjunto | Para cada tamaño 6, 8 y 10, tanto el fixture manual como el publicado coinciden con la enumeración exhaustiva de 64, 256 o 1.024 combinaciones tras fijar siete sospechosos. Reproducen dos proyecciones sin ancla, una al anclar solo el último estado y ninguna al contradecir ambas anclas. Los testigos tienen 48, 64 u 80 posiciones requeridas y omiten víctima y contexto. La restricción de distancia exacta 3 desde el instante anterior fuerza A antes de B. Consultar el grafo con puerta cerrada da cero. |
| R04, límites | Presupuesto 1.000, 1–3 nodos en casos base, 0,634–8,563 ms incluida la preparación de premisas. Con contexto intercalado y extensiones libres, una proyección en 549 y 563 nodos y 79,193 y 74,690 ms respectivamente. Presupuesto cero devuelve INDETERMINATE, `node_limit`, cero nodos. Son medidas de casos sintéticos concretos. |
| R05, guardado | 15 comprobaciones por señales de los controles y reanudación de la instancia. Se recuperaron ficha, hipótesis opcional colocada o sin colocar, notas separadas, momento y lengua. El estado más reciente válido se recupera. Al truncar su archivo de ranura se recupera el anterior. El borrador admite una instantánea antigua sin hipótesis y rechaza una inválida conservando el borrador activo. |

### Hallazgo de formato futuro

Sobrescritura reproducida en el adaptador de guardado usado por la candidata. Una instantánea sintética con versión futura 2 y revisión 3 reside en la única ranura `.0`. La versión 1 no la reconoce. Al pulsar Guardar avance, el prototipo informa `F3_SAVED` y sobrescribe el archivo (1172 bytes antes, 928 después). Impacto en un escenario de descenso de versión: pérdida de progreso del formato posterior. Si ese escenario queda dentro de una puerta, corresponde a la categoría bloqueante por pérdida de progreso de ESTRATEGIA_QA §11. ARQUITECTURA §10 y ESTRATEGIA_QA §8 requieren proteger formatos futuros. El PLAN_TECNICO sitúa el guardado y recuperación completos en F5-T06 y la cobertura explícita de migraciones y versiones en F8-T02. Se registra como hallazgo confirmado de ese alcance posterior. La restauración y recuperación de instantáneas de la versión 1 de F3 se comprobaron aparte.

## Reproducción

Desde la raíz del repositorio, después de copiar la candidata congelada a `build/f3-qa/spatial-project` y disponer allí de los scripts QA:

```powershell
$env:APPDATA = (Resolve-Path build/f3-qa/spatial-user).Path
$env:LOCALAPPDATA = $env:APPDATA
$g = 'D:/Descargas/Godot_v4.8-stable_win64.exe/Godot_v4.8-stable_win64_console.exe'
& $g --headless --path build/f3-qa/spatial-project --import
& $g --headless --path build/f3-qa/spatial-project --script qa_spatial.gd
& $g --headless --path build/f3-qa/spatial-project --script qa_persistence.gd
```

Artefactos en `build/f3-qa/`:

- `spatial-import.log`, `spatial-run.log` y `spatial-persistence.log`. Las dos ejecuciones duran aproximadamente un segundo cada una. En los logs no hay errores de GDScript ni avisos de motor.
- `spatial-project/qa_spatial.gd` y `spatial-project/qa_persistence.gd` contienen los scripts de contraste. El segundo script informa la observación de formato futuro por separado y su código de salida verifica únicamente los 15 casos de F3.
- `spatial-user/` contiene las ranuras sintéticas bajo el perfil aislado.

## Límites

El análisis espacial cubre grafo por aristas, reglas públicas, proyección de testigos y familias enumerables de premisas. No constituye prueba exhaustiva de todos los modelos CSP, de rendimiento máximo ni de no filtración en toda la aplicación. La persistencia se probó en Windows headless sin puntero o tacto físicos, con dos instancias sucesivas del componente para la reanudación y una interrupción de archivo simulada. Dispositivo Android, paquetes, los tres acertijos y la revisión visual se acreditan por separado. F4, juego criminal y generación quedan fuera.
