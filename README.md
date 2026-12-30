# Murdokus

Prototipo 2D local para Windows y Android horizontal. Desde la barra superior se abre el tablero experimental o cualquiera de los tres acertijos sintéticos y se puede alternar entre español e inglés.

**Estado de F3.** T01–T09 están aprobadas individualmente. La rama de trabajo y respaldo es [f3](https://github.com/albertogonben/murdokus/tree/f3) del [repositorio oficial](https://github.com/albertogonben/murdokus). La reconciliación incorpora F2-RET y el tablero 9×9. El [dictamen independiente de F3](docs/qa/F3/F3-QA/README.md) sigue siendo **INDETERMINADO**, con validación en teléfono Android pendiente y F4 bloqueada.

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

Para abrir la muestra integrada, ejecuta `& $g --path .`. En el tablero 9×9, selecciona un momento, una casilla y una ficha para colocarla. La ficha V es opcional y su estado hipotético puede editarse por separado. Retira fichas desde su casilla y pulsa **Guardar nota** para incorporar una anotación. **Guardar avance** conserva las hipótesis, el momento, el progreso de los acertijos, el idioma y la vista abierta. Android intenta guardar también al pasar a segundo plano. El perfil 9×9 usa ranuras propias e importa el progreso compatible de los acertijos del perfil 3×3. Las posiciones y notas 3×3 se conservan en su archivo original.

Para abrir el prototipo AC-01, ejecuta `& $g --path . --language es -- --ac01`. Arrastra la plantilla o usa los botones de dirección. Puedes girarla 180° y comprobar la lectura cuando los anillos coincidan con las marcas. El selector conserva el progreso de cada soporte durante la sesión. Usa `--language en` para la versión inglesa.

Para abrir el prototipo AC-02, ejecuta `& $g --path . --language es -- --ac02`. Marca los campos cuyo contenido cambia y pulsa **Comprobar**. Los botones **Reducir** y **Ampliar** ajustan el zoom en las dos versiones. Usa `--language en` para la versión inglesa.

Para abrir el prototipo AC-05, ejecuta `& $g --path . --language es -- --ac05`. Sombrea el papel arrastrando o cubre zonas con los botones, que también funcionan con teclado. La impresión aparece cuando hay suficiente cobertura en cada zona que conserva marcas. **Pausar** y **Reanudar** conservan el avance durante la sesión. Usa `--language en` para la versión inglesa.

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

La [evidencia DEV de F3-T09](docs/qa/F3/F3-T09/README.md) documenta la exportación firmada para pruebas, la instalación y la validación en el emulador.

## Organización

- `src/` contiene bootstrap, domain, application, infrastructure y presentation según [arquitectura §12](docs/design/ARQUITECTURA.md).
- `content/` guarda traducciones ES/EN, el catálogo MIS-001 y los datos sintéticos del tablero. `assets/` queda vacío.
- `tests/` aloja el ejecutor y directorios de pruebas. `docs/` conserva [F2](docs/design/LEEME.md), [operativa](docs/CODEX.md), [seguimiento](docs/SEGUIMIENTO.md) y [evidencias](docs/qa/F3/F3-T01/README.md).
- `.agents/skills/` define los cuatro roles. `.github/workflows/` contiene la integración continua.
