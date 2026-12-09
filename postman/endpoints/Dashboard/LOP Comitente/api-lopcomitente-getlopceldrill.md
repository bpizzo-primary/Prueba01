# api/lopcomitente/getlopceldrill

- **Carpeta:** `Dashboard / LOP Comitente`
- **Método:** `GET`
- **URL:** `{{IP-Environment}}/api/lopcomitente/getlopceldrill?EntidadBursatilID=1&FinalidadId=2&CurrentPage=-1`

## Query Params

| Parámetro | Valor | Estado |
| :--- | :--- | :--- |
| `EntidadBursatilID` | `1` | Activo |
| `FinalidadId` | `2` | Activo |
| `CurrentPage` | `-1` | Activo |
| `MCId` | `92` | Deshabilitado |
| `CelID` | `14933` | Deshabilitado |
| `CelCods` | `294583` | Deshabilitado |
| `MCCods[0]` | `92` | Deshabilitado |
| `MCCods[1]` | `344` | Deshabilitado |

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
