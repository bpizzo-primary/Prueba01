# api/interesabierto/getinteresabiertodetalle

- **Carpeta:** `Dashboard / Interés Abierto`
- **Método:** `GET`
- **URL:** `{{IP-Environment}}/api/interesabierto/getinteresabiertodetalle?EntidadBursatilID=1&FinalidadID=2`

## Query Params

| Parámetro | Valor | Estado |
| :--- | :--- | :--- |
| `EntidadBursatilID` | `1` | Activo |
| `GrupoEscenarioId` | `6` | Deshabilitado |
| `FinalidadID` | `2` | Activo |

## Tests (`3` aserciones)

```javascript
pm.test("El JSON no reporta errores", function () {
    var jsonData = pm.response.json();
    pm.expect(jsonData).to.not.have.property('error');
});
pm.test("Respuesta exitosa (código 2xx)", function () {
    pm.response.to.be.success;
});
pm.test("Tiempo de respuesta menor a 5000ms", function () {
    pm.expect(pm.response.responseTime).to.be.below(5000);
});
```
