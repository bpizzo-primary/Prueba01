
--select * from General.Proceso(nolock) where TipoProcesoID IN (2) and CAST(Fecha as date) = '20261007' order by procesoid
/*
select scau.CuentaNeteoID,c.contratoID,
	c.GrupoEscenarioID, --co.TipoContratoID, co.ContratoDescripcion, c.FechaSimulacion,
	CASE WHEN scau.TipoOperacionID IN (3) THEN 1 ELSE -1 END TipoOperacionID,
	scau.FechaLiquidacion,
	scau.montoinicial * (CASE WHEN scau.TipoOperacionID IN (3) THEN 1 ELSE -1 END) MontoConcertado, scau.montofinal MontoALiquidar
from Compensacion.SimulacionCaucion scau
inner join Compensacion.SimulacionContrato c on scau.SimulacionContratoID = c.SimulacionContratoID
--inner join Productos.Contrato co on co.ContratoID = c.ContratoID
where scau.ProcesoID = 394570
--and c.ContratoID IN (25084)
--and CuentaNeteoID IN (28490)
and c.GrupoEscenarioID in(5,7,29)
--and Cantidad <> 0
order by scau.CuentaNeteoID,c.contratoID,  c.GrupoEscenarioID, FechaLiquidacion, TipoOperacionID

--select * from Personas.CuentaNeteo where CuentaNeteoCodigo = '291748'

*/
/*
SELECT 
    scau.CuentaNeteoID,
    c.ContratoID,
    c.GrupoEscenarioID,
    CASE WHEN scau.TipoOperacionID IN (3) THEN 1 ELSE -1 END AS TipoOperacionID,
    scau.FechaLiquidacion,

    scau.MontoInicial * (CASE WHEN scau.TipoOperacionID IN (3) THEN 1 ELSE -1 END) AS MontoConcertado,
    scau.MontoFinal AS MontoALiquidar
FROM Compensacion.SimulacionCaucion scau (NOLOCK)
INNER JOIN Compensacion.SimulacionContrato c (NOLOCK) ON scau.SimulacionContratoID = c.SimulacionContratoID
WHERE scau.ProcesoID = 394570
  AND c.GrupoEscenarioID IN (5, 7, 29)

UNION ALL

-- Registro adicional por cuenta con FechaLiquidacion = HOY
SELECT DISTINCT
    scau.CuentaNeteoID,
    c.ContratoID,
    c.GrupoEscenarioID,
    CASE WHEN scau.TipoOperacionID IN (3) THEN 1 ELSE -1 END AS TipoOperacionID,
    CAST(GETDATE() AS DATE) AS FechaLiquidacion,
    0 AS MontoConcertado, -- O scau.MontoInicial si prefieres mantener el valor original
    0 AS MontoALiquidar   -- O scau.MontoFinal si prefieres mantener el valor original
FROM Compensacion.SimulacionCaucion scau (NOLOCK)
INNER JOIN Compensacion.SimulacionContrato c (NOLOCK) ON scau.SimulacionContratoID = c.SimulacionContratoID
WHERE scau.ProcesoID = 394570
  AND c.GrupoEscenarioID IN (5, 7, 29)

ORDER BY CuentaNeteoID, ContratoID, GrupoEscenarioID, FechaLiquidacion, TipoOperacionID;
*/
/*
WITH DatosBase AS (
    SELECT 
        scau.CuentaNeteoID,
        c.ContratoID,
        c.GrupoEscenarioID,
        CASE WHEN scau.TipoOperacionID IN (3) THEN 1 ELSE -1 END AS TipoOperacionID,
        scau.FechaLiquidacion,
        -- Calculamos el monto firmado original
        scau.MontoInicial * (CASE WHEN scau.TipoOperacionID IN (3) THEN 1 ELSE -1 END) AS MontoOriginalConSigno,
        scau.MontoFinal AS MontoALiquidar
    FROM Compensacion.SimulacionCaucion scau (NOLOCK)
    INNER JOIN Compensacion.SimulacionContrato c (NOLOCK) 
        ON scau.SimulacionContratoID = c.SimulacionContratoID
    WHERE scau.ProcesoID = 394570
      AND c.GrupoEscenarioID IN (5, 7, 29)
),
SumaPorCuenta AS (
    SELECT 
        CuentaNeteoID,
        ContratoID,
        GrupoEscenarioID,
        -- Suma total de MontoInicial ajustado por signo para cada grupo/cuenta
        SUM(MontoOriginalConSigno) AS TotalMontoInicial
    FROM DatosBase
    GROUP BY CuentaNeteoID, ContratoID, GrupoEscenarioID
)

-- 1. Registros originales (con MontoConcertado en 0)
SELECT 
    CuentaNeteoID,
    ContratoID,
    GrupoEscenarioID,
    TipoOperacionID,
    FechaLiquidacion,
    0 AS MontoConcertado,
    MontoALiquidar
FROM DatosBase

UNION ALL

-- 2. Registro adicional por cuenta con FechaLiquidacion = HOY y la suma total
SELECT DISTINCT
    b.CuentaNeteoID,
    b.ContratoID,
    b.GrupoEscenarioID,
    1 AS TipoOperacionID,
    CAST(GETDATE() AS DATE) AS FechaLiquidacion,
    s.TotalMontoInicial AS MontoConcertado,
    0 AS MontoALiquidar
FROM DatosBase b
INNER JOIN SumaPorCuenta s 
    ON b.CuentaNeteoID = s.CuentaNeteoID 
   AND b.ContratoID = s.ContratoID 
   AND b.GrupoEscenarioID = s.GrupoEscenarioID

ORDER BY CuentaNeteoID, ContratoID, GrupoEscenarioID, FechaLiquidacion, TipoOperacionID;*/

