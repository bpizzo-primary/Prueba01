# GRÁFICOS

- **Carpeta:** `AP5 - Modo Simulación`
- **Método:** `GET`
- **URL:** `{{IP-Environment}}/api/graficos/cartera?usuario={{Usuario}}&MCId={{MCCod}}&NeteoId={{NeteoId}}&ContratoID={{ContratoId}}`

## Query Params

| Parámetro | Valor | Estado |
| :--- | :--- | :--- |
| `usuario` | `{{Usuario}}` | Activo |
| `GrupoProductoID` | `54qamcrmqaadmin` | Deshabilitado |
| `MCId` | `{{MCCod}}` | Activo |
| `NeteoId` | `{{NeteoId}}` | Activo |
| `ContratosAConsiderar[0]` | `{{ContratoId}}` | Deshabilitado |
| `ContratosAConsiderar[1]` | `33734` | Deshabilitado |
| `ContratosAConsiderar[2]` | `32953` | Deshabilitado |
| `celid` | `1001` | Deshabilitado |
| `ContratoID` | `{{ContratoId}}` | Activo |
| `CelCods` | `1001` | Deshabilitado |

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
