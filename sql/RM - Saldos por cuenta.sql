WITH UnificacionSaldos AS (
    -- 1. Registros de Inicio del Día
    SELECT 
        CuentaCompensacionID,
        CuentaNeteoID,
        FinalidadID,
        MonedaID,
        Cotizacion,
        Saldo AS SaldoInicial,
        0 AS IngresoVerificado,
        0 AS EgresoVerificado,
        Saldo AS SaldoVerificado,
        IngresoNoVerificado,
        EgresoNoVerificado,
        Saldo + IngresoNoVerificado + EgresoNoVerificado AS SaldoNoVerificado,
        0 AS Rescate,
        0 AS Suscripcion,
        0 AS TimeStamp,               -- Valor numérico base mínimo
        0 AS PrioridadOrigen,         -- 0 = Inicio de Día
        'InicioDia' AS Origen
    FROM Integracion.SaldoCuentaCorriente

    UNION ALL

    -- 2. Registros de Movimientos
    SELECT 
        CuentaCompensacionID,
        CuentaNeteoID,
        FinalidadID,
        MonedaID,
        Cotizacion,
        SaldoInicial AS SaldoInicial,
        IngresoVerificado,
        EgresoVErificado,
        SaldoVerificado AS SaldoVerificado, -- Ajusta a SaldoNoVerificado si tu regla lo requiere
        IngresoNoVerificado,
        EgresoNoVerificado,
        SaldoNoVerificado AS SaldoNoVerificado,
        MontoRescate AS Rescate,
        MontoSuscripcion AS Suscripcion,
        TimeStamp,                     -- NUMERIC(38)
        1 AS PrioridadOrigen,          -- 1 = Movimientos
        'Movimiento' AS Origen
    FROM Integracion.MovimientoSaldo
),
UltimoRegistro AS (
    -- 3. Ordenamos numéricamente por TimeStamp descendente
    SELECT 
        *,
        ROW_NUMBER() OVER (
            PARTITION BY 
                CuentaCompensacionID, 
                CuentaNeteoID, 
                FinalidadID, 
                MonedaID
            ORDER BY 
                TimeStamp DESC, 
                PrioridadOrigen DESC
        ) AS rn
    FROM UnificacionSaldos
)
-- 4. Filtramos únicamente el registro más reciente
SELECT 
    ultimoregistro.CuentaCompensacionID,
    ultimoregistro.CuentaNeteoID,
    FinalidadID,
    MonedaID,
    Cotizacion,
    SaldoInicial,
    SaldoVerificado,
    SaldoNoVerificado,
    IngresoVerificado,
    EgresoVerificado,
    IngresoNoVerificado,
    EgresoNoVerificado,
    Rescate,
    Suscripcion,
    TimeStamp,
    Origen
FROM UltimoRegistro
inner join Personas.CuentaNeteoPublicacion net on net.CuentaNeteoID = UltimoRegistro.CuentaNeteoID
WHERE rn = 1
and net.CuentaNeteoCodigo = '226226'