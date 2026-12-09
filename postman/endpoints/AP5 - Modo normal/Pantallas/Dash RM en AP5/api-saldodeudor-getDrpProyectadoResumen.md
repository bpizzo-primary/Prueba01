# api/saldodeudor/getDrpProyectadoResumen

- **Carpeta:** `AP5 - Modo normal / Pantallas / Dash RM en AP5`
- **Método:** `GET`
- **URL:** `{{IP-Environment}}/api/saldodeudor/getDrpProyectadoResumen?MCCods={{MCCod}}&EntidadBursatilID=1&FinalidadID=2`

## Query Params

| Parámetro | Valor | Estado |
| :--- | :--- | :--- |
| `MCCods` | `{{MCCod}}` | Activo |
| `MCId` | `876` | Deshabilitado |
| `CelCods` | `600152` | Deshabilitado |
| `CelId` | *vacío* | Deshabilitado |
| `NeteoId` | `6915` | Deshabilitado |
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
