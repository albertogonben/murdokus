# Seguimiento

## F3-T01 · 26/12/2026 · Aprobada por el propietario

- Entrada del propietario con F2 aprobada y autorización exclusiva de infraestructura. Referencias en docs/design (LEEME, REVISION_F2, PLAN_TECNICO, ARQUITECTURA y ESTRATEGIA_QA).
- Base F2 en main `9790f50`. Rama `f3`. Commit local autorizado e identificado por `chore(F3-T01): preparar proyecto Godot 4.8, pruebas headless, CI y roles Codex`. Para consultar su SHA, ejecutar `git log -1 --format=%H --fixed-strings --grep="chore(F3-T01):" f3`.
- Cambios en configuración Git, project.godot, export_presets.cfg, src, content, assets, tests, .github/workflows, .agents/skills, README.md, AGENTS.md y documentación operativa en docs. F2 intacta.
- [Evidencia DEV y reintentos](qa/F3/F3-T01/README.md). Arranque, control negativo, exportaciones y validación local correctos. Pendientes ejecución remota de CI y prueba Android real. Sin aceptación de fase.
- Una sesión de trabajo. Tiempo humano y consumo de créditos sin medición disponible. Sin servicios contratados.
- La dependencia F3-T02 se autorizó por separado.

## F3-T02 · 26/12/2026 · Aprobada por el propietario

- Autorización exclusiva para contratos mínimos, catálogo y fixture público. Base `cad0f5c` en `f3`. Referencias aprobadas en PLAN_TECNICO, ARQUITECTURA, MODELO_DATOS y el expediente de MIS-001.
- [Contratos públicos](CONTRATOS_F3_T02.md) implementados en src/domain/contracts y src/infrastructure/content. Catálogo ES/EN bajo content/missions/MIS-001 y fixture sintético bajo tests/fixtures.
- Suite de contratos integrada en tests/check.ps1. [Evidencia DEV](qa/F3/F3-T02/README.md) con 41 comprobaciones, verificación de empaquetado y F2 intacta. QA independiente de fase pendiente.
- Una sesión de trabajo. Tiempo humano y consumo de créditos sin medición disponible.
- Aprobación y commit local autorizados el 26/12/2026. Commit en `f3` identificado por `feat(F3-T02): añadir contratos mínimos, catálogo y fixture público`.
- La dependencia F3-T03 se autorizó por separado.

## F3-T03 · 30/12/2026 · Aprobada por el propietario

- Autorización exclusiva para grafo, obstáculos, BFS y reglas públicas. Base `40eb957` en `f3`. Referencias en PLAN_TECNICO, MODELO_DATOS §§3 y 7, MOTORES §4 y RF-ESP-002–005 y 011–013.
- [Contratos espaciales](CONTRATOS_ESPACIALES.md) en src/domain/spatial. Lector ampliado para aristas en el fixture sintético v2 con compatibilidad v1.
- [Evidencia DEV](qa/F3/F3-T03/README.md) del 26/12/2026 con 34 comprobaciones nuevas, regresión F3-T01/F3-T02 y manifiesto F2 intacto. QA independiente de fase pendiente.
- Una sesión de implementación. Tiempo humano y consumo de créditos sin medición disponible.
- Aprobación y commit local autorizados el 30/12/2026. Commit en `f3` identificado por `feat(F3-T03): implementar grafo, BFS y reglas públicas`.
- La dependencia F3-T04 se autorizó por separado.

## F3-T04 · 30/12/2026 · Aprobada por el propietario

- Autorización exclusiva para CSP espacial conjunto y unicidad. Base revisada `c1e0481` en `f3`. Referencias en PLAN_TECNICO, ARQUITECTURA §7, MOTORES §§4 y 8, RF-ESP-014 y ESTRATEGIA_QA §4.
- [Contrato del CSP espacial](CONTRATO_CSP_ESPACIAL.md) y núcleo en src/domain/deduction, con reglas públicas y grafo de F3-T03. Resuelve los estados conjuntamente y cuenta proyecciones distintas sobre los tableros incluidos.
- [Evidencia DEV](qa/F3/F3-T04/README.md) con 238 comprobaciones, comparación con el enumerador exhaustivo, límites de búsqueda, regresiones F3-T01 a F3-T03 y 19 coincidencias en el manifiesto F2. La evidencia cubre el fixture sintético en Windows. QA independiente de fase pendiente.
- Una sesión de implementación. Tiempo humano y consumo de créditos sin medición disponible.
- Aprobación y commit local autorizados el 30/12/2026. Commit en `f3` identificado por `feat(F3-T04): implementar CSP espacial conjunto y unicidad`.
- La dependencia F3-T05 se autorizó por separado.

## F3-T05 · 30/12/2026 · Aprobada por el propietario

