# MIS-001 — Compatibilidad y generación

> Baseline oficial F2-RET · aprobada por el propietario el 30/12/2026 · revisión documental del 27/12/2026; se conserva la procedencia de las versiones originales. No autoriza F3.

**Versión:** 0.2 · F2-T04.1 · 25/12/2026  
**Estado:** diseño ratificado en retrospectiva; baseline oficial F2-RET aprobada el 30/12/2026. No implementado.

Trazabilidad: RF-GEN-001 a RF-GEN-012, RF-MIS-001 a RF-MIS-007, RF-ESP-008, RF-ESP-014, RF-VAL-001 a RF-VAL-003.

## Contrato
Víctima fija CH-001, un culpable entre CH-002–009, asesinato premeditado o impulsivo. No hay culpable permanente ni asociación obligatoria con lugar/método. Selección condicionada, no sorteo independiente de cartas. Personalidad influye en preferencias, no determina culpabilidad. La decisión anunciada debe existir y ser compatible con los conflictos generados.

| ID | Motivación candidata | Predicado mínimo propuesto |
|---|---|---|
| MOT-01 | Beneficio económico | Beneficio plausible y conocido |
| MOT-02 | Control empresarial | Influencia o sucesión en disputa |
| MOT-03 | Venganza | Agravio previo y vínculo causal |
| MOT-04 | Protección familiar | Persona protegida y amenaza percibida |
| MOT-05 | Encubrimiento | Secreto, implicación y riesgo de descubrimiento |
| MOT-06 | Traición personal | Confianza previa y ruptura conocida |
| MOT-07 | Supervivencia profesional | Riesgo profesional concreto |
| MOT-08 | Chantaje | Presión previa y consecuencias percibidas |
| MOT-09 | Conflicto sentimental | Relación afectiva pertinente |
| MOT-10 | Enfrentamiento impulsivo | Conflicto inmediato y escalada causal |

Predicados son propuestas de contenido, no combinaciones validadas. Para cada candidato: compatible si satisface requisitos, condicional si faltan hechos generables, excluido si contradice un hecho fijo o restricción absoluta. Ejemplos: Teresa/control empresarial requiere vínculo de influencia demostrado; Marina/encubrimiento requiere implicación concreta, no basta ser periodista; Hugo/venganza requiere agravio específico, no basta salida laboral. Ninguna profesión excluye automáticamente culpabilidad. No se fija matriz definitiva sin historia y prototipo. Métodos candidatos de ficción: envenenamiento, golpe, asfixia; catálogo y compatibilidad concretos pendientes F4/F2-T06, sin detalles operativos.

## Pipeline
1. Cargar versión, configuración, semilla, reparto y escenario.
2. Generar personalidad efectiva, relaciones, intereses, secretos y conflictos compatibles.
3. Seleccionar crimen y motivación principal, complementarias opcionales; construir cadena causal.
4. Resolver cronología y posiciones conjuntamente; retroceder si no encajan.
5. Derivar percepciones, recuerdos, testimonios y evidencias con procedencia.
6. Preparar cartas compatibles y rutas de descubrimiento.
7. Validar independientemente historia, unicidad espacial global y resolución criminal mediante información accesible, incluidas contradicciones.
8. Aceptar y congelar historia; si falla, reintentos limitados y alternativa validada compatible; si no existe, no iniciar caso inválido.

Misma semilla/configuración/versión reproduce historia inicial; historial solo selecciona nuevas semillas. Decisiones posteriores pueden variar investigación, nunca pasado. No se exige distribución uniforme. Calidad narrativa y diversidad se revisan también por humanos. No hay presupuesto máximo de acciones; validar ruta viable y protección frente a cartas/reacciones. Ninguna solución puede depender de conocer fiabilidad interna. Solver y generador separados; algoritmos detallados en F2-T06. No existe aún banco de alternativas validadas.

## Consolidación F2-T04.1 — decisiones aprobadas
Los estados históricos y las pruebas jugables son conceptos distintos (6–10 murdokus como referencia inicial revisable de MIS-001). Un estado puede tener murdoku, acertijos, ambos o investigación sin prueba independiente. El número de pruebas no es fijo. Los murdokus siguen siendo la mecánica principal de reconstrucción espacial; conservar sus reglas públicas y unicidad de las posiciones exigidas. Toda deducción criminal esencial debe ser demostrable mediante evidencias obtenibles, incluso cuando no se presente un tablero para un estado. No exigir reconstruir posiciones irrelevantes ocultas. Todos los tableros efectivamente incluidos deben estar accesibles y completos según reglas públicas antes de confirmar; los acertijos instrumentales no son una lista obligatoria de tareas: sus resultados esenciales deben ser alcanzables, y se admite veredicto parcial. Esta interpretación de cierre fue ratificada expresamente en F2-T04.1. No validar hipótesis criminales ni posiciones antes del veredicto. Los resultados instrumentales observables sí pueden confirmarse inmediatamente, sin certificar la veracidad de lo revelado. Catálogo y contratos en ACERTIJOS_DINAMICOS.md. Las pruebas no modifican el pasado.

MIS-001: candidatos instrumentales únicamente si existen artefactos y causas compatibles (contrato con versiones, plantilla de lectura, bloc con marcas). F4 definirá una historia manual sin fijar ahora culpable ni pruebas concretas. Validar acceso, resultado, coherencia, localización y ausencia de spoilers; probar ruta con hipótesis erróneas.


## Actualización por retrospectiva · 27/12/2026
OPT-001: aplicar precondiciones y filtros baratos de personalidad/contexto, compatibilidad causal, temporal y espacial; retroceder al nivel responsable. Registrar configuración, versiones, semilla, etapa y motivo de rechazo. No confundir agotamiento de presupuesto con imposibilidad; no sustituir la validación independiente. No desarrollar antes de F7 salvo contratos/prototipos ya previstos.
