# F3-R04 · CSP espacial conjunto a escala 9×9

30/12/2026 · `f3` sobre `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4`. R01–R03 aprobadas por el propietario sobre el árbol local. Alcance exclusivo de resolución espacial y validación DEV. Referencias RET-001/002, RF-ESP-009 y RF-ESP-014, M03 y VM-06 para la componente espacial. [Plan operativo](../../../PLAN_RECONCILIACION_F3.md#2-reconciliación-técnica) · [Motores](../../../design/MOTORES.md#4-m03--espacio-y-deducción)

## Modelo y contraste

- Cada tablero de prueba tiene las 81 casillas del candidato MIS-001-R03 v0.1 y los ocho sospechosos del catálogo. La víctima opcional queda fuera del modelo de posiciones obligatorias y cada testigo proyecta solo los tableros incluidos. El caso con un estado documentado sin tablero confirma que dos extensiones de contexto conservan una sola proyección.
- El CSP propaga exclusividad a partir de filas y columnas fijadas. Las premisas de distancia reutilizan el BFS por origen e instantánea de grafo durante una resolución. El cierre de B3–B4 afecta al grafo citado en la premisa y separa el jardín de la terraza, con la misma geometría de casillas.
- El contraste de los casos acotados enumera propuestas con las dos posiciones del sospechoso móvil y las dos alternativas del último sospechoso por tablero. Comprueba ocupabilidad y unicidad de filas y columnas directamente a partir del fixture, con la distancia 3 del recorrido público A3–B3–B4–A4 y su inverso. Enumera las secuencias compatibles con las anclas y compara cada testigo del CSP con el conjunto obtenido. La referencia usa código de prueba independiente de la propagación, el BFS y las reglas de producción.
- En el caso de dominios amplios, la comprobación independiente valida las dos asignaciones completas por ocupabilidad, exclusividad, reparto, igualdad de la posición vinculada por distancia cero entre momentos y diferencia de proyección. Dos testigos válidos distintos bastan para clasificar el caso como múltiple. [Prueba de escala](../../../../tests/unit/public_deduction_scale_test.gd) · [Fixture público](../../../../tests/fixtures/mis001_candidate_9x9.json)

## Mediciones

Windows 10.0.26300, PowerShell 7.7.0, Git 2.52.0.windows.1 y Godot `4.8.stable.official.6b1d9928d`. Fixture estático sin semilla. Cada tiempo mide una llamada a `solve`, incluida la compilación de premisas. Son mediciones locales de una ejecución. El presupuesto limita los nodos explorados y la compilación se realiza antes de aplicar ese límite.

| Caso | Resultado | Nodos / presupuesto | Testigos | ms |
| --- | --- | ---: | ---: | ---: |
| 6, ancla en el primer tablero | `ONE` | 1 / 1000 | 1 | 18,381 |
| 8, ancla en el último tablero | `ONE` | 1 / 1000 | 1 | 28,237 |
| 10, dos secuencias posibles | `MULTIPLE` | 3 / 1000 | 2 | 34,045 |
| 10, anclas incompatibles | `ZERO` | 1 / 1000 | 0 | 32,038 |
| 10, detención tras el primer testigo | `INDETERMINATE` | 2 / 2 | 1 | 32,355 |
| 10, presupuesto cero | `INDETERMINATE` | 0 / 0 | 0 | 29,895 |
| 8 más estado de contexto | `ONE` | 3 / 1000 | 1 | 31,852 |
| 6, puerta cerrada en la instantánea citada | `ZERO` | 1 / 1000 | 0 | 20,068 |
| 10, 78 casillas iniciales por variable y vínculos de distancia cero | `MULTIPLE` | 73 / 300 | 2 | 222,464 |

El ancla del último tablero deduce las mismas posiciones anteriores que la del primer tablero, en ambos casos solo con la propagación del nodo raíz. Un testigo con presupuesto agotado queda provisional. Los casos guiados ejercitan 48–80 posiciones obligatorias con premisas públicas sintéticas. La cobertura de otras densidades de pistas y el rendimiento en dispositivo se evalúan en sus tareas correspondientes.

## Reproducción

```powershell
$g = 'D:/Descargas/Godot_v4.8-stable_win64.exe/Godot_v4.8-stable_win64_console.exe'
$env:APPDATA = Join-Path (Get-Location) 'build/f3-r04-dev/appdata'
$env:LOCALAPPDATA = Join-Path (Get-Location) 'build/f3-r04-dev/localappdata'
New-Item -ItemType Directory -Force $env:APPDATA, $env:LOCALAPPDATA | Out-Null
./tests/check.ps1 -Godot $g
& $g --headless --script tests/unit/public_deduction_scale_test.gd
```

La suite completa terminó con código 0 en 14,584 s, con 534 comprobaciones preexistentes y `PASS F3-R04 (59)`. Se mantuvieron las 238 del CSP de T04. Arranque ES/EN, control negativo esperado con código 1 y `F2 OK (21)`. Un primer ensayo del script de escala detectó un array sin tipo de elemento al concatenar premisas. Se normalizó el tipo en el límite del test y se repitieron la prueba específica y la suite.

La prueba acredita el CSP espacial en los casos registrados. El tablero provisional, su persistencia y la presentación de hipótesis a escala corresponden a R05. La historia manual y la validación criminal corresponden a F4. [Seguimiento](../../../SEGUIMIENTO.md)
