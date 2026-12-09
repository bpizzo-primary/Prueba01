# api/solicitudextraccion/{token}/getsolicitudextraccionbyalyc

- **Carpeta:** `Dashboard / Solicitudes de Extracción`
- **Método:** `GET`
- **URL:** `{{IP-Environment}}/api/solicitudextraccion/{{Token}}/getsolicitudextraccionbyalyc?EntidadBursatilID=1&FinalidadID=2&CurrentPage=1&ItemsPerPage=50&UsarLopComitente=true`

## Query Params

| Parámetro | Valor | Estado |
| :--- | :--- | :--- |
| `EntidadBursatilID` | `1` | Activo |
| `FinalidadID` | `2` | Activo |
| `CurrentPage` | `1` | Activo |
| `ItemsPerPage` | `50` | Activo |
| `UsarLopComitente` | `true` | Activo |
| `ALyCId` | `133` | Deshabilitado |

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
