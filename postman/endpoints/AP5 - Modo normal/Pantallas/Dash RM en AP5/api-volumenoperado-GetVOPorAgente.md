# api/volumenoperado/GetVOPorAgente

- **Carpeta:** `AP5 - Modo normal / Pantallas / Dash RM en AP5`
- **Método:** `GET`
- **URL:** `{{IP-Environment}}/api/volumenoperado/GetVOPorAgente?MCCods={{MCCod}}&EntidadBursatilID=1&FinalidadID=26`

## Query Params

| Parámetro | Valor | Estado |
| :--- | :--- | :--- |
| `MCCods` | `{{MCCod}}` | Activo |
| `CuentaCompensacionId` | `14953` | Deshabilitado |
| `CelCods` | `1092` | Deshabilitado |
| `EntidadBursatilID` | `1` | Activo |
| `FinalidadID` | `26` | Activo |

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
