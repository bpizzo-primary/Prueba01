# GetDatosOriginales

- **Carpeta:** `AP5 - Modo Simulación`
- **Método:** `GET`
- **URL:** `{{IP-Environment}}/api/simulacion/GetDatosOriginales?usuario={{Usuario}}&ContratoId={{ContratoId}}`

## Query Params

| Parámetro | Valor | Estado |
| :--- | :--- | :--- |
| `GrupoProductoID` | `54` | Deshabilitado |
| `ContratosAConsiderar[0]` | `70122` | Deshabilitado |
| `ContratosAConsiderar[1]` | `33734` | Deshabilitado |
| `ContratosAConsiderar[2]` | `32953` | Deshabilitado |
| `usuario` | `{{Usuario}}` | Activo |
| `ContratoId` | `{{ContratoId}}` | Activo |

## Pre-request Script

```javascript
// Espera 30 segundos antes de enviar el request
pm.test("Esperando antes de ejecutar la petición...", function () {
    return new Promise((resolve) => {
        setTimeout(() => {
            console.log("Tiempo de espera finalizado. Ejecutando caso de prueba...");
            resolve();
        }, 30000); // Tiempo en ms
    });
});
```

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
