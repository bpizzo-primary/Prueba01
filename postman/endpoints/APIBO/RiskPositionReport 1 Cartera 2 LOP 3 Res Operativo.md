# RiskPositionReport 1 Cartera 2 LOP 3 Res Operativo

- **Carpeta:** `APIBO`
- **Método:** `GET`
- **URL:** `https://{{IP-Environment}}/Risk/RiskPositionReport?marketID=1&ReportType=1&Detail=false&PurposeId=2`

## Headers

| Header | Valor | Estado |
| :--- | :--- | :--- |
| `Authorization` | `Token {{tok}}` | Activo |

## Query Params

| Parámetro | Valor | Estado |
| :--- | :--- | :--- |
| `marketID` | `1` | Activo |
| `CurrencyDetails` | `true` | Deshabilitado |
| `ReportType` | `1` | Activo |
| `MCCods` | `92` | Deshabilitado |
| `Detail` | `false` | Activo |
| `PurposeId` | `2` | Activo |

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
