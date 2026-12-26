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
- F3-T03 queda pendiente de autorización propia.
