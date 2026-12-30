# F3-T09 · Evidencia DEV · 30/12/2026

Rama `f3`, base aprobada `bdd0c9a8dd1eeb553f8ad984b65ebdf67ed15114`, candidata en el árbol de trabajo. Windows NT 10.0.26300, PowerShell 7.7.0 y Godot 4.8.stable.official.6b1d9928d. Se reutilizan los fixtures sintéticos de F3-T05 a F3-T08 y las traducciones ES/EN. No hay semillas. El ensayo Android usó Emulator 35.5.10.0, imagen Google APIs Android 16 (API 36, x86_64), 2400 × 1080 en horizontal, densidad 420 y GPU anfitriona GeForce GTX 1650. La exportación usó el JBR 21.0.6 de Android Studio y las herramientas SDK instaladas.

## Validación local

```powershell
$g = 'D:/Descargas/Godot_v4.8-stable_win64.exe/Godot_v4.8-stable_win64_console.exe'
$env:APPDATA = Join-Path (Get-Location) 'build/f3-t09-dev/check-appdata'
$env:LOCALAPPDATA = Join-Path (Get-Location) 'build/f3-t09-dev/check-localappdata'
New-Item -ItemType Directory -Force $env:APPDATA, $env:LOCALAPPDATA | Out-Null
New-Item -ItemType File -Force build/.gdignore | Out-Null
./tests/check.ps1 -Godot $g
```

La suite salió con código 0. La integración aportó `PASS F3-T09 (12)` en 827 ms y verificó navegación, continuidad, localización, guardado manual y por suspensión, restauración de los cuatro modelos, conservación del resultado instrumental y recuperación ante una ranura incompleta o inválida. Arranque ES/EN y control negativo correctos. Regresiones F3-T02 a F3-T08 con 41, 34, 238, 15, 45, 38 y 44 comprobaciones correctas. Los 19 archivos del manifiesto F2 coincidieron.

El guardado de la muestra alterna dos ranuras versionadas. Escribe y relee la ranura inactiva antes de aceptarla. Al abrir, comprueba el checksum y valida la instantánea mediante cada modelo. Conserva posiciones, notas confirmadas, avance instrumental, idioma y pantalla. El historial de deshacer y la posición de desplazamiento de la vista son estado de interfaz de la sesión.

## Android

Se exportó una copia de `src/`, `content/`, `project.godot` y `export_presets.cfg` bajo `build/f3-t09-dev/android-project`. En el preset Android de esa copia se activaron `package/signed=true`, `architectures/x86_64=true` y `architectures/arm64-v8a=true`. Los ajustes de editor, temporales y clave de depuración permanecen en el perfil local de prueba. El SDK está en `D:/Users/alber/AppData/Local/Android/Sdk`.

```powershell
$root = Join-Path (Get-Location) 'build/f3-t09-dev'
$env:APPDATA = Join-Path $root 'appdata'
$env:LOCALAPPDATA = Join-Path $root 'localappdata'
$env:TEMP = Join-Path $root 'temp'
$env:TMP = $env:TEMP
$apk = Join-Path $root 'murdokus-dev.apk'
$adb = 'D:/Users/alber/AppData/Local/Android/Sdk/platform-tools/adb.exe'
& $g --headless --path (Join-Path $root 'android-project') --export-debug Android $apk
& $adb -s emulator-5562 install -r $apk
& $adb -s emulator-5562 shell svc wifi disable
& $adb -s emulator-5562 shell svc data disable
& $adb -s emulator-5562 shell am start -W -n org.example.murdokus/com.godot.game.GodotAppLauncher
& $adb -s emulator-5562 shell dumpsys meminfo org.example.murdokus
```

| Control | Esperado | Observado |
| --- | --- | --- |
| Exportación e instalación | APK firmado, instalación correcta | Código 0, 37,475 s; 54 596 965 bytes, ABI arm64-v8a y x86_64 |
| Arranque Android | Actividad visible en horizontal | Tres arranques de proceso frío con `TotalTime` de 2884, 1614 y 1645 ms |
| Memoria del proceso | Lectura con la app activa | 168 577 KiB de PSS y 298 152 KiB de RSS al volver al tablero tras el tercer arranque |
| Prototipos y navegación | Tablero y tres acertijos utilizables desde la misma barra | Ficha colocada en el tablero, lectura revelada por arrastre en AC-01, diferencias confirmadas y zoom al 125 % en AC-02, y sombreado táctil más botones de zona en AC-05 |
| ES/EN, offline y reanudación | Cambio de idioma y progreso conservado | Wi-Fi y datos desactivados. Tras cambiar a ES, pulsar Inicio y reiniciar el proceso, reapareció la cobertura parcial de 10/20. Luego se guardó manualmente el resultado de AC-05, se reinició de nuevo y se comprobaron la lectura y la ficha restauradas |

SHA-256 del APK local `9A36C87AA3C4A1A1358F9F1E0A09D2A484B1A86D8A8B23679ADD495BE74195E9`. Los tiempos de ADB miden el lanzamiento de la actividad. La verificación visual se hizo tras renderizar el contenido. Son mediciones del emulador y de este equipo.

La primera inspección en Android detectó controles inferiores del tablero fuera de pantalla. Se compactó el panel y se hizo desplazable. La primera marcha con SwiftShader mostró errores de compilación de shaders del motor. El ensayo final usó la GPU del equipo y registró una recompilación de caché al reiniciar, con la interfaz operativa.

Las capturas recogen el tablero restaurado, los resultados y la cobertura parcial. [Tablero restaurado ES](tablero-restaurado.png) · [AC-01 EN](superposicion.png) · [AC-02 EN al 125 %](comparacion.png) · [AC-05 parcial tras suspensión](impresiones-parciales.png) · [AC-05 completado tras reinicio](impresiones-restauradas.png).

ADB solo detectó el emulador durante la ejecución. Quedan pendientes el ensayo en un teléfono Android y el QA independiente de fase.
