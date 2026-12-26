# Murdokus

- Ejecuta solo la tarea autorizada. Identifica fase, alcance, exclusiones y criterio de aceptación. Detente al entregarla. La dependencia siguiente requiere autorización propia.
- Antes de editar revisa `git status -sb`, `git branch -vv` y la base. Conserva cambios ajenos, también los no rastreados. Trabaja en la rama de fase (`f3`, etc.). Limita cada commit a una tarea revisada.
- F2 aprobada reside en `docs/design/`. Aplica la precedencia de REVISION_F2.md y consulta solo las secciones necesarias. Ante conflicto sin resolver, detén la parte afectada y consulta al propietario. No cambies reglas, arquitectura, dependencias ni alcance por iniciativa propia.
- Sigue `docs/CODEX.md`. Registra evidencia reproducible y límites en `docs/SEGUIMIENTO.md`. Separa validación DEV de QA independiente por fase.
- Solo tras QA APTO y aceptación del propietario procede una Pull Request a `main`. Publicación, push, PR e integración requieren autorización. Integración manual del propietario.
