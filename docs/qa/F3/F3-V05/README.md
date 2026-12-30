# F3-V05 · Evidencia de diseño conceptual

30/12/2026 · Rama `f3` y base `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4`. El propietario aprueba V04 y autoriza exclusivamente V05. Referencias [identidad V01](../../../visual/F3/F3-V01/README.md), [ART-04 y ART-07](../../../design/DIRECCION_ARTISTICA_UX.md), [reglas de interrogatorios](../../../design/REGLAS_FUNCIONALES.md#interrogatorios) y [fila V05](../../../PLAN_RECONCILIACION_F3.md#3-diseño-conceptual-temprano-línea-f3-v).

Esta entrada documenta la primera revisión del mockup con bustos geométricos. La [revisión posterior de retratos](RETRATOS.md) registra las dos ilustraciones conceptuales integradas y su regresión.

[Guía y capturas](../../../visual/F3/F3-V05/README.md) · [Mockup local](../../../visual/F3/F3-V05/mockup.html)

| Criterio | Resultado observado |
| --- | --- |
| Identidad y retratos | Beatriz Molina y Gabriel Torres, con sus roles aprobados. Dos estudios geométricos con cinco expresiones en un visor de revisión. Cambiar la expresión conserva la sesión, el historial y las opciones de la entrevista. |
| Sesión, temas y estrategias | Coste y límite visibles antes de iniciar. Dos temas iniciales y cuatro estrategias disponibles. Preparar una pregunta no consume intervención. Preguntar o presentar evidencia consume una. Tras agotar la sesión se puede iniciar otra. |
| Evidencia y procedencia | Un documento sintético disponible presenta fuente pública y añade al historial dos entradas diferenciadas, evidencia presentada y declaración atribuida. Aparece un tema contextual en la misma entrevista al presentar el documento. |
| Historial | Cita literal, resumen y nota del jugador tienen tipos diferenciados. El historial conserva estrategia y autor declarado. Las sesiones de los dos interlocutores se mantienen independientes al cambiar de vista. |
| PC y Android horizontal | PC muestra ficha, historial y opciones juntos. Android mantiene la ficha y alterna tres paneles. Pestañas, acción de preguntar y selector de interlocutor verificados a 48 px CSS en el muestrario. ES/EN conserva el contexto. |

Chrome 159.0.8154.113 en Windows. Revisión visual a 1280×720 y 960×450. Se ejecutaron 30 comprobaciones de DOM e interacción en cada formato sobre una copia instrumentada que reutiliza los archivos finales del mockup. Se verificó el retorno de foco desde el visor de retratos, la distinción de estados públicos y los límites de sesión. [Prueba local](../../../../build/f3-v05-design/check.html) · [Resultado PC](../../../../build/f3-v05-design/check-dom-pc.html) · [Resultado Android](../../../../build/f3-v05-design/check-dom-android.html)

Para repetir la inspección, abrir `mockup.html` y seguir el recorrido de la guía. Las capturas usan `view=pc` o `view=android`, con `session=active` para mostrar el estado de entrevista abierta. `panel=history`, `panel=questions` y `panel=evidence` seleccionan la pestaña en Android. `gallery=1` abre el visor. `node --check docs/visual/F3/F3-V05/mockup.js` verifica la sintaxis.

Una sesión de diseño, tiempo humano y consumo de créditos sin medición. La comprobación no mide la interpretación humana de las expresiones ni la ergonomía en un teléfono. Tampoco integra el motor de diálogo o la persistencia del juego. F3-V06 requiere autorización propia. [Seguimiento](../../../SEGUIMIENTO.md)
