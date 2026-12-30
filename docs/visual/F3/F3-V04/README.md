# F3-V04 · Mesa de investigación y acertijos

**Propuesta para revisión del propietario · F2-RET · 30/12/2026**

[Abrir el mockup](mockup.html)

La mesa conserva el lenguaje de V01: tinta para inventario y herramientas, papel para leer y petróleo para marcar capas o campos seleccionados. Los tres objetos tienen un ejemplo instrumental sintético, con controles de ratón, tacto y teclado. La barra del muestrario alterna PC, Android horizontal y ES/EN. El avance de cada instrumento se conserva en memoria al cambiar de objeto, idioma o formato durante la sesión. [Identidad aprobada](../F3-V01/README.md) · [Plan operativo](../../../PLAN_RECONCILIACION_F3.md#3-diseño-conceptual-temprano-línea-f3-v)

## Composición para revisión

| Componente | PC · 1280×720 | Android horizontal · 960×450 |
| --- | --- | --- |
| Inventario conocido | Columna izquierda, con nombre del soporte y estado de avance. Cambiar de objeto mantiene la sesión de los otros instrumentos. | Banda de tres objetos sobre el área de trabajo. Los nombres y estados siguen visibles sin depender de hover. |
| Área de trabajo | Superficie central para documento y máscara, dos versiones o bloc. Las capas de documento y la manipulación se mantienen dentro de la mesa. | El soporte queda junto a las herramientas en una vista horizontal. La comparación conserva dos versiones en paralelo y admite ampliación sincronizada. |
| Herramientas y resultado | Columna derecha con acción instrumental y lectura con procedencia. La pausa queda junto al soporte. | Panel de herramientas desplazable, con botones de 48 px CSS en el mockup. La pausa se mantiene junto al soporte y el panel desplaza la lectura a la vista al revelarse. |

Se recomienda conservar artefacto y herramientas simultáneos. Una pantalla de lectura completa daría más ancho al papel en Android, pero añadiría un paso al alternar manipulación y resultado. Puede servir como ampliación puntual para textos largos si conserva el artefacto y la selección.

El inventario usa nombres de objetos conocidos. En la muestra las herramientas están disponibles desde el inicio porque se está revisando su uso. En juego, la interfaz solo mostrará herramientas descubiertas cuando identificarlas forme parte del acertijo. Los artefactos, capas y resultados de esta muestra carecen de valor probatorio para MIS-001. [ART-06](../../../design/DIRECCION_ARTISTICA_UX.md#art-06--mesa-de-evidencias-y-acertijos) · [RET-004](../../../design/RETROSPECTIVA_F2.md#3-decisiones-operativas-y-trazabilidad)

## Manipulación y observaciones instrumentales

| Instrumento | Interacción y alternativa | Lectura, procedencia y reanudación |
| --- | --- | --- |
| AC-01 · Superposición | Desplazar una plantilla virtual para hacer coincidir las marcas y girarla 180°. Las flechas ofrecen la misma maniobra sin arrastrar. Dos tarjetas se pueden consultar por separado. | **Comprobar** muestra la lectura de la tarjeta y su fuente cuando posición y orientación coinciden. El desajuste conserva la manipulación. Cada tarjeta guarda su desplazamiento, giro y estado de lectura en la sesión. |
| AC-02 · Comparación | Dos versiones con campos equivalentes. Seleccionar un campo en cualquiera de las versiones marca el par. La ampliación al 125 % se aplica a ambas. | La comprobación reporta los dos cambios de valor y su procedencia documental. Los campos marcados y el zoom se conservan al volver. El mensaje de revisión se refiere a los valores comparables. |
| AC-05 · Presión | Sombreado virtual por cobertura en dos regiones. Arrastrar en el bloc o sombrear una región mediante su botón. El indicador expresa cobertura sin depender de fuerza ni de un gesto preciso. | Lectura automática al cubrir el umbral en las regiones requeridas. Los trazos parciales y el resultado se conservan al pausar y volver. El bloc es la fuente de la lectura. |

| Capturas | PC | Android horizontal |
| --- | --- | --- |
| Superposición | [Tarjetas de consulta](../../../../build/f3-v04-design/pc-overlay.png) | [Tarjetas de consulta](../../../../build/f3-v04-design/android-overlay.png) |
| Comparación | [Registro de entrega](../../../../build/f3-v04-design/pc-compare.png) | [Registro de entrega](../../../../build/f3-v04-design/android-compare.png) |
| Presión | [Bloc de notas](../../../../build/f3-v04-design/pc-impression.png) | [Bloc de notas](../../../../build/f3-v04-design/android-impression.png) |

El contenido revelado por la plantilla y la lectura del bloc aparecen en la interfaz solo después de comprobar el instrumento. En comparación, los valores entrantes son los de las dos versiones visibles y la lectura identifica sus diferencias observables. El texto y el estado visual describen el resultado instrumental, sin evaluar autoría, sinceridad ni culpabilidad. La pausa afecta a la sesión del objeto y permite dejarla y retomarla. [Acertijos dinámicos](../../../design/ACERTIJOS_DINAMICOS.md) · [RF-PIS-002](../../../design/REGLAS_FUNCIONALES.md#evidencias-y-conocimiento)

RET-004 conserva el veredicto accesible aunque se omita un acertijo. Los resultados pueden aportar evidencia esencial a una resolución correcta y las rutas deben verificarse en fases posteriores. El mockup usa una alineación discreta y una cobertura de demostración. La tolerancia, el encadenamiento, el almacenamiento de partida y la ergonomía dentro de Godot quedan sujetos a su validación correspondiente.

## Recorrido de revisión

1. Abrir **Tarjetas de consulta**, tarjeta A. Pulsar **Comprobar** para ver el aviso de desajuste. Desde la posición inicial, pulsar **Izquierda**, **Abajo** y **Girar 180°**. Comprobar la lectura. Cambiar a tarjeta B y observar su avance independiente.
2. Abrir **Registro de entrega**. Marcar **Hora de entrega** y **Zona de depósito** en cualquiera de las dos versiones. Ampliar, pausar, cambiar de objeto y volver. Reanudar y comprobar ambos cambios.
3. Abrir **Bloc de notas**. Sombrear parte de una región con el puntero. Pausar y volver desde el inventario. Completar las dos regiones con los botones y comprobar que la lectura aparece una vez alcanzada la cobertura.
4. Repetir la navegación en **Android horizontal** y cambiar a EN. La sesión debe conservar selección, orientación, zoom o sombreado según el instrumento.

La entrega cubre composición e interacción conceptual. La ergonomía táctil y la integración del juego requieren validación posterior. F3-V05, interrogatorios y retratos, requiere autorización propia.
