DECLARE @ultimasCompensacion TABLE (CuentaNeteoID INT, grupoEscenarioID INT, MonedaLiquidacionID INT, cotizacion INT, Monto DECIMAL(18,6))
DECLARE @CompensacionFinal TABLE (CuentaNeteoID INT, grupoEscenarioID INT, MonedaLiquidacionID INT, cotizacion INT, Monto DECIMAL(18,6))
declare @ctasNete table (CuentaNeteoID INT, cuentaNeteoCodigo nvarchar(max))
declare @diferencias table (CuentaNeteoID INT, grupoEscenarioID INT, MonedaLiquidacionID INT, Monto DECIMAL(18,6))

--DECLARE @fecha AS DATE = '20210607'
--declare @ge int = 2
--declare @cta int = 49498

INSERT INTO @ultimasCompensacion 
select CuentaNeteoID, GrupoEscenarioID, MonedaLiquidacionID, Cotizacion, Monto
from Compensacion.Diferencia 
--where Fecha = @fecha
where GrupoEscenarioID in (2,6,12,13,17,19) --13 = @ge
--and CuentaNeteoID = @cta

--select * from @ultimasCompensacion-- where CuentaNeteoID = @cta

--CArtera Final 
;WITH DiferenciasFinal as (
select CuentaNeteoID, GrupoEscenarioID, MonedaLiquidacionID, MAX(TimeStamp) TS
from Compensacion.MovimientoDiferencia
--where Fecha = @fecha	
group by CuentaNeteoID, GrupoEscenarioID, MonedaLiquidacionID
)
insert into @CompensacionFinal
select md.CuentaNeteoID, md.GrupoEscenarioID, md.MonedaLiquidacionID, md.Cotizacion, md.Monto
from Compensacion.MovimientoDiferencia MD
	join DiferenciasFinal DF 
		on Md.CuentaNeteoID = DF.CuentaNeteoID
					and Md.GrupoEscenarioID = DF.GrupoEscenarioID
					and MD.MonedaLiquidacionID = DF.MonedaLiquidacionID
					and md.TimeStamp = DF.TS
--where Md.Fecha = @fecha
and md.GrupoEscenarioID  in (2,6,12,13,17,19) --13 = @ge
--and md.CuentaNeteoID in (17101,876661)
--group by MC.CuentaNeteoID, MC.ContratoID, MC.Signo, MC.PrecioPromedio
--having SUM(MD.Monto)> 0

/*
SELECT * FROM @CompensacionFinal 		
--where CuentaNeteoID = @cta
where grupoEscenarioID in (12)
order by CuentaNeteoID,GrupoEscenarioID, MonedaLiquidacionID
*/

--insert into @diferencias
--EL RESULTADO DE ESTA CONSULTA ES LO QUE SE COMPARA
select 
	ISNULL(cf.CuentaNeteoID, uc.CuentaNeteoID) CuentaNeteoID,
	ISNULL(cf.grupoEscenarioID, uc.grupoEscenarioID) grupoEscenarioID,
	ISNULL(CF.MonedaLiquidacionID, uc.MonedaLiquidacionID) MonedaLiquidacionID,
	ISNULL(cf.Monto, uc.Monto) Monto
	--ISNULL(cf.cotizacion, uc.cotizacion) cotizacion
from @CompensacionFinal cf
	FULL OUTER JOIN @ultimasCompensacion uc
			on cf.CuentaNeteoID = uc.CuentaNeteoID
			and cf.grupoEscenarioID = uc.grupoEscenarioID
			and cf.MonedaLiquidacionID = uc.MonedaLiquidacionID
inner join Personas.CuentaNeteoPublicacion net on ISNULL(cf.CuentaNeteoID, uc.CuentaNeteoID) = net.CuentaNeteoID
where ISNULL(cf.Monto, uc.Monto) <> 0
and ISNULL(cf.grupoEscenarioID, uc.grupoEscenarioID)  in (2,6,12,13,17,19) -- 13 = @ge
--and ISNULL(cf.CuentaNeteoID, uc.CuentaNeteoID) IN   (7666)
and net.CuentaNeteoCodigo = '147197'
order by CuentaNeteoID, grupoEscenarioID, MonedaLiquidacionID

--select c.cuentaNeteoCodigo, d.CuentaNeteoID, SUM(Monto) Monto 
--from @diferencias d
--join @ctasNete c on c.CuentaNeteoID = d.CuentaNeteoID
--group by c.cuentaNeteoCodigo, d.CuentaNeteoID
--order by cuentaNeteoCodigo



 