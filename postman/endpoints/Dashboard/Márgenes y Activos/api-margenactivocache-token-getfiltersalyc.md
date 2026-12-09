# api/margenactivocache/{token}/getfiltersalyc

- **Carpeta:** `Dashboard / Márgenes y Activos`
- **Método:** `GET`
- **URL:** `{{IP-Environment}}/api/margenactivocache/{{Token}}/getfiltersalyc?EntidadBursatilID=1&FinalidadId=2`

## Query Params

| Parámetro | Valor | Estado |
| :--- | :--- | :--- |
| `EntidadBursatilID` | `1` | Activo |
| `FinalidadId` | `2` | Activo |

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