- Autorización exclusiva para tablero provisional y proyección pública. Rama `f3`, base revisada `0f6da94`. Referencias en PLAN_TECNICO, ARQUITECTURA §7, MODELO_DATOS §7, RF-ESP-010–013 y DIRECCION_ARTISTICA_UX.
- La escena inicial abre dos momentos sintéticos localizados en ES/EN. Permite colocar y retirar fichas, anotar casillas, cambiar de momento y deshacer o rehacer en el borrador activo. Los avisos y la completitud se derivan de las reglas públicas.
- [Evidencia DEV](qa/F3/F3-T05/README.md) con 15 comprobaciones, regresiones previas, manifiesto F2 y verificación de paquetes Windows y Android. Borradores en memoria. QA independiente de fase pendiente.
- Una sesión de implementación. Tiempo humano y consumo de créditos sin medición disponible.
- Aprobación y commit local autorizados el 30/12/2026. Commit en `f3` identificado por `feat(F3-T05): añadir tablero provisional y proyección pública`.
- La dependencia F3-T06 se autorizó por separado.

## F3-T06 · 30/12/2026 · Aprobada por el propietario

- Autorización exclusiva para AC-01 superposición. Rama `f3`, base revisada `9bd7fc0`. Referencias en PLAN_TECNICO, ACERTIJOS_DINAMICOS, MOTORES §6 y MODELO_DATOS §8.
- Sesión de superposición con dos soportes sintéticos ES/EN, marcas, ventanas, giro y arrastre. Alternativa por botones y lectura instrumental tras comprobar la transformación. Tolerancia provisional de 150 unidades normalizadas.
- [Evidencia DEV](qa/F3/F3-T06/README.md) con 45 comprobaciones, regresiones previas y manifiesto F2. La restauración se verifica en memoria y el tacto mediante eventos de prueba. QA independiente de fase pendiente.
- Una sesión de implementación. Tiempo humano y consumo de créditos sin medición disponible.
- Aprobación y commit local autorizados el 30/12/2026. Commit en `f3` identificado por `feat(F3-T06): implementar AC-01 superposición`.
- La dependencia F3-T07 se autorizó por separado.

## F3-T07 · 30/12/2026 · Aprobada por el propietario

- Autorización exclusiva para AC-02 comparación. Rama `f3`, base revisada `1209b2a`. Referencias en PLAN_TECNICO, ACERTIJOS_DINAMICOS, MOTORES §6 y MODELO_DATOS §8.
- Dos versiones sintéticas ES/EN con selección por campo y zoom compartido. El dominio distingue cambios semánticos de cambios de orden y formato. La confirmación entrega observaciones instrumentales.
- [Evidencia DEV](qa/F3/F3-T07/README.md) con 38 comprobaciones, regresiones previas y manifiesto F2. La restauración se verifica en memoria y la vista mediante señales de controles. QA independiente de fase pendiente.
- Una sesión de implementación. Tiempo humano y consumo de créditos sin medición disponible.
- Aprobación y commit local autorizados el 30/12/2026. Commit en `f3` identificado por `feat(F3-T07): implementar AC-02 comparación`.
- La dependencia F3-T08 se autorizó por separado.

## F3-T08 · 30/12/2026 · Aprobada por el propietario

- Autorización exclusiva para AC-05 impresiones. Rama `f3`, base revisada `e8d6346`. Referencias en PLAN_TECNICO, ACERTIJOS_DINAMICOS, ARQUITECTURA ADR-11, MOTORES §6 y MODELO_DATOS §8.
- Bloc sintético ES/EN con cobertura discreta por arrastre o selección de zona. Umbral provisional del 85 % por zona con marcas, lectura instrumental única y pausa con reanudación. Los datos de lectura aparecen en la proyección al alcanzar el umbral.
- [Evidencia DEV](qa/F3/F3-T08/README.md) con 44 comprobaciones, regresiones previas y manifiesto F2. La restauración se verifica en memoria y la interacción con eventos de Godot. QA independiente de fase pendiente.
- Una sesión de implementación. Tiempo humano y consumo de créditos sin medición disponible.
- Aprobación y commit local autorizados el 30/12/2026. Commit en `f3` identificado por `feat(F3-T08): implementar AC-05 impresiones`.
- La dependencia F3-T09 se autorizó por separado.

## F3-T09 · 30/12/2026 · Aprobada por el propietario

- Autorización exclusiva para integración mínima y prueba Android. Rama `f3`, base revisada `bdd0c9a`. Referencias en PLAN_TECNICO, ARQUITECTURA §§9 y 13 y consolidación F2-T04.1, DIRECCION_ARTISTICA_UX y REVISION_F2.
- Navegación compartida entre tablero y AC-01, AC-02 y AC-05, cambio ES/EN y guardado local parcial, manual y al suspender. Ajuste del tablero en horizontal a partir de la primera inspección Android.
- [Evidencia DEV](qa/F3/F3-T09/README.md) con 12 comprobaciones nuevas, regresiones previas, 19 coincidencias del manifiesto F2 y prueba Android 16 sin Wi-Fi ni datos. Registra APK, arranque, memoria, resultados de interacción y restauración en el emulador.
- Una sesión de implementación. Tiempo humano y consumo de créditos sin medición disponible.
- Aprobación y commit local autorizados el 30/12/2026. Commit en `f3` identificado por `feat(F3-T09): integrar prototipos y validar Android`.
- La prueba en teléfono físico queda pendiente. ADB solo detectó el emulador durante la validación DEV. El QA independiente de fase requiere autorización propia.
