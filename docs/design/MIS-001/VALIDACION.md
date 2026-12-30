# MIS-001 — Validación y revisión de coherencia

> Baseline oficial F2-RET · aprobada por el propietario el 30/12/2026 · revisión documental del 27/12/2026; se conserva la procedencia de las versiones originales. No autoriza F3.

**Versión:** 0.2 · F2-T04.1 · 25/12/2026  
**Estado:** diseño ratificado en retrospectiva; baseline oficial F2-RET aprobada el 30/12/2026. No implementado.

Trazabilidad: RF-VAL-001 a RF-VAL-008 y reglas citadas por prueba. Estado de todas las pruebas de juego: pendientes, sin implementación.

| ID | Regla | Prueba y resultado esperado | Fase |
|---|---|---|---|
| VM-01 | RF-MIS-001–003 | Reparto, víctima fija, asesinato único y anclas correctas | F4/F7 |
| VM-02 | RF-MIS-004–005, RF-ESP-003 | Plano 9×9 válido; paredes entre celdas; ocho fichas obligatorias y víctima opcional con filas/columnas exclusivas | F3 |
| VM-03 | RF-ESP-004–008 | Distancias y transiciones justificadas; rechazar ruta imposible; presencia recíproca en misma habitación | F3/F4 |
| VM-04 | RF-TEM-002–004 | Separación estados/tableros; sin deducciones dependientes de estados ocultos | F4 |
| VM-05 | RF-ESP-013, RF-MIS-006 | No filtrar muerte mediante ficha, avisos o interfaz; retirada sin penalización | F5 |
| VM-06 | RF-ESP-014, RF-VAL-002 | Descartar segunda solución espacial y criminal usando evidencias accesibles | F3/F4 |
| VM-07 | RF-VAL-003, RF-TEM-008 | Ruta a todos los tableros con hipótesis erróneas | F5 |
| VM-08 | RF-TEM-005–007 | Acciones ilimitadas, sin prórroga ni cierre forzado | F5 |
| VM-09 | RF-PER-002–010 | Rangos, identidad, asimetría y conducta contextual | F6 |
| VM-10 | RF-SEC-001–004 | Cantidades, secretos preexistentes y rutas esenciales | F4/F7 |
| VM-11 | RF-SEC-005–009 | Cartas no repetidas, sin nuevos delitos ni eliminación de todas las rutas | F8 |
| VM-12 | RF-GEN-007–009 | Reproducibilidad, diversidad, prefiltrado seguro, caché versionada y fallo controlado | F7 |
| VM-13 | RF-ESP-010–012,017 | Hipótesis editables sin confirmación; ayudas solo con información descubierta | F5 |
| VM-14 | RF-VER | Veredicto parcial/sin acusación, respaldo automático, sin redacción ni selección probatoria obligatoria, exposición pública y verdad privada | F5/F8 |
| VM-15 | RF-TEM-009, RF-VAL-006 | Medir duración completa y satisfacción; 60 min orientativos, sin corte | F5/F10 |
| VM-16 | RF-VAL-007, RF-APP | Pruebas reales Windows/Android, guardado y ejecución offline | F5/F8/F10 |

## Revisión documental
INC-001: contador sin límite, acceso viable a tableros. INC-002: unicidad con evidencias accesibles. INC-003: generación conjunta narrativa/espacio. INC-004: proteger rutas esenciales. INC-005: conclusiones parciales. INC-006: exposición pública separada de verdad privada. INC-007: duración orientativa. INC-008: historial no altera semilla explícita. Los ocho documentos respetan estas decisiones.

## Pendientes y decisiones propuestas
| Asunto | Resolución prevista |
|---|---|
| Geometría 9×9 y topología | F3; no se ha demostrado factibilidad |
| Matriz de relaciones completa y calibración | F2-T05/T06 y F6 |
| Modelado del conteo aprobado de participación directa frente a conocimiento | F2-T05; propuesta en INTERESES_SECRETOS |
| Compatibilidades y métodos concretos | F4 y F7; predicados iniciales no validados |
| Solución manual y alternativas | F4/F7; no hay casos validados |
| Fórmulas de eficiencia, ayudas y evaluación | F2-T06 y pruebas |
| Semántica formal de pistas y fiabilidad | F2-T05/T06 |
| Desbloqueo, interfaz y confidencialidad | F2-T04/T07 y F5 |
| Arte y localización | F2-T07/F9 |

No se ha ejecutado solver, simulación ni prueba humana. Revisión documental no demuestra jugabilidad. F2-T03 puede aprobarse como expediente de diseño, no como historia terminada. Los nuevos IDs de contenido y predicados propuestos requieren ratificación o revisión posterior.

## Consolidación F2-T04.1 — decisiones aprobadas
Los estados históricos y las pruebas jugables son conceptos distintos (6–10 murdokus como referencia inicial revisable de MIS-001). Un estado puede tener murdoku, acertijos, ambos o investigación sin prueba independiente. El número de pruebas no es fijo. Los murdokus siguen siendo la mecánica principal de reconstrucción espacial; conservar sus reglas públicas y unicidad de las posiciones exigidas. Toda deducción criminal esencial debe ser demostrable mediante evidencias obtenibles, incluso cuando no se presente un tablero para un estado. No exigir reconstruir posiciones irrelevantes ocultas. Todos los tableros efectivamente incluidos deben estar accesibles y completos según reglas públicas antes de confirmar; los acertijos instrumentales no son una lista obligatoria de tareas: sus resultados esenciales deben ser alcanzables, y se admite veredicto parcial. Esta interpretación de cierre fue ratificada expresamente en F2-T04.1. No validar hipótesis criminales ni posiciones antes del veredicto. Los resultados instrumentales observables sí pueden confirmarse inmediatamente, sin certificar la veracidad de lo revelado. Catálogo y contratos en ACERTIJOS_DINAMICOS.md. Las pruebas no modifican el pasado.

MIS-001: candidatos instrumentales únicamente si existen artefactos y causas compatibles (contrato con versiones, plantilla de lectura, bloc con marcas). F4 definirá una historia manual sin fijar ahora culpable ni pruebas concretas. Validar acceso, resultado, coherencia, localización y ausencia de spoilers; probar ruta con hipótesis erróneas.


## Actualización por retrospectiva · 27/12/2026
Pruebas adicionales pendientes: acertijos resolubles digitalmente sin insumos físicos; carrera sin campos económicos; casos con evidencias descubiertas suficientes e insuficientes para iguales conclusiones.
