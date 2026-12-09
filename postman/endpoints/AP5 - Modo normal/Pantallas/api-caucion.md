# api/caucion

- **Carpeta:** `AP5 - Modo normal / Pantallas`
- **Método:** `GET`
- **URL:** `{{IP-Environment}}/api/caucion?MCCods={{MCCod}}`

## Query Params

| Parámetro | Valor | Estado |
| :--- | :--- | :--- |
| `MCCods[0]` | `92` | Deshabilitado |
| `MCCods[1]` | `303` | Deshabilitado |
| `MCCods` | `{{MCCod}}` | Activo |
| `MCId` | `92` | Deshabilitado |
| `CelCods` | `1303,1230` | Deshabilitado |
| `CelID` | `15449` | Deshabilitado |
| `CelIDLista[0]` | `1303` | Deshabilitado |
| `CelIDLista[1]` | `15449` | Deshabilitado |
| `NeteoID` | `27211123` | Deshabilitado |
| `NeteoIdLista[1]` | `27211123` | Deshabilitado |
| `NeteoIdLista[0]` | `55851747` | Deshabilitado |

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
