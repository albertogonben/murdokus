# DEC-QA-001 · Estrategia de validación Android

**Estado aprobado por el propietario.** Suplemento operativo a F2-RET para la validación Android a partir de F3. Conserva los documentos normativos y sus manifiestos.

| Alcance | Validación aprobada |
| --- | --- |
| Desarrollo hasta F9 | Android Emulator y ADB para comprobaciones técnicas. En cada fase, seleccionar regresiones según los cambios, las interfaces afectadas y los riesgos. Registrar los casos seleccionados, los motivos y la evidencia reutilizada. |
| F3 | QA independiente complementario sobre la candidata congelada y el APK R06 acreditado. Cubrir instalación, arranque, tablero, tacto simulado, instrumentos, persistencia, ES/EN, modo sin conexión y presentación horizontal. |
| F9 | Mantener la validación visual y adaptativa, incluida legibilidad, accesibilidad y distribución horizontal en perfiles representativos de emulador. |
| F10 | Ejecutar la validación en teléfonos físicos sobre el paquete pertinente de F10. Incluir instalación, tacto y ergonomía, ciclo de vida y comportamiento en hardware real. |

El emulador aporta cobertura técnica parcial de Android. La ergonomía táctil, la compatibilidad con teléfonos y el comportamiento en hardware real requieren evidencia física en F10. Esta decisión actualiza la aplicación operativa de F8-T03, F9-T02/T03 y QA-14 en cuanto al entorno Android. Se mantienen los criterios funcionales y las puertas de fase.

La prueba física deja de ser requisito de cierre de F3. Se mantiene el dictamen histórico **INDETERMINADO** hasta la revisión independiente complementaria. QA debe valorar explícitamente si el tratamiento de **QA-F3-01**, sobrescritura de una ranura de versión futura, impide cerrar F3. La referencia a F5-T06/F8-T02 conserva la trazabilidad y queda sujeta al criterio de cierre de QA.

[Plan operativo](../PLAN_RECONCILIACION_F3.md) · [Protocolo](F3/F3-QA/ANDROID_EMULATOR.md) · [Prompt](F3/F3-QA/PROMPT_COMPLEMENTARIO.md)
