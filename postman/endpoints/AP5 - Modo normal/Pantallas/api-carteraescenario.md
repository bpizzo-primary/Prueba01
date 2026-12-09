# api/carteraescenario

- **Carpeta:** `AP5 - Modo normal / Pantallas`
- **Método:** `GET`
- **URL:** `{{IP-Environment}}/api/carteraescenario?MCCods={{MCCod}}`

## Query Params

| Parámetro | Valor | Estado |
| :--- | :--- | :--- |
| `MCCods` | `{{MCCod}}` | Activo |
| `MCId` | `92` | Deshabilitado |
| `CelCods` | `7666` | Deshabilitado |
| `EntidadBursatilID` | `1` | Deshabilitado |
| `NeteoID` | `8199528` | Deshabilitado |

## Tests (`3` aserciones)

```javascript
pm.test("El JSON no reporta errores", function () {
    var jsonData = pm.response.json();
    pm.expect(jsonData).to.not.have.property('error');
});
pm.test("Respuesta exitosa (código 2xx)", function () {
    pm.response.to.be.success;
});
pm.test("Tiempo de respuesta menor a 10000ms", function () {
    pm.expect(pm.response.responseTime).to.be.below(10000);
});
```
