# api/margenactivocache/GetMargenesActivos

- **Carpeta:** `AP5 - Modo normal / Pantallas / Dash RM en AP5`
- **Método:** `GET`
- **URL:** `{{IP-Environment}}/api/margenactivocache/GetMargenesActivos?MCCods={{MCCod}}&FinalidadID=2&EntidadBursatilID=1`

## Query Params

| Parámetro | Valor | Estado |
| :--- | :--- | :--- |
| `MCCods` | `{{MCCod}}` | Activo |
| `MiembroCompensadorId` | `92` | Deshabilitado |
| `CelCods` | `1344` | Deshabilitado |
| `CuentaCompensacionId` | `14953` | Deshabilitado |
| `FinalidadID` | `2` | Activo |
| `EntidadBursatilID` | `1` | Activo |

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
