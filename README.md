# Murdokus

Infraestructura F3-T01 para un juego 2D local. La escena imprime un mensaje y queda vacía. No hay mecánicas. Objetivos del proyecto Windows y Android horizontal.

## Entorno

Git, PowerShell 7 y [Godot 4.8 estable estándar](https://godotengine.org/download/archive/4.8-stable/) (`4.8.stable.official.6b1d9928d`). Se fija la edición instalada con plantillas coincidentes y exportación comprobada para ambas plataformas. GDScript tipado, declaraciones sin tipo tratadas como error y renderizador de compatibilidad. Sin .NET ni complementos de pruebas.

## Ejecución desde la raíz

En PowerShell ajusta la ruta al ejecutable de consola. La validación completa importa el proyecto y comprueba la versión, ambos arranques, las pruebas, el control negativo y el manifiesto F2.

```powershell
$g = 'D:/Descargas/Godot_v4.8-stable_win64.exe/Godot_v4.8-stable_win64_console.exe'
./tests/check.ps1 -Godot $g
```

Pasos individuales para diagnóstico, en orden. Omite `--quit` para mantener abierta la escena y `--headless` para ver la ventana.

```powershell
& $g --headless --import
& $g --headless --language es --quit
& $g --headless --language en --quit
& $g --headless --script tests/run.gd
& $g --headless --script tests/run.gd -- --force-failure
$LASTEXITCODE
```

Solo el último caso debe devolver 1 con `FAIL en expected=CONTROL_NEGATIVO actual=Murdokus ready`. El script completo verifica esa detección y termina correctamente. El workflow de GitHub Actions ejecuta el mismo script en Windows para ramas de fase y PR a main.

La suite incluye los [contratos públicos de F3-T02](docs/CONTRATOS_F3_T02.md). Para ejecutar solo las pruebas del catálogo y el fixture, usa `& $g --headless --script tests/contract/public_content_test.gd`.

En PR a main también se descargan las plantillas oficiales para exportar y arrancar la versión Windows.

## Exportaciones locales de humo

Instala las plantillas oficiales 4.8.stable para exportar. Para Android configura en los ajustes del editor las rutas de Java SDK y Android SDK con platform-tools y Build Tools 36.1.0. Se usó el JBR de Android Studio. El APK sin firma y su identificador de ejemplo solo sirven para verificar el empaquetado.

```powershell
New-Item -ItemType Directory -Force build | Out-Null
New-Item -ItemType File -Force build/.gdignore | Out-Null
& $g --headless --export-debug Windows build/smoke.exe
& ./build/smoke.console.exe --headless --language en --quit
& $g --headless --export-debug Android build/smoke.apk
```

## Organización

- `src/` contiene bootstrap, domain, application, infrastructure y presentation según [arquitectura §12](docs/design/ARQUITECTURA.md). Solo bootstrap tiene implementación.
- `content/` guarda traducciones ES/EN y reserva missions/MIS-001. `assets/` queda vacío.
- `tests/` aloja el ejecutor y directorios de pruebas. `docs/` conserva [F2](docs/design/LEEME.md), [operativa](docs/CODEX.md), [seguimiento](docs/SEGUIMIENTO.md) y [evidencias](docs/qa/F3/F3-T01/README.md).
- `.agents/skills/` define los cuatro roles. `.github/workflows/` contiene la integración continua.
