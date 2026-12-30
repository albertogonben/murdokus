# F3-T08 · Evidencia DEV · 30/12/2026

Rama `f3`, base aprobada `e8d6346b3fc411349c4578cf3b0e30b5663fa07a`, candidata en el árbol de trabajo. Windows NT 10.0.26300, PowerShell 7.7.0 y Godot 4.8.stable.official.6b1d9928d. Fixture sintético ES/EN `DEMO-AC05-PAD-1`, sin semilla. Una hoja inferior conserva el lugar y la hora de recogida de un apunte arrancado.

```powershell
$g = 'D:/Descargas/Godot_v4.8-stable_win64.exe/Godot_v4.8-stable_win64_console.exe'
$env:APPDATA = Join-Path (Get-Location) 'build/f3-t08-dev/appdata'
$env:LOCALAPPDATA = Join-Path (Get-Location) 'build/f3-t08-dev/localappdata'
New-Item -ItemType Directory -Force $env:APPDATA, $env:LOCALAPPDATA | Out-Null
New-Item -ItemType File -Force build/.gdignore | Out-Null
./tests/check.ps1 -Godot $g
& $g --path . --language es -- --ac05
```

| Control | Esperado | Observado |
| --- | --- | --- |
| Arranque AC-05 | Código 0 con `--ac05` en modo headless | Código 0, 637 ms |
| Impresiones | Código 0 y marcador de aprobación | `PASS F3-T08 (44)`, 439 ms |
| Regresión F3 | Humo válido, control negativo esperado y suite de tareas anteriores | Contratos 41, espacial 34, CSP 238, tablero 15, AC-01 45 y AC-02 38 |
| Manifiesto F2 | 19 coincidencias | `F2 OK (19)` |

La superficie del fixture usa una cuadrícula de 10 × 6 y tres zonas públicas de 20 celdas. La zona central queda en blanco. La cobertura se acumula por celdas únicas y el umbral provisional del 85 % se aplica a cada una de las dos zonas con marcas. Con 54 de 60 celdas cubiertas y solo 16 de 20 en una zona requerida, la lectura permanece oculta. La celda 17 de esa zona produce el resultado instrumental, con el mismo ID en ambos idiomas. La alternativa accesible cubre una zona completa y utiliza el mismo cálculo.

Se comprueba que dos impresiones distintas tienen la misma proyección antes de revelar, que el resultado solo se emite una vez y que una instantánea válida restaura la cobertura parcial o la lectura ya recuperada. La prueba de vista a 640 × 360 envía eventos al viewport para dibujar con ratón y tacto y activar botones de 48 unidades mediante teclado y ratón. También comprueba la pausa y la reanudación, y que la etiqueta de lectura permanece vacía y oculta durante el sombreado.

La evidencia corresponde a ejecución local headless y restauración en memoria. Quedan pendientes el guardado a disco, la revisión visual, la interacción en dispositivo físico y el QA independiente de fase.
