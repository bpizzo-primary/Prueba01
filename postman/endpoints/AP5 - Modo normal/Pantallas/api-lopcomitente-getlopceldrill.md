# api/lopcomitente/getlopceldrill

- **Carpeta:** `AP5 - Modo normal / Pantallas`
- **Método:** `GET`
- **URL:** `{{IP-Environment}}/api/lopcomitente/getlopceldrill?MCCods[0]={{MCCod}}&CelID={{CELId}}&FinalidadId=2&EntidadBursatilID=1&CurrentPage=-1`

## Query Params

| Parámetro | Valor | Estado |
| :--- | :--- | :--- |
| `MCCods[0]` | `{{MCCod}}` | Activo |
| `MCCods[1]` | `344` | Deshabilitado |
| `MCId` | `92` | Deshabilitado |
| `CelCods` | `294583` | Deshabilitado |
| `CelID` | `{{CELId}}` | Activo |
| `FinalidadId` | `2` | Activo |
| `EntidadBursatilID` | `1` | Activo |
| `CurrentPage` | `-1` | Activo |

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
