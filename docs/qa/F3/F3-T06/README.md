# F3-T06 · Evidencia DEV · 30/12/2026

Rama `f3`, base aprobada `9bd7fc0a903b61fe43f4356dec94cd09599350b9`, cambios en el árbol de trabajo. Windows NT 10.0.26300, PowerShell 7.7.0 y Godot 4.8.stable.official.6b1d9928d. Fixtures sintéticos locales `DEMO-AC01-NOTE` y `DEMO-AC01-INVENTORY`, con textos y regiones en ES/EN. No usan semillas.

```powershell
$g = 'D:/Descargas/Godot_v4.8-stable_win64.exe/Godot_v4.8-stable_win64_console.exe'
$env:APPDATA = Join-Path (Get-Location) 'build/f3-t06-dev/appdata'
$env:LOCALAPPDATA = Join-Path (Get-Location) 'build/f3-t06-dev/localappdata'
New-Item -ItemType Directory -Force $env:APPDATA, $env:LOCALAPPDATA | Out-Null
./tests/check.ps1 -Godot $g
& $g --path . --language es -- --ac01
```

| Control | Esperado | Observado |
| --- | --- | --- |
| Arranque AC-01 | Código 0 en modo headless con `--ac01` | Código 0, 277 ms |
| Superposición | Marca de aprobación, código 0 | `PASS F3-T06 (45)`, 293 ms |
| Regresión F3 | Humo correcto, control negativo esperado y suite de tareas anteriores | Contratos 41, espacial 34, CSP 238 y tablero 15 |
| Manifiesto F2 | 19 coincidencias | `F2 OK (19)` |

El verificador opera sobre coordenadas de 0 a 10000. Cada ventana se construye a partir de una región localizada y un margen de 150 unidades. Para revelar, exige giro y desplazamiento compatibles, cobertura completa de cada región objetivo y ausencia de intersección con distractores o regiones adicionales. El valor 150 se usa como parámetro provisional del prototipo. Se comprueba la aceptación al límite, el rechazo a 151 unidades, el giro incorrecto, un distractor geométrico y la idempotencia. La lectura localizada solo llega a la superficie y a la etiqueta de resultado tras confirmar una transformación válida.

Los eventos sintéticos comprueban arrastre de ratón, arrastre táctil, descarte de un dedo secundario, desplazamiento por pasos, giro, cambio de soporte y retorno. La instantánea del dominio restaura el progreso validado en memoria. Quedan fuera de esta evidencia la escritura a disco, la interacción en dispositivo físico y el QA independiente de fase.
