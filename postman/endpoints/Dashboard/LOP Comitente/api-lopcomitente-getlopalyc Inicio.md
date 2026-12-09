# api/lopcomitente/getlopalyc Inicio

- **Carpeta:** `Dashboard / LOP Comitente`
- **Método:** `GET`
- **URL:** `{{IP-Environment}}/api/lopcomitente/getlopalyc?EntidadBursatilID=1&FinalidadID=2`

## Query Params

| Parámetro | Valor | Estado |
| :--- | :--- | :--- |
| `EntidadBursatilID` | `1` | Activo |
| `FinalidadID` | `2` | Activo |
| `CurrentPage` | `null` | Deshabilitado |
| `MCId` | `79` | Deshabilitado |
| `MCCods[0]` | `16` | Deshabilitado |
| `MCCods[1]` | `356` | Deshabilitado |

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
