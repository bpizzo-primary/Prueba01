# api/precioactual

- **Carpeta:** `AP5 - Modo normal / Pantallas`
- **Método:** `GET`
- **URL:** `{{IP-Environment}}/api/precioactual?MCCods={{MCCod}}&Portfolio=true`

## Query Params

| Parámetro | Valor | Estado |
| :--- | :--- | :--- |
| `MCCods` | `{{MCCod}}` | Activo |
| `MCId` | `125` | Deshabilitado |
| `CelCods` | `1022` | Deshabilitado |
| `NeteoID` | `8199528` | Deshabilitado |
| `Portfolio` | `true` | Activo |
| `EntidadBursatilID` | `1` | Deshabilitado |
| `ContratoID` | `65727` | Deshabilitado |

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
