# PostSimulacionIniciar

- **Carpeta:** `AP5 - Modo Simulación`
- **Método:** `POST`
- **URL:** `{{IP-Environment}}/api/simulacion`

## Body (`raw`)

```json
/*
{
    "Usuario": "{{Usuario}}",
    "MCCods": [
        "{{MCCod}}"
    ],
    "CelCods": [],
    "MCId": null,
    "CelId": null,
    "PreciosSimulados": [
        {
            "ContratoID": {{ContratoId}},
            "Precio": {{Precio}}
        }
    ],
    "ContratosSimulados": [
        {
            "ContratoID": {{ContratoId}},
            "ContratoDescripcion": null,
            "RangoFijo": {{Rango}},
            "CargoTemporal": null,
            "VolatilidadMaxima": null,
            "VolatilidadMedia": null,
            "VolatilidadMinima": null,
            "MargenAdicional": null,
            "FechaVencimiento": null,
            "ContratoBaseID": null
        }
    ],
    "OperacionesSimuladas": null,
    "CargosSimulados": null,
    "BonificacionesSimuladas": null
}
*/
/*
{"Usuario":"qa%admin","MCCods":["_*%"],"CelCods":[],"MCId":92,"CelId":null,"PreciosSimulados":null,"ContratosSimulados":null,"OperacionesSimuladas":[{"ContratoID":93373,"CuentaRegistroID":0,"CuentaNeteoID":4382295,"MonedaLiquidacionID":0,"Cantidad":10.0,"Precio":558.0,"Signo":1,"EjecucionID":1,"FechaHora":"2026-09-15T15:08:00","FechaLiquidacion":"2026-10-30T00:00:00"}],"CargosSimulados":null,"BonificacionesSimuladas":null}
*/

{"Usuario":"qamcrmm","MCCods":["346"],"CelCods":[],"MCId":null,"CelId":null,"PreciosSimulados":null,"ContratosSimulados":null,"OperacionesSimuladas":[{"ContratoID":98175,"CuentaRegistroID":0,"CuentaNeteoID":14133921,"MonedaLiquidacionID":0,"Cantidad":7.0,"Precio":4778.0,"Signo":1,"EjecucionID":1,"FechaHora":"2026-10-01T14:27:00","FechaLiquidacion":"2027-01-26T00:00:00"}],"CargosSimulados":null,"BonificacionesSimuladas":null}
```

## Tests (`2` aserciones)

```javascript
pm.test("Respuesta exitosa (código 2xx)", function () {
    pm.response.to.be.success;
});
pm.test("Tiempo de respuesta menor a 5000ms", function () {
    pm.expect(pm.response.responseTime).to.be.below(5000);
});
```
