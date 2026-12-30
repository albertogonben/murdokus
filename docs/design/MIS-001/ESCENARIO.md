# MIS-001 — Finca Valdés

> Baseline oficial F2-RET · aprobada por el propietario el 30/12/2026 · revisión documental del 27/12/2026; se conserva la procedencia de las versiones originales. No autoriza F3.

**Versión:** 0.2 · F2-T04.1 · 25/12/2026  
**Estado:** diseño ratificado en retrospectiva; baseline oficial F2-RET aprobada el 30/12/2026. No implementado.

Trazabilidad: RF-MIS-004, RF-MIS-005, RF-ESP-001 a RF-ESP-017, RF-TEM-002 a RF-TEM-004.

Una planta, ocho zonas iniciales. Cuadrícula inicial 9×9 revisable. No existe aún plano geométrico aprobado; no confundir zonas con casillas.

| Zona | Función narrativa | Objetos/posiciones candidatos |
|---|---|---|
| Z01 Biblioteca | Lectura, documentos, conversaciones privadas | Estantería, sillón, ventana |
| Z02 Despacho | Negocios, asuntos confidenciales | Escritorio, archivador |
| Z03 Salón | Recepción y encuentros | Sofá, mesa auxiliar |
| Z04 Comedor | Cena y brindis | Mesa, aparador |
| Z05 Vestíbulo | Llegadas y tránsito | Entrada, perchero |
| Z06 Cocina | Actividades cotidianas | Encimera, acceso |
| Z07 Terraza | Conversaciones discretas | Mesa exterior, puerta |
| Z08 Jardín | Paseos y encuentros privados | Sendero, banco |

## Topología conceptual propuesta en F1
Conexiones bidireccionales candidatas: Z08–Z07, Z07–Z03, Z01–Z03, Z03–Z02, Z01–Z04, Z03–Z05, Z04–Z05, Z05–Z06. Entrada exterior por Z05. No son todavía aristas de casillas; validar posibilidad de materializarlas en el plano.

## Contrato espacial
Cada estado tiene ocho sospechosos, uno por casilla, fila y columna; varias personas por habitación. Alejandro dispone de ficha hipotética opcional, idéntica en todos los tableros: si se coloca, respeta exclusividad de casilla, fila y columna; puede retirarse sin penalización ni bloquear completitud. Su posición física real no debe generar avisos que revelen su estado. Paredes separan casillas por sus aristas sin ocupar posiciones; mobiliario incompatible puede bloquear posiciones; puertas y circunstancias variables solo visibles cuando proceda. Separar transitabilidad de posibilidad de permanecer en una casilla (propuesta técnica a confirmar). Movimiento ortogonal, distancia mínima por grafo transitable, recorrido real solo si documentado. Coincidir en habitación implica conocer recíprocamente la presencia; no implica observar actividades o detalles. Ninguna conversación implica adyacencia directa.

Catálogo: habitación, exclusión, objeto, actividad, ocupación, zona, posición fija, distancia exacta/mínima/máxima/rango, dirección, distancia relativa, acceso, transición y recorrido documentado. Distancia real recorrida no equivale a distancia mínima; no deducir mínimo entre extremos a partir de mínimo recorrido. Restricciones bidireccionales entre estados.

## Pendiente F3
Diseñar mapa candidato de 81 casillas, etiquetar zonas, puertas, obstáculos y posiciones funcionales; comprobar conectividad y existencia de ocho posiciones no conflictivas (emparejamiento filas-columnas). Verificar varias configuraciones y transiciones narrativamente justificadas, no solo una colocación válida. La antigua propuesta de 67 posiciones no constituye plano aprobado; revisar geometría con la nueva cuadrícula de 81 casillas. Si la topología no cabe, revisar plano o dimensiones con decisión registrada. No se afirma que exista aún una geometría válida.

## Consolidación F2-T04.1 — decisiones aprobadas
Los estados históricos y las pruebas jugables son conceptos distintos (6–10 murdokus como referencia inicial revisable de MIS-001). Un estado puede tener murdoku, acertijos, ambos o investigación sin prueba independiente. El número de pruebas no es fijo. Los murdokus siguen siendo la mecánica principal de reconstrucción espacial; conservar sus reglas públicas y unicidad de las posiciones exigidas. Toda deducción criminal esencial debe ser demostrable mediante evidencias obtenibles, incluso cuando no se presente un tablero para un estado. No exigir reconstruir posiciones irrelevantes ocultas. Todos los tableros efectivamente incluidos deben estar accesibles y completos según reglas públicas antes de confirmar; los acertijos instrumentales no son una lista obligatoria de tareas: sus resultados esenciales deben ser alcanzables, y se admite veredicto parcial. Esta interpretación de cierre fue ratificada expresamente en F2-T04.1. No validar hipótesis criminales ni posiciones antes del veredicto. Los resultados instrumentales observables sí pueden confirmarse inmediatamente, sin certificar la veracidad de lo revelado. Catálogo y contratos en ACERTIJOS_DINAMICOS.md. Las pruebas no modifican el pasado.

MIS-001: candidatos instrumentales únicamente si existen artefactos y causas compatibles (contrato con versiones, plantilla de lectura, bloc con marcas). F4 definirá una historia manual sin fijar ahora culpable ni pruebas concretas. Validar acceso, resultado, coherencia, localización y ausencia de spoilers; probar ruta con hipótesis erróneas.


## Actualización por retrospectiva · 27/12/2026
F3 debe comprobar que una ficha de víctima opcional puede representarse coherentemente sin filtrar su posición real, y que varias configuraciones legales de ocho sospechosos permiten hipótesis de víctima; no forzar movimientos arbitrarios.
