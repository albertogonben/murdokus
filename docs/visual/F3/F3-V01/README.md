# F3-V01 · Identidad visual de Murdokus

**Propuesta para revisión del propietario · F2-RET · 30/12/2026**

[Abrir el muestrario de paleta, tipo y estados](muestrario.html)

## Dirección editorial

**Un expediente contemporáneo leído al anochecer.** La investigación se enmarca en tinta azul grisácea y utiliza superficies de papel cálido para leer. Luz de lámpara y latón mate en interiores, azul petróleo y sombra fría hacia el exterior. Ilustración 2D semirrealista estilizada, con contornos legibles, materiales sobrios y grano leve en zonas libres de texto. El tono detectivesco se construye con encuadres, objetos y pausas, y el humor oscuro se reserva para los diálogos y detalles de la historia. [GDD §§1–3](../../../design/GDD.md) · [Dirección artística, ART-01](../../../design/DIRECCION_ARTISTICA_UX.md#art-01--identidad-visual)

La propuesta recomendada usa **tinta para operar y papel para leer**. Una variante con papel dominante reforzaría el carácter impreso y facilitaría la lectura prolongada, aunque haría más difícil diferenciar el documento del marco de interacción en pantallas compactas. Una variante de tinta dominante también para el contenido reduciría los cambios de luminancia y acentuaría el anochecer, a costa de perder la sensación material de expediente. Ambas sirven como referencia si las pruebas posteriores muestran problemas de fatiga o densidad.

### Referencias originales del sistema

| Referencia conceptual | Motivo reutilizable |
| --- | --- |
| **Registro de una visita** | Una hoja marfil pautada con margen de fecha, título serif y una anotación lateral. Una línea fría y una etiqueta distinguen lo registrado de lo anotado a mano. El muestrario usa texto ficticio sin valor deductivo. |
| **Umbral al anochecer** | Tres planos abstractos de un interior, un marco frío y una franja de luz cálida. La luz dirige la atención hacia el umbral. La escena permite probar la relación latón–petróleo sin depender de un retrato, un objeto de prueba o una composición de habitación. |

## Paleta y superficies

| Token | Valor | Función |
| --- | --- | --- |
| Tinta | `#202A30` | Marco global. También texto de acción sobre latón. |
| Panel | `#303D43` | Controles, listas y navegación sobre tinta. |
| Papel | `#F2E8D5` | Superficie de lectura y texto principal sobre superficies oscuras. |
| Texto carbón | `#302B25` | Texto, iconos y títulos de lectura sobre papel. |
| Latón | `#C2A36B` | Acción principal, selección y foco en superficies oscuras. Sobre papel se limita a filetes decorativos. |
| Petróleo | `#416A73` | Bloque seleccionado sobre papel o marca de evidencia con texto marfil. Sobre panel requiere un contorno distinguible y etiqueta. |
| Metadato claro / oscuro | `#C3CBC8` / `#5C5448` | Fecha, procedencia y texto secundario según superficie. |
| Línea clara / oscura | `#8C9798` / `#82735F` | Separadores funcionales y límites en panel o papel, respectivamente. |
| Conflicto claro / oscuro | `#E9A391` / `#7C3027` | Aviso de conflicto público o error recuperable en panel o papel, acompañado de explicación. |

Pares planos de referencia con contraste texto/fondo. Papel sobre tinta **12,04:1**, papel sobre panel **9,22:1**, carbón sobre papel **11,54:1**, tinta sobre latón **6,09:1**, papel sobre petróleo **4,89:1**. Los metadatos sobre panel y papel alcanzan **6,77:1** y **6,13:1**, respectivamente. Latón sobre papel da **1,98:1** y petróleo sobre panel **1,89:1**, de modo que esos encuentros no sostienen texto ni marcas funcionales por sí solos. Foco en latón sobre panel **4,67:1** y petróleo sobre papel **4,89:1**. Los fondos con textura y el render del juego requieren comprobaciones posteriores.

## Tipografía y jerarquía

- **Source Serif 4** para títulos editoriales y encabezados breves. Peso 600. La serif y el ritmo de página aportan la referencia clásica sin alterar la lectura de controles.
- **Source Sans 3** para lectura larga, botones, etiquetas, ayudas y cifras. Pesos 400 y 600. Usar cifras tabulares en cronología y comparaciones cuando la fuente seleccionada las exponga. Comprobar `¿¡ÑñüÁÉÓ`, el apóstrofo y la raya, así como `07:08 / 19:45` en la prueba de fuentes integrada.
- Las dos familias se proponen bajo OFL 1.1. El muestrario usa las fuentes locales si están disponibles y admite Georgia y Segoe UI como sustitutas en Windows. Las fuentes finales y sus licencias se incorporarán cuando se apruebe su uso. [Licencia de Source Serif](https://github.com/adobe-fonts/source-serif/blob/release/LICENSE.md) · [Licencia de Source Sans](https://github.com/adobe-fonts/source-sans/blob/release/LICENSE.md)

| Nivel | PC, medidas iniciales a 1280×720 | Android horizontal, medidas conceptuales |
| --- | --- | --- |
| Título de sección | 36 px / interlínea 42 | 28 sp / interlínea 34 |
| Subtítulo | 24 px / 30 | 22 sp / 28 |
| Lectura | 17 px / 26 | 16 sp / 24 |
| Acción y etiqueta | 16 px / 22, seminegrita | 16 sp / 22, seminegrita |
| Metadato secundario | 14 px / 20 | 14 sp / 20 |

Orden de lectura común: contexto conocido, título o tarea actual, información principal con procedencia, acción primaria, acciones secundarias y estado. Mantener alineación izquierda y permitir dos líneas para etiquetas largas en ES/EN. Las mayúsculas se reservan para etiquetas cortas. Evitar cursiva y peso fino en información que guíe una decisión.

## Iconos y estados públicos

Propuesta de pictogramas de trazo simple. Retícula visual de 24 unidades con trazo de 2 y contornos diferenciados incluso en escala de grises. La etiqueta acompaña a cada significado. El área interactiva incorpora el icono y su etiqueta. Ratón, teclado y tacto comparten la misma semántica. Los pictogramas del muestrario son muestras de vocabulario, previas al inventario gráfico definitivo.

| Estado o tipo | Marca propuesta | Texto funcional ES / EN | Regla |
| --- | --- | --- | --- |
| Evidencia descubierta | Hoja con esquina plegada, marca petróleo | Evidencia / Evidence | Mantener procedencia y fecha conocida cuando existan. RF-PIS-002 y RF-PIS-006. |
| Declaración | Comillas y marco abierto | Declaración / Statement | Mostrar autor o fuente pública. Una afirmación puede ser incompleta, errónea o falsa. RF-PIS-001. |
| Hipótesis | Rombo vacío, contorno discontinuo de contenedor | Hipótesis / Hypothesis | Edición del jugador. La marca tiene el mismo aspecto ante cualquier verdad compatible con los datos públicos. RF-ESP-012. |
| Selección / foco | Contorno continuo / anillo exterior separado | Seleccionado / Selected | La selección es un estado de control. El foco es visible de forma independiente. |
| Completitud del borrador | Indicador de fichas registradas y estado textual | Tablero completo / Board complete | Informa que se colocaron las fichas obligatorias conforme a las reglas públicas. Sin sello de acierto. RF-ESP-011. |
| Víctima opcional | Ficha con V, contorno propio y nombre | Víctima opcional / Optional victim | Conserva identidad y aspecto entre momentos. El estado se etiqueta como hipotético y admite viva, fallecida y desconocida. RF-ESP-013. |
| Conflicto público | Triángulo, texto y acento terracota | Fila ocupada / Row occupied | Indica la regla concreta infringida. RF-ESP-012. |
| Guardado o error | Disquete con texto / señal de aviso con texto | Avance guardado / Progress saved | Para error, indicar acción de recuperación disponible. La confirmación de guardado y la de evidencia instrumental tienen textos propios. ART-02 y ART-06. |
| Revelación privada | Marca de ámbito acompañada de encabezado | Revelación privada / Private reveal | Disponible solo tras confirmar. La acción irreversible tiene un texto explícito. RF-VER-004 y RF-VER-008. |

El mismo vocabulario se aplica a personas y documentos. La emoción se etiqueta cuando procede como emoción presente. El color, el encuadre y los adornos se mantienen independientes de sinceridad y culpabilidad. La comparación señala incompatibilidades públicas y no adjudica veracidad. [Reglas funcionales](../../../design/REGLAS_FUNCIONALES.md) · [Dirección artística, ART-04 y ART-07](../../../design/DIRECCION_ARTISTICA_UX.md)

## PC y Android horizontal

| Decisión | PC | Android horizontal |
| --- | --- | --- |
| Superficies | El marco oscuro puede sostener paneles simultáneos. Priorizar una sola superficie de lectura y acotar líneas a 55–75 caracteres como referencia. | Concentrar la lectura en la superficie activa. Cambiar entre paneles conservando la selección y permitir scroll localizado. Mantener un acceso visible al contexto. |
| Espaciado | Escala inicial de 4, 8, 12, 16, 24 y 32 px. La distancia más grande separa grupos con tareas distintas. | Escala equivalente en unidades lógicas, con margen adaptable y zonas seguras. Probar objetivos táctiles de 48 dp equivalentes y separación visible. |
| Operación | Texto con iconos, foco exterior, recorrido de teclado por orden de lectura, selección con ratón. Los tooltips complementan la etiqueta. | Etiquetas legibles sin hover, activación por toque y alternativa de selección a gestos de precisión. Evitar reducir los blancos táctiles al pasar a un modo compacto. |
| Revisión posterior | Comparar a 1280×720 y 1920×1080, con texto largo y ampliado. | Revisar en horizontal a 960×450 como referencia lógica del prototipo y en un teléfono físico antes de validar ergonomía. |

Las escalas y tokens son candidatos. Las superficies, tamaños, contraste e iconos se revisarán de nuevo sobre composiciones y dispositivos. El muestrario presenta componentes tipográficos y estados aislados. La composición del Murdoku 9×9 corresponde a V02 con autorización separada. El arte final corresponde a F9.
