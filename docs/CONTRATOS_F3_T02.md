# Contratos públicos de F3-T02

Subconjunto ejecutable de MODELO_DATOS §§1–3, 7 y 14 y ARQUITECTURA §§2, 5 y 9. Los JSON se guardan en UTF-8. El esquema de ambos documentos es `schema_version: 1`. Es independiente de la versión de misión, escenario o reglas públicas. El lector comprueba los datos que devuelve el parser JSON de Godot. Los registros del esquema admiten solo los campos declarados.

## Catálogo

El [catálogo de MIS-001](../content/missions/MIS-001/catalog.json) contiene la versión 0.2, los nombres aprobados y el contexto público, en español e inglés.

| Registro | Campos |
| --- | --- |
| Raíz | `schema_version`, `missions[]`, `characters[]`, `localization` |
| Misión | `id`, `version`, `title_key`, `synopsis_key`, `character_refs[]`, `victim_ref`, `suspect_refs[]` |
| Personaje | `id`, `name` |
| Localización | Objetos `es` y `en` con claves y textos literales. Cada título y sinopsis debe estar presente en ambos. |

Los ID y las versiones de contenido son cadenas no vacías en ASCII con letras, dígitos, punto, guion o guion bajo. Los ID son únicos dentro de cada colección y las referencias no se repiten en una misma lista. Víctima y sospechosos pertenecen al reparto. La víctima queda excluida de los sospechosos. La misión requiere al menos un sospechoso. El lector admite distintos repartos. La prueba del catálogo de MIS-001 comprueba sus ocho sospechosos.

## Fixture de tablero

[public_board.json](../tests/fixtures/public_board.json) es una entrada sintética de dos por dos casillas, con dos sospechosos y una casilla no transitable. Queda fuera de la exportación.

| Registro | Campos |
| --- | --- |
| Raíz | `schema_version`, `catalog` con el esquema anterior, `mission_id`, `scenario`, `state`, `board` |
| Escenario | `id`, `version`, `width`, `height`, `cells[]` |
| Casilla | `id`, `row`, `column`, `traversable`, `occupiable` |
| Estado | `id`, `ordinal`, `minute` |
| Tablero | `id`, `scenario_id`, `state_id`, `suspect_ids[]`, `public_rule_version` |

Las coordenadas son enteras desde cero, dentro del escenario y sin duplicados. Una casilla ocupable debe ser transitable. Los enteros públicos se acotan al rango no negativo de 32 bits con signo y las dimensiones deben ser positivas. El tablero referencia el escenario y el estado del fixture, usa la versión de reglas públicas `"1"` y contiene los sospechosos de la misión. La entrada carece de posiciones reales, asignaciones, secretos, soluciones y datos del crimen. Tampoco fija el plano de MIS-001.

## API y comprobación

`src/infrastructure/content/json_content_loader.gd` ofrece `load_catalog()` y `load_fixture(path)`. El resultado expone `ok()`, un catálogo o fixture al cargar, y `code` y `path` al rechazar. Ejemplos de códigos son `duplicate_id`, `unknown_ref`, `unexpected_field` y `unsupported_schema_version`. `invalid_json` incluye la línea del parser. Los contratos de dominio devuelven copias de los registros y se pueden consultar sin SceneTree. Las consultas de un identificador o texto ausente devuelven un diccionario o una cadena vacíos, respectivamente.

```powershell
& $g --headless --script tests/contract/public_content_test.gd
```

[README](../README.md) indica cómo definir `$g` y ejecutar todas las comprobaciones. F3-T03 amplía el fixture mediante el [contrato espacial](CONTRATOS_ESPACIALES.md). Las plantillas con parámetros y la definición completa de la misión quedan para sus tareas correspondientes.
