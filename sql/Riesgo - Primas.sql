
--PRIMAS DE
;WITH PrimaFinal as (
select CuentaRegistroID, ContratoID, MonedaLiquidacionID, MAX(TimeStamp) TS
from Compensacion.MovimientoPrima

group by CuentaRegistroID, ContratoID, MonedaLiquidacionID
)
select MP.CuentaRegistroID, MP.ContratoID, MP.MonedaLiquidacionID, MP.Monto
from Compensacion.MovimientoPrima MP
	join PrimaFinal PF 
		on MP.CuentaRegistroID = PF.CuentaRegistroID
		and MP.ContratoID = PF.ContratoID
		and MP.MonedaLiquidacionID = PF.MonedaLiquidacionID
		and MP.TimeStamp = PF.TS
	JOIN Compensacion.SimulacionContrato C ON C.ContratoID = MP.ContratoID 
	inner join personas.CuentaNeteoPublicacion net on mp.CuentaNeteoID = net.CuentaNeteoID
--where MP.Fecha = @FECHA
--where MP.CuentaNeteoID in (7666)
AND C.GrupoEscenarioID in (2,6,12,13,17,19)--13
and MP.Monto <> 0
and net.CuentaNeteoCodigo = '147197'
order by MP.CuentaRegistroID, MP.ContratoID



--select Sistema.TicksToDateTime(TimeStamp) FH, *
--from Compensacion.MovimientoPrima p
--join Compensacion.SimulacionContrato c on p.Fecha = c.Fecha and p.ContratoID=c.ContratoID
--where p.Fecha = '20201030'
--AND CuentaNeteoID = 2236
----and p.ContratoID = 24411
--and GrupoEscenarioID =6
--ORDER BY TimeStamp

--SELECT * FROM Compensacion.SimulacionContrato
--WHERE Fecha = '20201006'
--AND ContratoID IN (24729,24730,24731,24733,24734,24735)

/*
select MP.CuentaRegistroID, MP.ContratoID, MP.MonedaLiquidacionID, MP.Monto from Compensacion.MovimientoPrima MP
order by CuentaRegistroID,ContratoID,TimeStamp
*/