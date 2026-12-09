# api/ap5filters/cuentaneteofilter

- **Carpeta:** `AP5 - Modo normal / Filtros`
- **Método:** `GET`
- **URL:** `{{IP-Environment}}/api/ap5filters/cuentaneteofilter?CelID={{CELId}}`

## Query Params

| Parámetro | Valor | Estado |
| :--- | :--- | :--- |
| `CelID` | `{{CELId}}` | Activo |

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
