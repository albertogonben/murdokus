# MIS-001 — Personajes

> Baseline oficial F2-RET · aprobada por el propietario el 30/12/2026 · revisión documental del 27/12/2026; se conserva la procedencia de las versiones originales. No autoriza F3.

**Versión:** 0.2 · F2-T04.1 · 25/12/2026  
**Estado:** diseño ratificado en retrospectiva; baseline oficial F2-RET aprobada el 30/12/2026. No implementado.

Trazabilidad: RF-MIS-003, RF-MIS-007, RF-PER-001 a RF-PER-011, RF-DLG.

| Personaje | Edad | Identidad y perfil base |
|---|---:|---|
| Alejandro Valdés | 66 | Fundador y presidente; autoritario, inteligente, exigente y orgulloso. Víctima. |
| Adrián Valdés | 36 | Hijo y director comercial; ambicioso, competitivo e impulsivo. |
| Beatriz Molina | 47 | Directora financiera; metódica, reservada y precisa. |
| Gabriel Torres | 64 | Cofundador; orgulloso, calculador y resentido por falta de reconocimiento. |
| Marina Ríos | 33 | Periodista económica; observadora, independiente y curiosa. |
| Teresa Valdés | 61 | Esposa; diplomática, protectora y discreta. |
| Hugo Serrano | 44 | Antiguo responsable de operaciones; directo, desconfiado e impulsivo. |
| Isabel Fuentes | 42 | Abogada; prudente, analítica y responsable. |
| Nicolás Romero | 57 | Empresario y amigo familiar; sociable, persuasivo y adaptable. |



Tres capas: identidad permanente, contexto de misión y estado dinámico. Doce atributos de personalidad 0–100: ambición, honestidad, prudencia, sociabilidad, observación, memoria, inteligencia, lealtad, empatía, autocontrol, persuasión y curiosidad. Valores efectivos generados al inicio, margen máximo por defecto ±25 respecto a la base, acotado a 0–100; márgenes menores configurables y preferencia por valores próximos a la base. Permanecen estables durante la partida. Emociones, confianza y objetivos sí evolucionan. No existe atributo de culpabilidad.

| Personaje | Amb | Hon | Pru | Soc | Obs | Mem | Int | Lea | Emp | Aut | Per | Cur |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Alejandro |95|55|80|65|80|85|90|65|40|80|90|60|
| Adrián |90|60|35|75|45|60|70|65|50|35|65|65|
| Beatriz |65|80|95|30|90|85|90|70|55|85|55|65|
| Gabriel |85|45|85|50|80|85|85|55|40|85|80|70|
| Marina |70|80|60|75|95|90|85|65|75|75|80|95|
| Teresa |35|75|80|70|80|80|75|95|90|85|85|55|
| Hugo |60|75|25|40|55|65|70|70|55|25|45|60|
| Isabel |65|90|95|45|90|90|95|85|65|95|75|65|
| Nicolás |60|50|55|95|65|55|75|60|80|70|95|80|

Valores base de referencia pendientes de calibración. Relaciones dirigidas y asimétricas: afecto e interés compartido (-100 a 100); confianza, respeto, dependencia, rivalidad y miedo (0–100). Vínculos estructurales y pasado compartido fijos; estado inicial variable dentro de rangos coherentes y evolución causal posterior. Relaciones públicas, privadas, secretas o aparentes, descubiertas progresivamente; números ocultos al jugador. La personalidad influye transversalmente en decisiones, movimientos, percepción, memoria, declaraciones y desenlace. Utility AI, reglas y variabilidad controlada como enfoque técnico inicial; sin omnisciencia ni acciones incompatibles simultáneas. Los fallecidos no actúan.

## Identificadores y contexto ampliado
| ID | Personaje | Historia y conducta de referencia (no guion obligatorio) |
|---|---|---|
| CH-001 | Alejandro | Origen humilde, construyó la empresa; dificultad para delegar. |
| CH-002 | Adrián | Busca aprobación paterna y demostrar competencia; puede cambiar planes. |
| CH-003 | Beatriz | 18 años en la empresa; atención a tiempos y detalles, declaraciones selectivas. |
| CH-004 | Gabriel | Cofundador que siente insuficiente reconocimiento; paciente y selectivo. |
| CH-005 | Marina | Invitada para reportaje; recuerda conversaciones y protege fuentes. |
| CH-006 | Teresa | Junto a Alejandro desde antes de la empresa; sin cargo ejecutivo, conoce conflictos familiares. |
| CH-007 | Hugo | Salió de operaciones hace dos años tras conflicto; invitado inesperado. |
| CH-008 | Isabel | Asesora asuntos corporativos y privados; distingue hechos e interpretaciones. |
| CH-009 | Nicolás | Amigo familiar desde hace décadas; sociable, puede mezclar rumores y observaciones. |

Los identificadores CH son nuevos identificadores de contenido, no reglas RF. La víctima conserva perfil para la simulación anterior a su muerte. No se fijan culpabilidad, secretos ni declaraciones. Los perfiles no certifican veracidad. Estado dinámico: estrés, miedo, ira, tristeza, seguridad, satisfacción, confianza, sospechas y objetivos; fórmulas pendientes. Las estrategias cordial, analítica, empática y confrontativa tienen efectos contextuales, no respuestas fijas por personaje. Retratos originales y variantes emocionales pendientes de F2-T07.
