# api/lopcomitente/getlopalycdrill

- **Carpeta:** `AP5 - Modo normal / Pantallas`
- **Método:** `GET`
- **URL:** `{{IP-Environment}}/api/lopcomitente/getlopalycdrill?MCCods[0]={{MCCod}}&EntidadBursatilID=1&CurrentPage=null&FinalidadID=2`

## Query Params

| Parámetro | Valor | Estado |
| :--- | :--- | :--- |
| `MCId` | `92` | Deshabilitado |
| `MCCods[0]` | `{{MCCod}}` | Activo |
| `MCCods[1]` | `344` | Deshabilitado |
| `EntidadBursatilID` | `1` | Activo |
| `CurrentPage` | `null` | Activo |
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
