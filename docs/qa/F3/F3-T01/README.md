# F3-T01 · Evidencia DEV · 26/12/2026

Base local `9790f50` más cambios de trabajo de F3-T01 en `f3`, sin SHA de entrega. Windows NT 10.0.26300, Godot 4.8.stable.official.6b1d9928d, Git 2.52.0.windows.1. Comandos y requisitos en [README](../../../../README.md). Sin semillas, generador ni contenido de juego.

| Comprobación | Esperado | Observado |
| --- | --- | --- |
| SHA-256 F2 antes y después | 19 coincidencias | 19/19, sin diferencias con main |
| Importación sin caché | 0 sin errores | 0 en 2430 ms |
| Arranque ES / EN | 0 en ambos | Murdokus listo / Murdokus ready, 168 / 173 ms |
| tests/run.gd | 0 y dos aciertos | PASS es, PASS en, 176 ms |
| Control negativo | 1 por discrepancia EN | FAIL en expected=CONTROL_NEGATIVO actual=Murdokus ready, 167 ms |
| Windows x86_64 debug | Exportar y arrancar en inglés | Exportación 0 en 3,10 s, ejecutable 0 con Murdokus ready |
| Android debug sin firma | Empaquetar | 0 en 7,36 s, APK de 27 431 748 bytes, sin docs ni tests en assets |
| Estructura | §12, con F2 consolidada en docs/design | 29 directorios reservados más bootstrap y localización |
| Codex CLI 0.113.0 | Descubrimiento local | skills/list devolvió los cuatro roles habilitados sin errores de catálogo |
| actionlint 1.7.12 .github/workflows/headless.yml | 0 | 0, sin diagnósticos |

SHA-256 del APK temporal `E1EEBE1C7F28B4D02B17D179375538366819573095175E9FE336BA1ECED8104B`. PCK Windows `B64C84FADD0F45ABF90BAFBD2D7670449B8A15DBE52F456D3B5FF6EC94E4E275`. Huellas de esta ejecución. Los binarios y el perfil aislado son desechables.

Se corrigieron filtros de exportación, acceso a temporales del motor, selección de idioma con --language y compresión ETC2/ASTC. Para Android se usaron rutas temporales de editor y se instaló únicamente Build Tools 36.1.0 con autorización. No se modificaron las rutas globales. La CLI avisó de restricciones de escritura en su caché. Se comprobó el descubrimiento real en lugar del validador Python, que carecía de PyYAML.

Sin remoto, GitHub Actions queda sin ejecutar. No se ha instalado el APK ni probado un dispositivo, interfaz, rendimiento o jugabilidad. Esta evidencia no constituye QA independiente de fase.
