# LOP 13 hs api/lopcomitente/getSaldosLOPComitente

- **Carpeta:** `Dashboard / LOP Comitente`
- **Método:** `GET`
- **URL:** `{{IP-Environment}}/api/lopcomitente/getSaldosLOPComitente?EntidadBursatilId=1&FinalidadId=2`

## Query Params

| Parámetro | Valor | Estado |
| :--- | :--- | :--- |
| `EntidadBursatilId` | `1` | Activo |
| `FinalidadId` | `2` | Activo |
| `MCCods` | `152` | Deshabilitado |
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
