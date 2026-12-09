# api/ap5filters/entidadbursatilfilter -- sin parámetros se usa para Mercado

- **Carpeta:** `AP5 - Modo normal / Filtros`
- **Método:** `GET`
- **URL:** `{{IP-Environment}}/api/ap5filters/entidadbursatilfilter?TipoEntidadBursatilID[0]=1&TipoEntidadBursatilID[1]=8`

## Query Params

| Parámetro | Valor | Estado |
| :--- | :--- | :--- |
| `TipoEntidadBursatilID[0]` | `1` | Activo |
| `TipoEntidadBursatilID[1]` | `8` | Activo |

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
