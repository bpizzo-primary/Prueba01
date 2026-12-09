# api/saldodeudor/getdrpproyectadodetalles

- **Carpeta:** `Dashboard / Saldo Deudor`
- **Método:** `GET`
- **URL:** `{{IP-Environment}}/api/saldodeudor/getdrpproyectadodetalles?EntidadBursatilID=1&FinalidadID=2&PageSize=50&PageIndex=1&EsSegregacion=false`

## Query Params

| Parámetro | Valor | Estado |
| :--- | :--- | :--- |
| `EntidadBursatilID` | `1` | Activo |
| `FinalidadID` | `2` | Activo |
| `PageSize` | `50` | Activo |
| `PageIndex` | `1` | Activo |
| `EsSegregacion` | `false` | Activo |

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
