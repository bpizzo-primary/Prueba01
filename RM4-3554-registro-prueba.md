# Registro de Prueba QA — RM4-3554

- **Tarjeta Jira:** [RM4-3554](https://pmy.atlassian.net/browse/RM4-3554) — *AP5 - Revisión pantalla "Configuración General"* (Epic padre: `RM4-3485` *Mandatory Risk Controls*)
- **Fecha de ejecución:** 2026-12-04
- **Entorno / Pantalla:** `https://ap5.dev.acsa/Compensacion/MRCConfiguracionGeneral/v2` (*Risk Manager > Líneas de Crédito Bilaterales > Configuración General*)
- **Modalidad de prueba:** Solo lectura (`safe-read-only-testing`), con bloqueo de red para toda petición `POST`/`PUT`/`PATCH`/`DELETE` posterior al login (sin envío de guardado ni commits).
- **Resultado general:** **Aprobado con observaciones menores de UX**
- **Acciones realizadas en Jira:**
  - Comentario agregado con resultados y observaciones (ID `1088466`).
  - Estado actualizado a **En Testing** (transición `Start QA`, ID `81`).

---

## 1. Casos verificados

| # | Caso de prueba | Resultado | Detalle observado | Evidencia |
| --- | --- | --- | --- | --- |
| 1 | Carga inicial de pantalla | OK | Carga con **Comportamiento Permisivo con Límite** seleccionado, `Exposición General Predeterminada = 1,00` y botón **Guardar** deshabilitado (`disabled`). | [03_config_general_initial.png](evidencias/RM4-3554/03_config_general_initial.png) |
| 2 | Estructura tipo acordeón y selección única | OK | Los 3 bloques (*Comportamiento Restrictivo*, *Comportamiento Permisivo sin Límite*, *Comportamiento Permisivo con Límite*) se comportan de forma mutuamente excluyente; al seleccionar uno se expande su contenido y se colapsan los otros dos. | [04_restrictivo.png](evidencias/RM4-3554/04_restrictivo.png) |
| 3 | Opción **Comportamiento Restrictivo** | OK | Muestra el texto exacto solicitado en `RM4-3554` y limpia/deshabilita el campo de exposición general. Habilita **Guardar**. | [04_restrictivo.png](evidencias/RM4-3554/04_restrictivo.png) |
| 4 | Opción **Comportamiento Permisivo sin Límite** | OK | Redacción exacta según `RM4-3554` (*detalle menor de formato:* solo está en negrita `"No se aplicarán controles de exposición"`). Limpia/deshabilita el campo de exposición general y habilita **Guardar**. | [05_permisivo_sin_limite.png](evidencias/RM4-3554/05_permisivo_sin_limite.png) |
| 5 | Opción **Comportamiento Permisivo con Límite** | OK | Muestra el texto exacto solicitado en `RM4-3554` y habilita el campo obligatorio **Exposición General Predeterminada \*** (`txtMRCLimit`). | [09_permisivo_con_limite_valido.png](evidencias/RM4-3554/09_permisivo_con_limite_valido.png) |
| 6 | Validación campo vacío | OK | Al volver a *Permisivo con Límite* sin completar importe y presionar **Guardar**, bloquea el envío y muestra el banner `"Completá el importe de Exposición General Predeterminada."`. | [06_permisivo_con_limite_vacio_error.png](evidencias/RM4-3554/06_permisivo_con_limite_vacio_error.png) |
| 7 | Validación valor `0` | OK | Al perder foco marca el campo inválido (ícono `!` rojo) y al presionar **Guardar** bloquea el envío con `"La Exposición General Predeterminada debe ser mayor a cero."`. | [07_permisivo_con_limite_cero_error.png](evidencias/RM4-3554/07_permisivo_con_limite_cero_error.png) |
| 8 | Validación valor negativo (`-5`) | OK | Al perder foco marca el campo inválido (ícono `!` rojo) y al presionar **Guardar** bloquea el envío con `"La Exposición General Predeterminada debe ser mayor a cero."`. | [08_permisivo_con_limite_negativo_error.png](evidencias/RM4-3554/08_permisivo_con_limite_negativo_error.png) |
| 9 | Valor válido (`250000,50`) y restauración (`1`) | OK | Formatea como `250.000,50`, limpia validaciones y habilita **Guardar**. Al restaurar el valor original (`1`), **Guardar** vuelve a deshabilitarse. | [09_permisivo_con_limite_valido.png](evidencias/RM4-3554/09_permisivo_con_limite_valido.png) |
| 10 | Vista responsive móvil (`375×812`) | OK | Sin desbordes horizontales (`scrollWidth = 375`, `clientWidth = 375`), etiqueta e input apilados correctamente. | [10_mobile.png](evidencias/RM4-3554/10_mobile.png) |
| 11 | Estabilidad JS / Consola | OK | `0` errores de página (`pageErrors: []`). Ninguna petición a `/Compensacion/MRCConfiguracionGeneral/v2/Save` fue disparada. | — |

---

## 2. Textos verificados en pantalla

- **Comportamiento Restrictivo:**  
  `Comportamiento Restrictivo: Sólo podrán registrarse operaciones con contrapartes a las que previamente se le haya asignado línea de crédito. Además, se realizará la validación de límites para dicha contraparte.`
- **Comportamiento Permisivo sin Límite:**  
  `Comportamiento Permisivo sin Límite: No se aplicarán controles de exposición y las operaciones se procesarán sin validación de límites por contraparte ni de exposición general. El ALyC asume la total responsabilidad por los riesgos derivados de operar sin controles.`
- **Comportamiento Permisivo con Límite:**  
  `Comportamiento Permisivo con Límite: Se aplicarán controles de exposición aplicando a todas las contrapartes la validación de límites por exposición general, y, de contraparte, en caso que hayan sido definidos.`

---

## 3. Observaciones menores (no bloqueantes)

1. **Botón `Guardar` se actualiza solo en `ValueChanged` (al perder foco / Enter / flechas), no al tipear (`oninput`):** si se parte del valor original (`Guardar` deshabilitado) y el usuario tipea un valor nuevo o `0` y hace clic directo en `Guardar` sin salir antes del input, el botón continúa `disabled` hasta que ocurre el `blur`.
2. **Flechas del `SpinEdit` (`-`) permiten decrementar a `0` y negativos (`-1`):** el control no define un mínimo positivo en el spinner, aunque la validación bloquea el guardado.
3. **Diferencia entre precisión y formato visual (`decimalPlaces: 4` vs. `displayFormat: {0:n2}`):** valores como `0,001` pasan la validación (`> 0`), pero se muestran redondeados visualmente como `0,00`.
4. **Campo vacío sin ícono `!` inline:** al intentar guardar con el campo vacío se muestra el banner de error superior, pero no se marca el ícono `!` rojo junto al input (a diferencia de `0` o negativos).
