# LOP Comitente Saldos Consolidados - Datos para calcular

- **Carpeta:** `Dashboard / LOP Comitente`
- **Método:** `GET`
- **URL:** `{{IP-Environment}}/api/lopcomitente/getsaldosconsolidados?EntidadBursatilID=1&FinalidadID=2&MCCods[0]=320`

## Query Params

| Parámetro | Valor | Estado |
| :--- | :--- | :--- |
| `EntidadBursatilID` | `1` | Activo |
| `FinalidadID` | `2` | Activo |
| `MCCods[0]` | `320` | Activo |
| `MCCods[1]` | `344` | Deshabilitado |
| `MCId` | `92` | Deshabilitado |
| `CelCods` | `1092` | Deshabilitado |
| `CelId` | `1092` | Deshabilitado |
| `CuentaCompensacionId` | `1135` | Deshabilitado |
| `NeteoCod` | `78239` | Deshabilitado |
| `NeteoId` | `14849` | Deshabilitado |
| `MonedaId` | `2` | Deshabilitado |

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
