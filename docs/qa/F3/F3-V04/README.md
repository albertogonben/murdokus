# F3-V04 · Evidencia de diseño conceptual

30/12/2026 · Rama `f3` y base `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4`. El propietario aprueba V03 y autoriza exclusivamente V04. Referencias [identidad V01](../../../visual/F3/F3-V01/README.md), [ART-06](../../../design/DIRECCION_ARTISTICA_UX.md#art-06--mesa-de-evidencias-y-acertijos), [acertijos dinámicos](../../../design/ACERTIJOS_DINAMICOS.md) y [fila V04](../../../PLAN_RECONCILIACION_F3.md#3-diseño-conceptual-temprano-línea-f3-v).

[Guía de revisión y seis capturas](../../../visual/F3/F3-V04/README.md) · [Mockup local](../../../visual/F3/F3-V04/mockup.html)

| Criterio | Resultado observado |
| --- | --- |
| Inventario y composición | Tres objetos disponibles, con estado de instrumento y navegación compartida. PC muestra inventario, soporte y herramientas. Android horizontal presenta inventario superior, soporte y herramientas. Capturas de los tres instrumentos en ambos formatos. |
| AC-01 superposición | La máscara desalineada mantiene la lectura pendiente. Los botones alinean y giran el primer soporte, y el arrastre simulado alinea el segundo con giro por botón. Los soportes mantienen estado independiente. |
| AC-02 comparación | Dos versiones con tres campos equivalentes. La selección se refleja en ambas y el zoom se conserva al volver. La selección incompleta mantiene la lectura pendiente. Las dos diferencias verificadas aparecen como cambios de valor con procedencia. |
| AC-05 presión | Se conserva una celda sombreada al pausar y volver. El botón de región reproduce el sombreado virtual. Con una sola región completa, la lectura queda pendiente. Al completar las dos aparece un resultado único. La cuadrícula demostrativa usa doce celdas por región y exige al menos once en cada una. |
| Lectura y retorno | Raíz visual sin las lecturas sintéticas antes de operar. Tras resolver, la lectura y la fuente se muestran juntas. Cambiar a Android horizontal o inglés conserva el progreso. |

Chrome 159.0.8154.113 en Windows. Revisión visual a 1280×720 y 960×450. Se trasladó la pausa a la cabecera del soporte y se concentraron los controles direccionales en Android para dejar más espacio a la lectura. Los controles de ejemplo verificados alcanzan 48 px CSS. Se comprobaron **23 aserciones en cada formato**, con eventos de puntero simulados para arrastre y sombreado y botones equivalentes. El primer sondeo de texto incluía sus propios literales sintéticos. Se corrigió para medir únicamente el DOM del mockup. La prueba de puntero posiciona el bloc en el área visible antes de enviar el gesto.

Para repetir la inspección, abrir `mockup.html` y seguir el recorrido de la guía. Las capturas usan los parámetros `view=pc` o `view=android` y `tool=overlay`, `tool=compare` o `tool=impression`. `node --check docs/visual/F3/F3-V04/mockup.js` verifica la sintaxis. [Prueba local](../../../../build/f3-v04-design/check.html) · [Resultado PC](../../../../build/f3-v04-design/check-dom-pc.html) · [Resultado Android](../../../../build/f3-v04-design/check-dom-android.html)

Una sesión de diseño, tiempo humano y consumo de créditos sin medición. La reanudación del mockup se limita a su sesión en memoria. La validación en teléfono real y la persistencia dentro del juego quedan fuera de esta comprobación conceptual. F3-V05 requiere autorización propia. [Seguimiento](../../../SEGUIMIENTO.md)
