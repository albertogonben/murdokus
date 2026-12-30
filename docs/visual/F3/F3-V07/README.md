# F3-V07 · Despacho y selección de casos

[Abrir el mockup local](mockup.html) · [Evidencia de diseño](../../../qa/F3/F3-V07/README.md)

El despacho reúne la partida más reciente, los encargos y el perfil de carrera. La mesa y la carpeta de la cabecera son recursos CSS provisionales. Las acciones se identifican con botones. En PC, **Encargos** e **Historial** muestran la lista junto al detalle. En Android horizontal, el detalle ocupa el panel y **Volver** recupera la selección.

| Vista | Captura |
| --- | --- |
| Despacho y partida reciente | [PC · 1280×720](../../../../build/f3-v07-design/pc-despacho.png) · [Android horizontal · 960×450](../../../../build/f3-v07-design/android-despacho.png) |
| Selección de encargo | [Detalle Android](../../../../build/f3-v07-design/android-encargo.png) |
| Historial y datos de cierre | [Historial PC](../../../../build/f3-v07-design/pc-historial.png) |
| Estadísticas y recuperación | [Estadísticas EN](../../../../build/f3-v07-design/android-estadisticas.png) · [Error recuperable](../../../../build/f3-v07-design/android-error.png) |

## Recorrido de revisión

1. Pulsar **Continuar partida** para abrir el guardado más reciente. Desde **Partidas** se puede elegir otro. Cada uno muestra la misión, el estado, el tipo de guardado y su fecha. Dentro de la partida de muestra se puede guardar manualmente o releer la introducción.
2. Elegir **La carta de la estación** en **Encargos**. Revisar la ficha pública, seleccionar una dificultad y abrir partida. Tras la preparación se muestra la introducción con orientación opcional. **Niebla en el mirador** ilustra la disponibilidad ligada a reputación sin fijar un umbral de progresión.
3. En **Ajustes**, activar el fallo de muestra y volver a abrir un encargo. El primer intento ofrece volver o reintentar. El reintento crea un guardado adicional y conserva las partidas anteriores. Durante la preparación se puede cancelar.
4. En **Historial**, filtrar **Repeticiones** y abrir un cierre. Se pueden consultar la puntuación y la reputación registrada y volver a usar la semilla con la dificultad de esa partida. En **Estadísticas**, los dos casos nuevos producen una media de 66/100. El cierre repetido aparece en un recuento propio.
5. Cambiar a **Android horizontal**, alternar entre lista y detalle y volver al filtro activo. **EN** y **Texto ampliado** permiten ensayar la lectura.

## Propuesta y límites

Se propone destacar **Continuar partida** en el despacho y mantener **Encargos** en la navegación principal. Una lista de encargos como pantalla inicial daría más espacio al catálogo, pero añadiría un paso para retomar la investigación en curso. [ART-02](../../../design/DIRECCION_ARTISTICA_UX.md#art-02--despacho-y-navegación)

La reputación, los casos cerrados y las semillas son datos sintéticos. Los guardados y la recuperación se simulan en memoria. Los enlaces a V06 y V08 abren ejemplos independientes. La generación real, la persistencia, la progresión y la ergonomía en teléfono quedan para sus etapas de validación.
