# api/interesabierto/{{Token}}/getoinetodetallealyccomprado

- **Carpeta:** `Dashboard / Interés Abierto`
- **Método:** `GET`
- **URL:** `{{IP-Environment}}/api/interesabierto/{{Token}}/getoinetodetallealyccomprado?CurrentPage=1&ItemsPerPage=15&GrupoProductoID=18`

## Query Params

| Parámetro | Valor | Estado |
| :--- | :--- | :--- |
| `CurrentPage` | `1` | Activo |
| `AlycID` | `22` | Deshabilitado |
| `GrupoProductoId` | `106` | Deshabilitado |
| `ItemsPerPage` | `15` | Activo |
| `GrupoProductoID` | `18` | Activo |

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
