# GetSaldosFinalidad

- **Carpeta:** `AP5 - Modo Simulación`
- **Método:** `GET`
- **URL:** `{{IP-Environment}}/api/saldofinalidad?usuario={{Usuario}}`

## Query Params

| Parámetro | Valor | Estado |
| :--- | :--- | :--- |
| `finalidadID` | `2` | Deshabilitado |
| `MCId` | `92` | Deshabilitado |
| `CelID` | `1133` | Deshabilitado |
| `NeteoID` | `1632989` | Deshabilitado |
| `usuario` | `{{Usuario}}` | Activo |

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
