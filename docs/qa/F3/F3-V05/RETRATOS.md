# F3-V05 · Revisión de retratos conceptuales

30/12/2026 · Rama `f3` y base `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4`. Autorización exclusiva para crear e integrar los retratos conceptuales de Beatriz Molina y Gabriel Torres en el mockup. La revisión conserva la especificación de retratos de ART-04 y el alcance de V05. [Mockup y capturas](../../../visual/F3/F3-V05/README.md)

## Archivos de la revisión

Generados con el modo integrado de ImageGen, una generación por personaje. Se copiaron los PNG originales sin modificación a la carpeta del mockup. Ambos miden 1254×1254 px. El recorte de presentación se aplica en CSS.

| Archivo | SHA-256 |
| --- | --- |
| [Beatriz Molina](../../../visual/F3/F3-V05/retratos/beatriz-molina.png) | `ea2c413bc57d4266c44cc4001440d720fa0495f2f9d43d6d35359cd2362235f3` |
| [Gabriel Torres](../../../visual/F3/F3-V05/retratos/gabriel-torres.png) | `632323a83449921c8bd21a8e2ee9e47034212d64762d8c85484f04970c1decec` |

El panel del interlocutor muestra su PNG y conserva nombre y rol en texto. El visor separa la imagen base neutra del esquema expresivo de cinco estados. Cambiar el esquema conserva la imagen, el historial y la sesión. Las variantes ilustradas quedan pendientes de producción.

## Validación

- Chrome 159 en Windows. Revisión visual de Beatriz y Gabriel a 1280×720 y 960×450, con cara y coronilla visibles y el nombre y rol junto a cada retrato. Se comprobó también el visor.
- 32 comprobaciones de navegador correctas por formato. Se comprobó la carga de Beatriz, la asignación del archivo de Gabriel al cambiar de interlocutor, el aislamiento de las cinco variantes del esquema y la regresión del recorrido de entrevista. Una comprobación independiente confirmó la decodificación del PNG de Gabriel a 1254×1254. [Resultado PC](../../../../build/f3-v05-portraits/check-dom-pc.html) · [Resultado Android](../../../../build/f3-v05-portraits/check-dom-android.html) · [Decodificación de Gabriel](../../../../build/f3-v05-portraits/check-dom-carga-gabriel.html)
- `node --check docs/visual/F3/F3-V05/mockup.js` correcto. La suite `tests/check.ps1` con Godot 4.8 estable terminó con 611 comprobaciones y `F2 OK (21)`. Una sesión DEV. Tiempo humano y consumo de créditos sin medición.
- Las capturas son de navegador en Windows. La ergonomía en teléfono y la interpretación de las expresiones ilustradas por jugadores quedan pendientes.

## Prompts finales

Cada solicitud concatenó el bloque común con el bloque del personaje, separado por un espacio.

**Bloque común**

> Use case: stylized-concept. A single original square portrait asset for Murdokus, a contemporary Spanish detective game with the restrained editorial feel of an illustrated mystery novel. Painterly semi-realistic digital gouache with accurate natural human anatomy, finely modeled lifelike features, controlled edges and subtle matte paper grain. A believable person with natural aging and asymmetry, not a photograph, not a vector or cartoon. Eye-level three-quarter bust, shoulders in slight three-quarter turn with gaze near the viewer, calm neutral listening expression. Frame from a full uncropped crown to mid chest, face centered, full head within the middle 78% of frame height so a 4:3 UI crop still shows the hairline, eyes and chin. Soft warm ivory light from upper left, restrained cool petrol fill at right, subdued plain ink-slate (#202A30) and dusty petrol background with a barely visible warm vignette. Premium editorial portrait, quiet dignity, clear face at small size. No props, background details, text, frame, logos or watermarks. The fictional sitter must not resemble a specific real person. No clues about the character's guilt or sincerity.

**Beatriz Molina**

> Sitter: Beatriz Molina, 47, a contemporary Spanish finance director. Distinct narrow oval face, clear defined cheekbones, shoulder-skimming dark brown bob tucked behind the nearer ear, dark hazel eyes, subtle age lines around the eyes, natural medium olive complexion, reserved attentive bearing. Tailored deep slate-blue blazer and matte cream blouse, small understated stud earring. Keep the rendering warm and human, without a fashion or glamour pose. Exactly one person and one portrait.

**Gabriel Torres**

> Sitter: Gabriel Torres, 64, a contemporary Spanish business co-founder. A broad mature face with a prominent straight nose and strong cheekbones, brushed-back silver-gray hair with a gentle side part and natural recession, deep-set brown eyes, clean shaven, natural warm olive complexion and visible age lines. Tailored dark warm charcoal jacket with pale open-collar shirt. Quiet composed bearing without menace or melodrama. Exactly one person and one portrait.

Revisión pendiente del propietario. F3-V06 requiere autorización propia. [Seguimiento](../../../SEGUIMIENTO.md)
