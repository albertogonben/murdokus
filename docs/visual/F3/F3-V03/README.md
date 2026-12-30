# F3-V03 · Plano y exploración de Finca Valdés

**Propuesta para revisión del propietario · F2-RET · 30/12/2026**

[Abrir el mockup](mockup.html) · [PC](../../../../build/f3-v03-design/finca-pc.png) · [Android horizontal, plano](../../../../build/f3-v03-design/finca-android-plano.png) · [Android horizontal, estancia](../../../../build/f3-v03-design/finca-android-estancia.png)

El mockup funciona localmente al abrir `mockup.html`. La barra de revisión cambia entre PC y Android horizontal y entre ES y EN. Presenta el plano cenital y una vista ambiental por cada una de las ocho zonas de la finca. Las vistas ambientales se construyen con formas y color del sistema V01 y sirven como marcadores sustituibles para revisión. [Identidad aprobada](../F3-V01/README.md) · [Tablero de reconstrucción aprobado](../F3-V02/README.md)

## Composición para revisión

| Componente | PC · 1280×720 | Android horizontal · 960×450 |
| --- | --- | --- |
| Plano y navegación | Plano al norte y selector alternativo de habitaciones en el panel izquierdo. Seleccionar una estancia actualiza la vista ambiental a la derecha y el estado del plano. | **Plano** combina la cuadrícula con una lista de ocho estancias. Seleccionar una estancia desde cualquiera de las dos superficies muestra **Estancia**. El botón **Plano** recupera la ubicación seleccionada. |
| Vista ambiental | Vista a la altura de los ojos, con puntos numerados sobre mobiliario y lista equivalente al lado. El encabezado mantiene el mismo nombre e ID de zona del plano. | Ambiente y lista ocupan dos columnas. Los puntos, las entradas de lista y la acción **Inspeccionar** usan objetivos de 48 px CSS en el mockup. El listado y el detalle admiten desplazamiento localizado. |
| Inspección | Seleccionar un número o su entrada actualiza el mismo punto. **Inspeccionar** abre una observación ambiental de muestra. Las conexiones directas están al pie. | Misma selección y acción explícita. Los objetos son accesos visibles por nombre desde la lista, de modo que tocar su posición exacta en la escena sea opcional. |

Se recomienda mantener las dos superficies simultáneas en PC y alternarlas en Android horizontal. Forzar el plano y la estancia en la misma vista compacta reduciría el mapa y la lista de puntos. El botón **Plano** y el resaltado de la estancia permiten recuperar el contexto con un toque. Las conexiones directas sirven para visitar una estancia contigua y la lista del plano permite seleccionar cualquier estancia pública del mockup. [ART-03 y ART-10](../../../design/DIRECCION_ARTISTICA_UX.md)

## Geometría y contenido público

- El plano conserva la cuadrícula **9×9**, ocho zonas, 25 límites de pared y ocho puertas de R03. El norte está arriba y las coordenadas coinciden con el Murdoku. La entrada exterior sigue en I5, los obstáculos en B2 y H8 y la casilla de solo paso en E5. Cada atajo de **Conexiones directas** corresponde a una puerta pública. [Geometría R03](../../../qa/F3/F3-R03/README.md)
- El plano ubica espacios y comunica sus accesos. Su indicador señala la estancia que está consultando el jugador, sin representar ninguna posición histórica. Los anclajes visuales de los objetos en perspectiva sirven para la interacción y carecen de equivalencia de coordenadas en la cuadrícula. La asignación narrativa de objetos y evidencias se concreta en sus fases correspondientes. RF-ESP-001 y RF-MIS-004.
- Las ocho vistas ambientales tienen dos puntos de inspección de muestra.

| Estancia | Puntos equivalentes en escena y lista |
| --- | --- |
| Biblioteca | Estantería y sillón |
| Despacho | Escritorio y archivador |
| Salón | Sofá y mesa auxiliar |
| Comedor | Mesa y aparador |
| Vestíbulo | Entrada y perchero |
| Cocina | Encimera y acceso interior |
| Terraza | Mesa exterior y barandilla |
| Jardín | Sendero y banco |

Las observaciones de muestra describen solo mobiliario o accesos públicos. El fondo está separado de las marcas y de la acción de inspección. Seleccionar una habitación o un punto representa navegación y preparación. **Inspeccionar** señala la acción investigadora que, al integrarse en el juego, mostrará su coste vigente y generará únicamente el resultado para el que existan acceso y procedencia. RF-TEM-005–006 y RF-PIS-002/006. [Reglas funcionales](../../../design/REGLAS_FUNCIONALES.md)

## Recorrido de revisión

1. Abrir **Biblioteca** en el plano. Seleccionar el punto **2** sobre el sillón y comprobar que la lista resalta **Sillón**. Elegir **Estantería** en la lista y comprobar que el marcador **1** se activa.
2. Pulsar **Inspeccionar · Estantería**. Comprobar que se muestra una observación ambiental de muestra. Abrir **Salón** por conexiones directas y regresar a **Biblioteca** desde el plano.
3. En Android horizontal, abrir **Plano**, elegir **Vestíbulo** en la lista y comprobar que **Estancia** ofrece **Entrada** y **Perchero**. Volver a **Plano** y comprobar el resaltado. Cambiar a EN y recorrer otra conexión.

El mockup cubre composición y navegación conceptual. Ergonomía y accesibilidad dentro del juego requieren validación posterior. F3-V04, mesa de investigación y acertijos, requiere autorización propia.
