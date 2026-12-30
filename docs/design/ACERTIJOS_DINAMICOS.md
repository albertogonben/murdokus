# Acertijos dinámicos — F2-T04.1

> Baseline oficial F2-RET · aprobada por el propietario el 30/12/2026 · revisión documental del 27/12/2026; se conserva la procedencia de las versiones originales. No autoriza F3.
Versión 0.1 · 25/12/2026 · doce decisiones aprobadas; especificación técnica pendiente de validación.

## Decisiones
1. Murdoku principal para reconstrucción espacial.
2. Acertijos interactivos inspirados en EXIT, originales.
3. Componentes reutilizables y plantillas parametrizables.
4. Historia antes de selección de pruebas.
5. Sin cantidad fija por misión.
6. Encadenamiento con murdokus e interrogatorios.
7. Confirmación inmediata solo instrumental.
8. Validación de dependencias y rutas esenciales.
9. Veinte candidatos ampliables.
10. Primeros prototipos: superposición, comparación y revelación.
11. Local, táctil y con ratón; íntegramente digital. Ningún acertijo exige papel, impresión, tijeras, lápiz ni otro insumo físico.
12. Justificación narrativa obligatoria.

## Catálogo
| ID | Mecánica | Parámetros / condición narrativa | Prioridad |
|---|---|---|---|
| AC-01 | Superposición | soporte, máscara, orientación, marcas; plantilla creada por razón histórica | P1 |
| AC-02 | Comparación | versiones, campos, diferencias; cambios documentados | P1 |
| AC-03 | Fragmentos | cortes, piezas, texto; documento roto | P2 |
| AC-04 | Escritura invisible | capa, filtro, herramienta; anotación oculta justificada | P1 |
| AC-05 | Presión | marcas, región, texto; bloc utilizado | P1 |
| AC-06 | Cruce de registros | filas, claves, fechas; registros existentes | P1 |
| AC-07 | Planos | marcas, referencias, coordenadas; plano existente | P2 |
| AC-08 | Mensajes ocultos | texto, selección, clave; comunicación discreta | P2 |
| AC-09 | Fotografías | capas, objetos, hora; fotografía históricamente posible | P2 |
| AC-10 | Combinación | código, pistas, objeto; mecanismo existente | P2 |
| AC-11 | Reflejo | orientación, texto; soporte invertido justificado | P2 |
| AC-12 | Disco | símbolos, alineación, clave; sistema de comunicación | P3 |
| AC-13 | Plegado | ejes, marcas, orden; documento preparado | P3 |
| AC-14 | Foto fragmentada | piezas, imagen; fotografía dañada | P2 |
| AC-15 | Orden de páginas | fechas, referencias; diario desordenado | P2 |
| AC-16 | Firmas y sellos | muestras, rasgos; documentos comparables | P2 |
| AC-17 | Filtros | capas, canales, herramienta; impresión compatible | P2 |
| AC-18 | Recorridos | grafo, restricciones, registros; desplazamiento histórico | P2 |
| AC-19 | Correspondencia | remitentes, destinatarios, mensajes; comunicaciones existentes | P2 |
| AC-20 | Encadenamiento | dependencias AND/OR; resultados causales | P1 infraestructura |

P1 no implica compromiso de implementar todos en MVP. AC-20 es infraestructura, no prueba autónoma. Variabilidad de contenido, configuración, descubrimiento y encadenamiento; medir repetición de mecanismos, no solo textos.

## Contratos de prototipo F3
- AC-01: generar documento y máscara desde mensaje localizado, con marcas de alineación; comprobar que ventanas revelan exactamente el contenido previsto, tolerancia y orientación, y que combinaciones incorrectas no producen otra lectura válida. No mostrar mensaje por adelantado. Probar dos soportes y dos idiomas.
- AC-02: generar dos versiones desde hechos documentados; diferencias relevantes y distractores explícitos. Selección de campos sin confirmación de interpretación criminal; distinguir observación objetiva de autoría inferida. Probar cambios de orden y longitud.
- AC-05: generar marcas desde anotación histórica; revelar mediante cobertura de región, no fuerza ni precisión del gesto. Alternativa accesible de selección. Probar restauración parcial y resultado único. AC-04 reutiliza revelación con herramienta diferente.

## Dependencias y validación
Cada instancia tiene entradas, condiciones, acciones, resultado observable y evidencias producidas. Ejemplo hipotético: entrevista → acceso a bloc → revelar referencia → obtener plantilla → superponer documento → evidencia para murdoku. No fija historia MIS-001. El resultado instrumental puede ser inmediato; una declaración recuperada puede ser falsa. No bloquear una prueba esencial por exigir un murdoku correcto en secreto. Las hipótesis pueden orientar búsquedas, pero debe existir ruta viable sin confirmación oculta. Rechazar ciclos sin entrada, parámetros incompatibles, contenido ilegible, ausencia de pistas de uso y efectos que eliminen todas las rutas esenciales. Probar acciones repetidas, guardado, restauración, cartas y acceso con hipótesis erróneas. La unicidad instrumental admite acciones equivalentes; no exigir una secuencia exacta de gestos.

## Pendientes
Ratificar interpretación de cierre de veredicto; pesos de evaluación, cantidad y dificultad por misión, costes de acciones instrumentales (manipulación interna gratuita como propuesta), política de ayudas y accesibilidad concreta. F3 debe demostrar viabilidad de tres prototipos; F7 debe demostrar generación conjunta. No hay código ni pruebas ejecutadas.


## Actualización por retrospectiva · 27/12/2026
Ratificación opción B: acertijos pueden aportar evidencia imprescindible para resolver correctamente, pero no son condición de confirmación del veredicto. Manipulación virtual, tolerancias y alternativa accesible cuando proceda. No introducir dependencia de hardware físico ajeno al dispositivo.
