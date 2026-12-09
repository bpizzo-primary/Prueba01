# api/cartera

- **Carpeta:** `AP5 - Modo normal / Pantallas`
- **Método:** `GET`
- **URL:** `{{IP-Environment}}/api/cartera?MCCods={{MCCod}}&EntidadBursatilID=1`

## Query Params

| Parámetro | Valor | Estado |
| :--- | :--- | :--- |
| `MCCods` | `{{MCCod}}` | Activo |
| `MCId` | `92` | Deshabilitado |
| `CelCods` | `1051` | Deshabilitado |
| `NeteoID` | `27047516` | Deshabilitado |
| `ContratoID` | `65279` | Deshabilitado |
| `EntidadBursatilID` | `1` | Activo |
| `CurrentPage` | `1` | Deshabilitado |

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
