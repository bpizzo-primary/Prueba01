# api/Caucion/GetCaucionesDetalleByCuentaNeteo

- **Carpeta:** `Dashboard / Cauciones`
- **Método:** `GET`
- **URL:** `{{IP-Environment}}/api/Caucion/GetCaucionesDetalleByCuentaNeteo?EntidadBursailID=1&FinalidadID=3`

## Query Params

| Parámetro | Valor | Estado |
| :--- | :--- | :--- |
| `EntidadBursailID` | `1` | Activo |
| `FinalidadID` | `3` | Activo |
| `MiembroCompensadorId` | `205` | Deshabilitado |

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
