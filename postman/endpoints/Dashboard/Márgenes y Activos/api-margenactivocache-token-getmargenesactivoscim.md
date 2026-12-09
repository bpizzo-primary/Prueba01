# api/margenactivocache/{token}/getmargenesactivoscim

- **Carpeta:** `Dashboard / Márgenes y Activos`
- **Método:** `GET`
- **URL:** `{{IP-Environment}}/api/margenactivocache/{{Token}}/getmargenesactivoscim?EntidadBursatilID=1&FinalidadID=2&CurrentPage=1&ItemsPerPage=50&MiembroCompensadorId=267`

## Query Params

| Parámetro | Valor | Estado |
| :--- | :--- | :--- |
| `EntidadBursatilID` | `1` | Activo |
| `FinalidadID` | `2` | Activo |
| `CurrentPage` | `1` | Activo |
| `ItemsPerPage` | `50` | Activo |
| `MiembroCompensadorId` | `267` | Activo |
| `CuentaCompensacionId` | `1284` | Deshabilitado |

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
