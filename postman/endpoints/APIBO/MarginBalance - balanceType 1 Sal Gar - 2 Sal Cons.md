# MarginBalance - balanceType 1 Sal Gar - 2 Sal Cons

- **Carpeta:** `APIBO`
- **Método:** `GET`
- **URL:** `https://{{IP-Environment}}/Risk/MarginBalance?marketID=1&balanceType=1`

## Headers

| Header | Valor | Estado |
| :--- | :--- | :--- |
| `Authorization` | `Token {{tok}}` | Activo |

## Query Params

| Parámetro | Valor | Estado |
| :--- | :--- | :--- |
| `marketID` | `1` | Activo |
| `balanceType` | `1` | Activo |
| `consolidated` | `false` | Deshabilitado |
| `currencyDetails` | `false` | Deshabilitado |

## Pre-request Script

```javascript
/*pm.test("Esperando antes de ejecutar la petición...", function () {
    return new Promise((resolve) => {
        setTimeout(() => {
            console.log("Tiempo de espera finalizado. Ejecutando caso de prueba...");
            resolve();
        }, 60000); // Tiempo en ms
    });
});*/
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
