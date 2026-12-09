# api/solicitudextraccion/{token}/getsolicitudextraccionbymensajes

- **Carpeta:** `Dashboard / Solicitudes de Extracción`
- **Método:** `GET`
- **URL:** `{{IP-Environment}}/api/solicitudextraccion/{{Token}}/getsolicitudextraccionbymensajes?EntidadBursatilID=1&FinalidadId=2&ALyCId=733&CimID=14772&NeteoID=14133921`

## Query Params

| Parámetro | Valor | Estado |
| :--- | :--- | :--- |
| `EntidadBursatilID` | `1` | Activo |
| `FinalidadId` | `2` | Activo |
| `ALyCId` | `733` | Activo |
| `CimID` | `14772` | Activo |
| `NeteoID` | `14133921` | Activo |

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