--select * from Compensacion.SimulacionCaucion where ProcesoID = 394595

WITH DatosBase AS (
    SELECT 
        scau.CuentaNeteoID,
        c.ContratoID,
        c.GrupoEscenarioID,
        CASE WHEN scau.TipoOperacionID IN (3) THEN -1 ELSE 1 END AS TipoOperacionID,
        scau.FechaLiquidacion,
        -- Factor de inversión solicitado: (TipoOperacion * -1)
        ((CASE WHEN scau.TipoOperacionID IN (3) THEN -1 ELSE 1 END) * -1) AS FactorInversion,
        -- MontoInicial original ajustado por la fórmula de inversión
        scau.MontoInicial * ((CASE WHEN scau.TipoOperacionID IN (3) THEN 1 ELSE -1 END)) AS MontoInicialAjustado,
        -- MontoFinal original ajustado por la fórmula de inversión
        scau.MontoFinal * ((CASE WHEN scau.TipoOperacionID IN (3) THEN 1 ELSE -1 END)*-1) AS MontoFinalAjustado
    FROM Compensacion.SimulacionCaucion scau (NOLOCK)
    INNER JOIN Compensacion.SimulacionContrato c (NOLOCK) 
        ON scau.SimulacionContratoID = c.SimulacionContratoID
    WHERE scau.ProcesoID = 394607
      AND c.GrupoEscenarioID IN (5, 7, 29)
),
SumaPorCuenta AS (
    SELECT 
        CuentaNeteoID,
        ContratoID,
        GrupoEscenarioID,
        -- Suma acumulada de MontoInicial ajustado
        SUM(MontoInicialAjustado) AS TotalMontoInicial
    FROM DatosBase
    GROUP BY CuentaNeteoID, ContratoID, GrupoEscenarioID
)

-- 1. Registros originales (MontoConcertado = 0, MontoALiquidar multiplicado por la fórmula)
SELECT 
    datosbase.CuentaNeteoID,
    net.CuentaNeteoCodigo,
    ContratoID,
    --GrupoEscenarioID,
    --TipoOperacionID,
    FechaLiquidacion,
    --0 AS MontoConcertado,
    MontoFinalAjustado AS MontoALiquidar
FROM DatosBase
inner join Personas.CuentaNeteo net on net.CuentaNeteoID = DatosBase.CuentaNeteoID
where net.CuentaNeteoCodigo = '323248'
/*UNION ALL

-- 2. Registro adicional con fecha HOY (MontoALiquidar = MontoConcertado = Suma total)
SELECT DISTINCT
    b.CuentaNeteoID,
    b.ContratoID,
    b.GrupoEscenarioID,
    1 AS TipoOperacionID,
    CAST(GETDATE() AS DATE) AS FechaLiquidacion,
    s.TotalMontoInicial AS MontoConcertado,
    s.TotalMontoInicial AS MontoALiquidar
FROM DatosBase b
INNER JOIN SumaPorCuenta s 
    ON b.CuentaNeteoID = s.CuentaNeteoID 
   AND b.ContratoID = s.ContratoID 
   AND b.GrupoEscenarioID = s.GrupoEscenarioID
   */
ORDER BY CuentaNeteoID, ContratoID, GrupoEscenarioID, FechaLiquidacion, TipoOperacionID;


--select * from Sistema.TipoOperacion
