# Trabajo con Codex

Abre el repositorio en la raíz. Usa una sesión nueva por rol o fase y entrega ID, autorización, rama, SHA, límites y criterios. Las skills locales viven en `.agents/skills/<nombre>/SKILL.md`. Elegir una skill no concede autorización.

| Invocación | Entrega |
| --- | --- |
| `$mdk-design` | Decisión funcional o narrativa para aprobación |
| `$mdk-tech` | Dependencias, contrato y criterios comprobables |
| `$mdk-dev` | Cambio acotado y pruebas reproducibles |
| `$mdk-qa` | Dictamen independiente sobre un SHA fijo |

Usa los comandos de [README](../README.md). Registra en [seguimiento](SEGUIMIENTO.md) entradas, cambios, evidencia, limitaciones, consumo observado, commit y dependencia siguiente. Guarda evidencias saneadas en `docs/qa/<fase>/<tarea>/`. Incluye entorno, versiones, SHA o base y estado, comandos, resultados esperados y reales, duración y artefactos. Añade semillas y versiones de contenido cuando proceda. Excluye secretos y registros privados.

Para cerrar fase, un revisor distinto fija expectativas antes de consultar conclusiones DEV y trabaja sin modificar la candidata. Aplica ESTRATEGIA_QA.md §§10–11. Solo APTO permite solicitar aceptación. NO APTO o INDETERMINADO bloquean el avance. Identifica por separado toda nueva candidata.
