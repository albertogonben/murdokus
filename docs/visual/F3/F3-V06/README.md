# F3-V06 · Expediente y cronología

[Abrir el mockup local](mockup.html) · [Evidencia de diseño](../../../qa/F3/F3-V06/README.md)

El expediente de muestra de **El último brindis** reúne la lista de evidencias, su detalle y la cronología de lo que el jugador conoce o propone. En PC se pueden consultar la lista y la ficha a la vez. En Android horizontal, la lista o cronología ocupa toda la anchura y **Volver** recupera los filtros y la selección. Los dos formatos comparten anotaciones, favoritos y conexiones mientras la página sigue abierta.

| Vista | PC 1280×720 | Android horizontal 960×450 |
| --- | --- | --- |
| Expediente | [Lista y ficha documental](../../../../build/f3-v06-design/pc-expediente.png) | [Detalle de una declaración](../../../../build/f3-v06-design/android-detalle.png) |
| Cronología | [Horas y ficha en paralelo](../../../../build/f3-v06-design/pc-cronologia.png) | [Grupos temporales](../../../../build/f3-v06-design/android-cronologia.png) · [Vista EN](../../../../build/f3-v06-design/android-timeline-en.png) |

## Recorrido de revisión

1. Abrir **Expediente**. Buscar «entrega» o «delivery» y abrir la ficha del registro. Desplegar la comparación de copias para ver que 17:20 y 17:45 son valores inscritos en el mismo campo. La hora de entrega sigue sin establecerse en la cronología.
2. Abrir **Cronología**. Comparar el hecho observado a las 17:10 con los recuerdos y la hipótesis atribuidos a las 17:20. Los textos **Hora de inspección**, **Hora mencionada** y **Hora propuesta** permiten leer la diferencia junto a la etiqueta de tipo. La sección **Sin hora atribuida** reúne únicamente las fichas visibles que carecen de momento.
3. En **Filtros**, seleccionar a Gabriel Torres o un lugar, momento, tipo o estado de lectura. Abrir la declaración, guardar una nota y marcarla como favorita. Se puede añadir o quitar una relación manual y guardar una etiqueta que también se encuentra desde el buscador.
4. Cambiar a **Android horizontal** y volver de la ficha a la cronología. Comprobar el filtro activo y la nota al regresar. Cambiar a **EN** para revisar el mismo contenido y buscar en ambos idiomas.
5. Abrir el origen de una evidencia en otra pestaña. Los enlaces llevan al tablero, la sala, la mesa o el interrogatorio de muestra. La pestaña del expediente conserva el punto de partida.

## Decisiones para revisión

La cronología agrupa por hora atribuida y conserva tres tipos con texto y tratamiento visual propio. Agrupar por tipo en carriles separados facilitaría seguir solo testimonios o hipótesis, a costa de anchura en Android y más desplazamiento para comparar lo dicho sobre una misma hora. Se propone revisar los grupos comunes con el detalle a demanda en móvil. [ART-08 y ART-10](../../../design/DIRECCION_ARTISTICA_UX.md)

El material es sintético y toma como referencia las pantallas aprobadas de F3. El contraste de las copias ilustra una incompatibilidad de campos y las conexiones personales quedan en los apuntes. La integración con el expediente del juego, el comparador general, el guardado entre sesiones y la ergonomía en teléfono quedan para sus etapas de validación.
