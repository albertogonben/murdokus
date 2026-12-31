# Validación DEV · MIS-001 v0.7

Rama local `f4`, base `1c824db526e70702414b13d914c27f4095b32cc1`. Manifiesto SHA-256 `3c3d20c5e9f7b6de2c8dd2df743847377ea52f3e1c8a7d78eb58e1cab3cf65a1`, encadenado al sello de v0.6 `6a86d6797e546b73bcfa2cad58090f92fe5a928ec93108841e4442302a919a76`.

## Corrección de E06

El corte de las 20:48 fija la primera observación del objeto. Marina está dentro de la biblioteca y Teresa acaba de llegar al umbral por el lado del comedor, en G2. Teresa cruza enseguida y se queda al lado de Alejandro. El acta, los apuntes de comedor, el testimonio de Teresa y la pista de su puesto siguen ese orden. El comprobador añade al corte la posición exterior de Teresa y la zona interior de Marina que describe el acta y descarta la hipótesis de que Teresa ya está en F2. Esas restricciones se conservan al omitir E06.

El cotejo estructural de ambos sellos confirma que los cambios de contenido se limitan a ese instante y al versionado. Se conservaron las 48 posiciones, los cinco enlaces, la cronología criminal y las rutas de acceso a las pruebas.

## Resultados DEV

- Una proyección de 48 posiciones y una explicación criminal. `--require-unique` devolvió 0 con 138 controles públicos. El cotejo posterior comprobó las posiciones y la explicación contra la referencia privada y elevó el total a 141.
- Las seis omisiones recuperan una alternativa y cambian la deducción correspondiente. E06 conserva la diferencia de visual de Marina hacia la cara oeste del objeto.
- Regresión completa aprobada en 10,65 s. Pasaron 617 controles F3, 81 de F4-T02 y 13 de su visor, 267 de F4-T03 y 64 del expediente, y F2-RET 21/21. El control negativo de la suite devolvió el fallo esperado.

```powershell
$g = 'D:/Descargas/Godot_v4.8-stable_win64.exe/Godot_v4.8-stable_win64_console.exe'
./tests/check.ps1 -Godot $g
& $g --headless --script tests/unit/mis001_f4_t04_test.gd -- --require-unique
```

Windows y Godot `4.8.stable.official.6b1d9928d`. Caso manual sin semilla. Cotejo posterior en 0,55 s. Tiempo humano y consumo de créditos sin medición. La candidata queda pendiente de F4-T05. El trabajo se detuvo en F4-T04 DEV.
