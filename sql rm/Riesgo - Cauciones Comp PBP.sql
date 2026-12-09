DECLARE @ultimosCaucion TABLE (CuentaNeteoID INT, ContratoID INT, FechaLiquidacion DateTime, MontoInicioDia DECIMAL(24,6), MontoConcertado DECIMAL(24,6), MontoALiquidar DECIMAL(24,6),ContratoDescripcion varchar(100))
DECLARE @caucionFinal TABLE (CuentaNeteoID INT, ContratoID INT, FechaLiquidacion DateTime, MontoInicioDia DECIMAL(24,6), MontoConcertado DECIMAL(24,6), MontoALiquidar DECIMAL(24,6),ContratoDescripcion varchar(100))

/*declare @inicio table (cuentaNeteoID int, contratoID int, cantidad int)
declare @fin table (cuentaNeteoID int, contratoID int, cantidad int)*/

--declare @ge int = 5

INSERT INTO @ultimosCaucion
select mc.CuentaNeteoID, mc.ContratoID, mc.FechaLiquidacion, mc.MontoInicioDia, 0,0,c.ContratoDescripcion
from Compensacion.SimulacionCaucion mc
	inner join Compensacion.SimulacionContrato c on mc.ContratoID = c.ContratoID --and c.Fecha = mc.Fecha
where --c.Fecha = @fecha and
GrupoEscenarioID in (5,7,29) --5, = @ge --and GrupoProductoID = 54

;WITH caucionFinal as (
select CuentaNeteoID, ContratoID, FechaLiquidacion, MAX(TimeStamp) TS
from Compensacion.MovimientoSimulacionCaucion 
group by CuentaNeteoID, ContratoID, FechaLiquidacion
)
insert into @caucionFinal
select MC.CuentaNeteoID, MC.ContratoID, MC.FechaLiquidacion, sum(MC.MontoInicioDia), sum(mc.MontoConcertado), sum(mc.montoaliquidar),c.ContratoDescripcion
from Compensacion.MovimientoSimulacionCaucion MC
	join caucionFinal CF 
		on MC.CuentaNeteoID = CF.CuentaNeteoID
					and MC.ContratoID = CF.ContratoID
					and MC.FechaLiquidacion = cf.FechaLiquidacion
					and MC.TimeStamp = CF.TS
	join Compensacion.SimulacionContrato c on c.ContratoID = mc.ContratoID
												--and c.Fecha = mc.Fecha
where-- MC.Fecha = @fecha
GrupoEscenarioID in (5,7,29) -- 13, = @ge --and GrupoProductoID = 54
group by MC.CuentaNeteoID, MC.ContratoID, MC.FechaLiquidacion,c.ContratoDescripcion

--ESTA ES LA CONSULTA QUE SE COMPARA
select 
	ISNULL(cf.CuentaNeteoID, uc.CuentaNeteoID) CuentaNeteoID,
	net.CuentaNeteoCodigo,
	ISNULL(cf.ContratoID, uc.ContratoID) ContratoID,
	ISNULL(cf.FechaLiquidacion, uc.FechaLiquidacion) FechaLiquidacion,
	--ISNULL(cf.MontoInicioDia, uc.MontoInicioDia) MontoInicioDia,
	--ISNULL(cf.MontoConcertado, uc.MontoConcertado) MontoConcertado,
	ISNULL(cf.MontoALiquidar, uc.MontoALiquidar) MontoALiquidar,
	ISNULL(cf.ContratoDescripcion, uc.ContratoDescripcion) ContratoDescripcion
from @caucionFinal cf
	FULL OUTER JOIN @ultimosCaucion uc
			on cf.CuentaNeteoID = uc.CuentaNeteoID
			and cf.ContratoID = uc.ContratoID
			and cf.FechaLiquidacion = uc.FechaLiquidacion

	inner join Personas.CuentaNeteoPublicacion net on ISNULL(cf.CuentaNeteoID, uc.CuentaNeteoID) = net.CuentaNeteoID
--join Compensacion.SimulacionContrato sc
--	on sc.ContratoID = cf.ContratoID
--where 
--ISNULL(cf.CuentaNeteoID, uc.CuentaNeteoID) in (1759040,5116363)	and
--ISNULL(cf.ContratoID, uc.ContratoID) IN (25084) and 
--ISNULL(cf.GrupoEscenarioID, uc.GrupoEscenarioID) in (5,7,29)--13, = @ge and
--and ISNULL(cf.Cantidad, uc.cantidad) > 0
where net.CuentaNeteoCodigo = '323248' and
	ISNULL(cf.FechaLiquidacion, uc.FechaLiquidacion) > CAST(GETDATE() AS DATE)
order by CuentaNeteoID, ContratoID--, GrupoEscenarioID
, FechaLiquidacion