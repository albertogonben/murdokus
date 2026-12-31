# Validación DEV · MIS-001 v0.6

Rama local f4, base 1c824db. Candidata sellada con manifiesto SHA-256 `6A86D6797E546B73BCFA2CAD58090F92FE5A928EC93108841E4442302A919A76`. Mantiene la investigación sin cámaras, fotografías, grabaciones ni cinemáticas. Se conserva la solución privada de v0.5 y se actualizan sus fuentes y su sello para v0.6.

## Correcciones tras el dictamen de v0.5

| Hallazgo | Evidencia pública incorporada | Control DEV |
| --- | --- | --- |
| Intercambio entre el umbral y E4 | Marina ve la cinta al atravesar el vano. Hugo declara desde F6 que sigue la mano del portador hasta que éste deja el álbum en E4. Confirma que no se acercó nadie y que no cambió de mano. Distingue este trayecto de su reconocimiento posterior de Gabriel en el salón. | El compilador sólo vincula al portador con E4 al cotejar el cruce, el destino, la continuidad y la ausencia de contacto. Si se retira la continuidad o la afirmación de que no hubo traspaso, reaparece un segundo portador compatible con las demás posiciones. |
| Cruce inadvertido | Teresa declara qué entra y sale durante su turno. Ella y Hugo confirman que nadie cruzó en su relevo. Hugo declara una única salida en el suyo. Beatriz ve el vano desde D6 y confirma que nadie lo cruza hasta el auxilio. Marina conserva la observación del paso del comedor. | Las declaraciones excluyen cruces de forma positiva. En planta se comprobaron tres puntos del ancho del vano desde F6 y D6. Al retirar por separado la afirmación del primer turno, el relevo, el último turno o la cobertura del comedor reaparece una alternativa. El examen independiente deberá valorar la naturalidad de la vigilancia. |
| E02 y visibilidad de la cinta | Teresa entrega una nota doblada a quien atiende en A1. La persona la abre, lee la indicación de la cinta y la devuelve. La hoja no da el nombre. Gabriel niega que le entregaran una nota para distinguir los álbumes. | La deducción consiste en identificar quién recibió y leyó esa nota. Ver la cinta desde A3 no la sustituye. Al suprimir la declaración de lectura, ocupar A1 por sí solo no acredita que el invitado la leyera. |

La prueba de la copia en terraza termina al depositarse. La respuesta a las 20:47 al avisador sigue justificando por separado las posiciones de Beatriz y Nicolás en E05. El intento de intercambio de posiciones reaparece si se quita esa observación. El intervalo público del crimen, el impacto y la reacción de auxilio conservan los hechos de v0.5.

## Seis controles de omisión

| Corte | Deducción comprobada | Contraejemplo al omitir |
| --- | --- | --- |
| E01 | Identidad de quien recibe el encargo de recuperar el programa en H4. | Isabel puede ocupar H4 en lugar de Hugo. |
| E02 | Identidad de quien recibió y leyó la nota doblada de A1. | Gabriel puede ocupar A3 y pierde la atribución. Lo que otros vieran del álbum permanece abierto. |
| E03 | Acceso directo de Adrián al anuncio. | A2 lo sitúa fuera del salón. |
| E04 | Identidad de quien recoge el original. | Beatriz puede recogerlo en E4 y responder después desde ese pulsador. Se conservan las observaciones anónimas. |
| E05 | Visibilidad del gesto desde el puesto de Marina. | Desde G1 conserva vista a la cinta, sin campo de visión al gesto. Se mantiene la declaración de Teresa sobre la caída. |
| E06 | Visibilidad de la cara oeste de la pieza al documentar el hallazgo. | Desde F3, Marina se encuentra al lado opuesto de la marca. |

Los seis controles conservan las piezas externas aplicables, incluidas las nuevas declaraciones. Las cinco restricciones de movimiento siguen influyendo. Al quitar cualquiera de ellas por separado se obtienen varias posiciones.

## Resultado reproducido

La solución conjunta conserva 48 posiciones y una explicación criminal en el comprobador DEV. El cierre ordinario llega a las 54 observaciones sin acertijos. Pasaron 134 comprobaciones públicas de F4-T04 y 137 al añadir el cotejo privado, 267 de F4-T03 y 64 del visor, 81 de F4-T02 y 13 del visor, 617 de F3 y F2-RET 21/21. La puerta `--require-unique` devuelve código 0. Entorno Windows, Godot 4.8 estable, candidata manual sin semilla. Tiempo humano y consumo de créditos sin medición.

Para reproducir desde la raíz, usar `./tests/check.ps1 -Godot $g` con la ruta de Godot que figura en el índice. El cotejo privado se hace después de resolver con las pistas públicas. La corrección queda pendiente de nuevo contraste QA sobre v0.6. F5 no se ha iniciado.
