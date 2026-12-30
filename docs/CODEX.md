# Trabajo con Codex

El repositorio oficial es [albertogonben/murdokus](https://github.com/albertogonben/murdokus). F3 se respalda en [origin/f3](https://github.com/albertogonben/murdokus/tree/f3). La sincronización de esa rama es independiente del cierre de fase.

Abre el repositorio en la raíz. Usa una sesión nueva por rol o fase y entrega ID, autorización, rama, SHA, límites y criterios. Las skills locales viven en `.agents/skills/<nombre>/SKILL.md`. Elegir una skill no concede autorización.

| Invocación | Entrega |
| --- | --- |
| `$mdk-design` | Decisión funcional o narrativa para aprobación |
| `$mdk-tech` | Dependencias, contrato y criterios comprobables |
| `$mdk-dev` | Cambio acotado y pruebas reproducibles |
| `$mdk-qa` | Dictamen independiente sobre un SHA fijo |

Usa los comandos de [README](../README.md). Registra en [seguimiento](SEGUIMIENTO.md) entradas, cambios, evidencia, limitaciones, consumo observado, commit y dependencia siguiente. Guarda evidencias saneadas en `docs/qa/<fase>/<tarea>/`. Incluye entorno, versiones, SHA o base y estado, comandos, resultados esperados y reales, duración y artefactos. Añade semillas y versiones de contenido cuando proceda. Excluye secretos y registros privados.

Para cerrar fase, un revisor distinto fija expectativas antes de consultar conclusiones DEV y trabaja sin modificar la candidata. Aplica ESTRATEGIA_QA.md §§10–11. Solo APTO permite solicitar aceptación. NO APTO o INDETERMINADO bloquean el avance. Identifica por separado toda nueva candidata.

## Hoja de ruta vigente de F3

Antes de F4, aplicar el [plan operativo aprobado de reconciliación F3/F2-RET y diseño conceptual](PLAN_RECONCILIACION_F3.md) como suplemento al plan normativo. F3-R01 incorpora y verifica F2-RET; después se autorizan individualmente las tareas de reconciliación y diseño conceptual. No interpretar la planificación como permiso de ejecución. F3-QA se realiza sobre la nueva candidata tras ambas líneas y no sustituye la revisión visual del propietario. F4 sigue bloqueada hasta QA APTO, aceptación e integración autorizada.

La estrategia operativa Android se rige por [DEC-QA-001](qa/DEC-QA-001.md). Consultar el [protocolo complementario F3-QA](qa/F3/F3-QA/ANDROID_EMULATOR.md) y su [prompt](qa/F3/F3-QA/PROMPT_COMPLEMENTARIO.md).
