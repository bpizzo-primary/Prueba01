# LOP 13 hs getSituacionInicialLOPComitente - Para calcular

- **Carpeta:** `Dashboard / LOP Comitente`
- **Método:** `GET`
- **URL:** `{{IP-Environment}}/api/lopcomitente/getSituacionInicialLOPComitente?EntidadBursatilId=1&FinalidadID=2`

## Query Params

| Parámetro | Valor | Estado |
| :--- | :--- | :--- |
| `EntidadBursatilId` | `1` | Activo |
| `FinalidadID` | `2` | Activo |
| `MCCods` | `117` | Deshabilitado |
| `MCId` | `699` | Deshabilitado |
| `CelCods` | `1344` | Deshabilitado |
| `CelId` | *vacío* | Deshabilitado |
| `TambienPositivos` | `true` | Deshabilitado |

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
