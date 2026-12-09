# AuthToken (autenticación)

- **Carpeta:** `APIBO`
- **Método:** `GET`
- **URL:** `https://{{IP-Environment}}/AuthToken/AuthToken?nombreUsuario={{user}}&password={{pass}}`

## Query Params

| Parámetro | Valor | Estado |
| :--- | :--- | :--- |
| `nombreUsuario` | `{{user}}` | Activo |
| `password` | `{{pass}}` | Activo |

## Tests (`3` aserciones)

```javascript
//obtener el JSON de la respuesta 
let respuesta = pm.response.json();

//conseguir el valor del token para guardarlo como variable TokenDelDia
let tokenDelDia = respuesta.Value;

//Asignar el valor del token en la variable Local a la variable de ambiente.

pm.environment.set("tok", tokenDelDia);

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
