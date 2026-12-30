# F2-T10 — Informe de reconciliación documental
25/12/2026 · Candidata para aprobación del propietario

## Alcance
Se recuperó el ZIP F2-T04.1 con los ocho documentos MIS-001 y se seleccionaron las versiones posteriores de datos, motores, arte, QA y plan. Se conservaron los originales. Se contrastaron encabezados, reglas de cierre, secretos, puntuación, orientación, semillas, dependencias y puertas de calidad. No es una certificación exhaustiva de todas las combinaciones ni una revisión independiente ejecutada por QA.

## Hallazgos y resolución
| ID | Hallazgo | Resolución |
|---|---|---|
| R01 | Encabezados antiguos y ratificación de acertijos pendiente | Actualizar estado; secundarios opcionales para confirmar; todos los tableros incluidos completos según reglas públicas, sin comprobar acierto. |
| R02 | GDD y RF limitaban secretos sin distinguir conocimiento | OBS-003: máximo dos participaciones directas, conocimiento causal sin límite numérico. |
| R03 | Puntuación antigua 40/30/15/10/5 | MOT-08: 40/25/15/10/5/5; culpable 16, otros cuatro campos 6; ayudas máximo 5. |
| R04 | Orientación móvil pendiente | UXD-10: horizontal, ergonomía por validar. |
| R05 | Modelo de datos remite a decisiones futuras de T06 | Referenciar motores aprobados, conservar calibración pendiente. |
| R06 | Lotes 100 frente a 20/200/1000 | 100 exploratorio F7; 20 humo, 200 integración, 1000 candidata, sujetos a coste. No son garantías. |
| R07 | 42 unidades del plan | Recuento comprobado: 9+5+7+5+7+4+3+2=42; QA adicional. |
| R08 | Arte original pendiente | No bloquea F3; prototipos provisionales, arte definitivo F9. |

## Interpretación normativa
Las decisiones expresamente aprobadas posteriores prevalecen sobre frases históricas. GDD y RF gobiernan jugabilidad; MIS-001 concreta configuración; arquitectura y modelo gobiernan contratos; motores concreta parámetros provisionales; UX, QA y plan gobiernan sus respectivos ámbitos. Ante conflicto no resuelto, detener tarea afectada y consultar al propietario; no inventar una regla. Los ejemplos no son fixtures válidos. El texto histórico de pendientes puede conservarse como trazabilidad, no como autorización de trabajo.

## Pendientes legítimos
F3: versión menor Godot, contratos ejecutables, plano candidato y viabilidad de 8×8, solver, tres acertijos, pruebas táctiles y persistencia parcial. F4: historia concreta y prueba criminal independiente. F5: jugabilidad, dificultad, duración y puntuación calibradas. F6: simulación. F7: PRNG, presupuestos, diversidad y tasas medidas (contrato determinista requerido desde que se utilice). F8: dispositivo mínimo y rendimiento. F9: activos, licencias y audio. F10: nombre comercial, precio final, requisitos de tiendas y aceptación. No hay fechas ni presupuesto comprometidos.

## Puerta de cierre
Documentación candidata preparada. Aceptación del propietario pendiente. No se ha creado repositorio, implementado código, ejecutado pruebas de juego ni generado imágenes. Tras aprobación, F2 podrá cerrarse; F3-T01 requiere autorización explícita separada.


## Actualización por retrospectiva · 27/12/2026
Documento histórico de reconciliación F2-T10 (25/12/2026). El propietario aprobó R01–R08, paquete y cierre de F2, manteniendo F3 pendiente. Las referencias a tamaño anterior y estado candidato son históricas, no instrucciones vigentes. Aplicar RETROSPECTIVA_F2.md y versiones reconciliadas actuales.
