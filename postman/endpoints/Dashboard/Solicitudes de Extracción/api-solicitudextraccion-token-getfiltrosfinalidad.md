# api/solicitudextraccion/{token}/getfiltrosfinalidad

- **Carpeta:** `Dashboard / Solicitudes de Extracción`
- **Método:** `GET`
- **URL:** `{{IP-Environment}}/api/solicitudextraccion/{{Token}}/getfiltrosfinalidad?EntidadBursatilID=1&FinalidadID=2&CurrentPage=1&ItemsPerPage=30`

## Query Params

| Parámetro | Valor | Estado |
| :--- | :--- | :--- |
| `EntidadBursatilID` | `1` | Activo |
| `FinalidadID` | `2` | Activo |
| `CurrentPage` | `1` | Activo |
| `ItemsPerPage` | `30` | Activo |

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
