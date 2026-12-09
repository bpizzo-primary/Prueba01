# GetCartera

- **Carpeta:** `AP5 - Modo Simulación`
- **Método:** `GET`
- **URL:** `{{IP-Environment}}/api/cartera?usuario={{Usuario}}`

## Query Params

| Parámetro | Valor | Estado |
| :--- | :--- | :--- |
| `usuario` | `{{Usuario}}` | Activo |
| `MCId` | `92` | Deshabilitado |
| `MCCods` | `199` | Deshabilitado |
| `CELCods` | `1092` | Deshabilitado |
| `NeteoID` | `2077000` | Deshabilitado |
| `GrupoEscenarioID` | `6` | Deshabilitado |
| `GrupoProductoID` | `49` | Deshabilitado |
| `ContratoID` | `46695` | Deshabilitado |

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
