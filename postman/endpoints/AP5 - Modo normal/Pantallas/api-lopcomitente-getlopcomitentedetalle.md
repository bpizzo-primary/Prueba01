# api/lopcomitente/getlopcomitentedetalle

- **Carpeta:** `AP5 - Modo normal / Pantallas`
- **Método:** `GET`
- **URL:** `{{IP-Environment}}/api/lopcomitente/getlopcomitentedetalle?MCCods[0]={{MCCod}}&EntidadBursatilID=1&FinalidadID=2`

## Query Params

| Parámetro | Valor | Estado |
| :--- | :--- | :--- |
| `MCCods[0]` | `{{MCCod}}` | Activo |
| `MCCods[1]` | `344` | Deshabilitado |
| `MCId` | `851` | Deshabilitado |
| `CelCods` | `48900` | Deshabilitado |
| `CelID` | `1092` | Deshabilitado |
| `EntidadBursatilID` | `1` | Activo |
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
