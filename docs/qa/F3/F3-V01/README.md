# F3-V01 · Evidencia de diseño conceptual

30/12/2026 · Rama `f3` · base `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4`. R01 aprobada. El propietario aprueba la entrega DEV de R06 con la prueba física pendiente y autoriza exclusivamente F3-V01. [Fila F3-V01](../../../PLAN_RECONCILIACION_F3.md#3-diseño-conceptual-temprano-línea-f3-v)

| Criterio de revisión | Evidencia |
| --- | --- |
| Dirección editorial detectivesca | Propuesta de expediente contemporáneo al anochecer. Comparación de tinta y papel como superficies dominantes. Dos referencias gráficas originales construidas con tipografía y CSS. |
| Paleta y jerarquía | Seis tonos de ART-01, colores funcionales derivados y pares de contraste calculados sobre superficies planas. Escalas de títulos, lectura, acciones y metadatos. |
| Tipografía e iconos | Source Serif 4 y Source Sans 3 como familias propuestas. Diez muestras bilingües de estados y tipos de información. Separación de evidencia, declaración, hipótesis, completitud, conflicto público y ámbito privado. |
| PC y Android horizontal | Componentes tipográficos y controles de muestra en ambos contextos, orden de lectura, tamaños iniciales y objetivos de interacción. |

[Identidad y decisiones de diseño](../../../visual/F3/F3-V01/README.md) · [Muestrario](../../../visual/F3/F3-V01/muestrario.html) · [Captura PC](../../../../build/f3-v01-design/muestrario-pc.png) · [Captura compacta](../../../../build/f3-v01-design/muestrario-compacto.png)

## Comprobaciones

- Chrome 159.0.8154.113 en Windows. Revisión visual local de las capturas a 1280 y 960 px de ancho. Las dos referencias, las seis muestras de color y los diez estados se ven completos en las capturas de página. Georgia y Segoe UI son las fuentes de sustitución del equipo.
- Verificación de DOM en ventanas solicitadas de 1280×1740 y 960×450. `document.documentElement.clientWidth` y `scrollWidth` coincidieron en 1249 y 929 px respectivamente. Dos tarjetas tipográficas y diez muestras de estado en ambos casos. `getBoundingClientRect().height` devolvió 48 px CSS para la muestra de acción móvil.
- Cálculo de contraste a partir de los hexadecimales del muestrario. Convertir cada canal sRGB a lineal con el umbral 0,04045, calcular luminancia como `0.2126*R + 0.7152*G + 0.0722*B` y dividir `(L_mayor + 0.05) / (L_menor + 0.05)`. El menor de los pares aprobables para texto propuestos en el muestrario es papel sobre petróleo, 4,89:1. Latón sobre papel y petróleo sobre panel quedan para usos acompañados o decorativos.
- Verificación documental de enlaces, estado Git e integridad del manifiesto F2-RET. Una sesión de diseño, tiempo humano y consumo de créditos sin medición.

La revisión corresponde al concepto HTML con fuentes de sustitución. La legibilidad dentro del juego, el ajuste tipográfico con las fuentes propuestas y la ergonomía en teléfono requieren comprobación posterior. La entrega está pendiente de revisión del propietario. F3-V02 requiere autorización propia. [Seguimiento](../../../SEGUIMIENTO.md)
