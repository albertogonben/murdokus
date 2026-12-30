# F3-R05 · Tablero provisional 9×9 y persistencia

30/12/2026 · `f3` sobre `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4`. R01–R04 aprobadas por el propietario sobre el árbol local. Alcance exclusivo del tablero provisional, su proyección pública y su persistencia. [Plan operativo](../../../PLAN_RECONCILIACION_F3.md#2-reconciliación-técnica) · [Dirección artística y UX](../../../design/DIRECCION_ARTISTICA_UX.md#art-05--murdokus)

## Comportamiento

- La entrada habitual abre dos momentos sintéticos, con minutos 0 y 10 e hipótesis independientes. La geometría parte de la [copia jugable](../../../../content/prototypes/board-9x9.json), idéntica por SHA-256 al [fixture aprobado R03](../../../../tests/fixtures/mis001_candidate_9x9.json). El filtro de exportación existente incluye ese recurso por `content/prototypes/board-*.json`.
- La proyección presenta solo identidad pública, casillas, zonas y fronteras públicas, notas, fichas e hipótesis del jugador. La vista provisional distingue paredes en gris y puertas en ámbar, con desplazamiento hasta las filas inferiores. Los nombres de las fichas y zonas aparecen al seleccionar una casilla o en su ayuda contextual. Para colocar con ratón o tacto se seleccionan una ficha, una casilla y el botón de colocación. La opción de víctima está marcada con V y su estado hipotético se elige con un selector separado.
- Los avisos proceden de reglas públicas. Las ocho fichas exigidas determinan la completitud. Retirar a la víctima conserva su estado hipotético. Deshacer y rehacer también se aplican a la ficha opcional. El historial de edición se conserva al alternar momentos, pantallas e idioma durante la sesión. Al reabrir se recupera el borrador guardado y se inicia un nuevo historial.
- El perfil `user://f3-prototype-9x9` retiene el almacén de dos ranuras con relectura y recuperación. Incluye posiciones, estado hipotético, notas confirmadas, momento activo, vista, idioma y progreso instrumental. Si falta un guardado 9×9 válido, la entrada habitual puede importar el avance compatible de los acertijos, la vista y el idioma del perfil `user://f3-prototype`. Los borradores 3×3 tienen otro reparto y otra geometría. Sus archivos quedan intactos, con las fichas y notas originales. El primer guardado 9×9 escribe en el perfil nuevo.

## Validación DEV

Windows 10.0.26300, PowerShell 7.7.0, Git 2.52.0.windows.1 y Godot `4.8.stable.official.6b1d9928d`. Fixtures estáticos, sin semillas. El ensayo usa una ventana lógica de 960×450 y eventos sintetizados por Godot.

| Control | Resultado |
| --- | --- |
| Recorrido de la interfaz | 81 celdas, nueve opciones de ficha, zonas y fronteras públicas. Selección por ratón y tacto, incluida I9 tras desplazar la cuadrícula. |
| Hipótesis | Colocación de ocho sospechosos, completitud, conflicto público de fila, ficha V opcional, estado vivo, retirada sin perder estado, deshacer/rehacer. Los tres valores de vida también conservan su prueba unitaria de R02. |
| Momentos y localización | Dos borradores independientes. Las notas y el momento activo se recuperan tras cambiar de vista. Los controles se comprobaron en ES/EN. |
| Restauración | Guardado manual y por notificación de suspensión, reapertura con posiciones, vida, notas y momento. Recuperación desde la ranura anterior si la última se trunca o contiene una colocación de víctima en conflicto. |
| Compatibilidad | Importación de un guardado 3×3 de prueba con avance instrumental. El guardado original conserva su contenido y la escritura posterior usa otra ruta. |

```powershell
$g = 'D:/Descargas/Godot_v4.8-stable_win64.exe/Godot_v4.8-stable_win64_console.exe'
$env:APPDATA = Join-Path (Get-Location) 'build/f3-r05-dev/appdata'
$env:LOCALAPPDATA = Join-Path (Get-Location) 'build/f3-r05-dev/localappdata'
New-Item -ItemType Directory -Force $env:APPDATA, $env:LOCALAPPDATA | Out-Null
./tests/check.ps1 -Godot $g
& $g --headless --script tests/integration/prototype_suite_test.gd
```

La suite completa terminó con código 0 en 7,869 s. Incluye 611 comprobaciones, 18 nuevas respecto a R04. La prueba de integración dio `PASS F3-T09 (30)` en 467 ms. Arranques ES/EN, control negativo esperado con código 1 y `F2 OK (21)`.

Los eventos táctiles son simulados. El ensayo en teléfono físico, el empaquetado y la regresión de la nueva candidata pertenecen a F3-R06. La geometría y los momentos de la muestra sirven para el prototipo. [Seguimiento](../../../SEGUIMIENTO.md)
