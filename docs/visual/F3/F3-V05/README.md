# F3-V05 · Interrogatorios y retratos

**Propuesta para revisión del propietario · F2-RET · 30/12/2026**

[Abrir el mockup](mockup.html) · [Beatriz en PC](../../../../build/f3-v05-portraits/pc-beatriz.png) · [Gabriel en PC](../../../../build/f3-v05-portraits/pc-gabriel.png) · [Beatriz en Android horizontal](../../../../build/f3-v05-portraits/android-beatriz.png) · [Gabriel en Android horizontal](../../../../build/f3-v05-portraits/android-gabriel.png) · [Visor de retratos](../../../../build/f3-v05-portraits/visor.png)

El mockup funciona localmente al abrir `mockup.html`. La barra alterna PC, Android horizontal y ES/EN. Usa dos interlocutores de MIS-001 con sus roles públicos aprobados, **Beatriz Molina**, directora financiera, y **Gabriel Torres**, cofundador. Las respuestas y los documentos son sintéticos. Se conservan en memoria durante la sesión de revisión. [Personajes de MIS-001](../../../design/MIS-001/PERSONAJES.md) · [Identidad aprobada en V01](../F3-V01/README.md)

## Composición para revisión

| Componente | PC · 1280×720 | Android horizontal · 960×450 |
| --- | --- | --- |
| Identidad y retrato | Panel izquierdo con busto, nombre, rol y selector de interlocutor. La ficha mantiene la identidad visible durante toda la entrevista. | Ficha compacta a la izquierda. Nombre y rol siguen visibles al alternar **Historial**, **Preguntar** y **Evidencia**. |
| Historial | Superficie de papel al centro, con cita atribuida y fuente. Las etiquetas **Resumen de entrevista**, **Evidencia presentada** y **Nota del jugador** separan sus tipos. | Una pestaña dedica el panel principal al historial y mantiene la ficha del interlocutor. La acción de preguntar o presentar lleva a este panel para leer la respuesta. |
| Pregunta y enfoque | Panel lateral con temas disponibles, cuatro estrategias y acción explícita. La selección de estrategia aparece en la entrada posterior del historial. | Controles de 48 px CSS en el mockup, con texto visible para tema y estrategia. El activo se distingue por formato y estado de selección. |
| Evidencia | Pestaña con el documento descubierto, procedencia y acción **Presentar evidencia**. | Pestaña equivalente junto a historial y preguntas. Conserva interlocutor, sesión y alcance de la evidencia presentada. |

Se recomienda combinar un retrato visible con un historial de lectura prioritaria en las dos plataformas. Convertir el retrato en cabecera de ancho completo daría mayor peso a la expresión, a costa de reducir el espacio de conversación en Android horizontal. La ficha compacta mantiene el contexto de la persona al pasar entre tareas. [ART-04, ART-07 y ART-10](../../../design/DIRECCION_ARTISTICA_UX.md)

## Estudios de retrato

Los retratos conceptuales de [Beatriz Molina](retratos/beatriz-molina.png) y [Gabriel Torres](retratos/gabriel-torres.png) son bustos semirrealistas de tres cuartos. Se diferencian por rasgos, edad y vestuario, y comparten la escala del rostro, un fondo de tinta y petróleo y luz lateral cálida. El encuadre del mockup adapta el mismo PNG a PC y Android horizontal.

El nombre y el rol acompañan a la imagen. **Ver expresiones** muestra el retrato base neutro junto a un esquema de cejas, ojos y boca para estudiar los cinco estados ratificados: neutral, cordial, preocupación, molestia y sorpresa. Cambiar el esquema conserva retrato, historial, intervenciones, temas y evidencias. La emoción carece de puntuación de veracidad o culpabilidad. La revisión de expresiones sobre la ilustración definitiva queda para producción. [ART-04](../../../design/DIRECCION_ARTISTICA_UX.md#art-04--personajes) · [RF-DLG-010](../../../design/REGLAS_FUNCIONALES.md#interrogatorios) · [Evidencia de retratos](../../../qa/F3/F3-V05/RETRATOS.md)

## Sesión, información y límites

- Antes de abrir una sesión se ve el coste de muestra de una acción y el límite de tres intervenciones. Cada pregunta o presentación consume una intervención de esa sesión. Al agotarlas, el mockup permite abrir otra y conserva el historial. Seleccionar tema, elegir enfoque, cambiar de pestaña o anotar no abre ni consume una sesión. Los números ilustran el contrato de sesión y quedan sujetos a configuración del juego. RF-DLG-005 y RF-TEM-005–006.
- **Cordial, Analítica, Empática y Confrontativa** son enfoques disponibles. El ejemplo registra la elección y devuelve respuestas sintéticas deterministas. La evaluación de personalidad, memoria, confianza y consecuencias corresponde a fases posteriores. RF-DLG-001–002 y RF-DLG-007–008.
- Presentar el **Registro de entrega** muestra su procedencia y añade una declaración atribuida en una entrada aparte. El ejemplo permite habilitar un tema vinculado a ese documento para ese interlocutor. El historial conserva también las notas del jugador con su propia etiqueta. RF-DLG-003 y RF-DLG-006, RF-PIS-001–002.
- La presencia, la actividad observada y lo que se declara son piezas distintas de información. En el ejemplo, recordar otras personas en el vestíbulo no determina sus movimientos. Ningún texto o retrato del mockup certifica una conclusión criminal. [RET-003](../../../design/RETROSPECTIVA_F2.md#3-decisiones-operativas-y-trazabilidad)

## Recorrido de revisión

1. Abrir la entrevista de Beatriz y leer el coste antes de iniciar. Elegir **Vestíbulo** y **Analítica**, hacer la pregunta y comprobar el historial atribuido y el contador de intervenciones.
2. Desde **Evidencia**, presentar la copia de recepción. Comprobar la procedencia y la declaración separada. Volver a **Preguntar** para ver el tema de registro ahora disponible.
3. Añadir una nota en **Historial** y comprobar que conserva su etiqueta. Agotar las intervenciones y abrir una sesión nueva. El historial de Beatriz se mantiene al visitar la muestra de Gabriel y regresar.
4. Abrir **Ver expresiones** y recorrer las cinco variantes del esquema junto al retrato base. Cerrar el visor y confirmar que historial y sesión se conservan. Alternar Android horizontal y EN para revisar nombre, rol, controles y lectura.

La entrega cubre la composición conceptual y un recorrido sintético. Las pruebas humanas de interpretación de expresiones, la ergonomía física y la integración del diálogo corresponden a sus etapas de validación. F3-V06, expediente y cronología, requiere autorización propia.
