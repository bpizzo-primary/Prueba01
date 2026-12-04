

;WITH ResultadoFinal as (
select CuentaRegistroID ,CuentaNeteoID, ContratoID ,MonedaLiquidacionID, MAX(TimeStamp) TS
from Compensacion.MovimientoResultado 

group by CuentaRegistroID, CuentaNeteoID, ContratoID, MonedaLiquidacionID
)
--insert into @CompensacionFinal
select  md.CuentaRegistroID ,md.CuentaNeteoID, md.ContratoID, C.TipoContratoID, C.GrupoEscenarioID ,md.MonedaLiquidacionID, SUM(md.Monto) Monto
from Compensacion.MovimientoResultado MD
	join ResultadoFinal DF 
		on	Md.CuentaNeteoID = DF.CuentaNeteoID
			and md.CuentaRegistroID = df.CuentaRegistroID
			and Md.ContratoID = DF.ContratoID
			and MD.MonedaLiquidacionID = DF.MonedaLiquidacionID
			and md.TimeStamp = DF.TS
	JOIN Compensacion.SimulacionContrato C 
		on md.ContratoID = c.ContratoID
		inner join Personas.CuentaNeteoPublicacion net on md.cuentaneteoid = net.cuentaneteoid

where 
--Md.Fecha = @FECHA
     c.GrupoEscenarioID in (2,6,12,13,17,19)--13 
     --and md.CuentaNeteoID in (7666)
     --md.CuentaRegistroID in (78344)
	 --c.contratoid in (36153,38451,40406,41307,27706)
	 --and C.TipoContratoID = 2
	 and net.cuentaneteocodigo = '147197'
group by md.CuentaRegistroID ,md.CuentaNeteoID, md.ContratoID, C.TipoContratoID, C.GrupoEscenarioID ,md.MonedaLiquidacionID
having SUM(md.Monto)<> 0
ORDER BY CuentaRegistroID, md.ContratoID, md.MonedaLiquidacionID

/*
select CONVERT(DATETIME, DATEADD(DAY, CONVERT(INT, CONVERT(FLOAT,(TimeStamp * POWER(10.00000000000,-7) / 60 / 60 / 24) )), CONVERT(DATE, '0001-01-01'))) + CONVERT(DATETIME, (CONVERT(FLOAT,([TimeStamp] * POWER(10.00000000000,-7) / 60 / 60 / 24)) - FLOOR(CONVERT(FLOAT,([TimeStamp] * POWER(10.00000000000,-7) / 60 / 60 / 24))))) as FH
,*
from Compensacion.MovimientoResultado 
where Fecha = '20200825'
and CuentaNeteoID = 1586663
order by TimeStamp

select * from Sistema.Evento where EventoID = 'ID:SRVASROS02-22519-637329923072712646-1:0:1:8:18107'
select CONVERT(DATETIME, DATEADD(DAY, CONVERT(INT, CONVERT(FLOAT,(TimeStamp * POWER(10.00000000000,-7) / 60 / 60 / 24) )), CONVERT(DATE, '0001-01-01'))) + CONVERT(DATETIME, (CONVERT(FLOAT,([TimeStamp] * POWER(10.00000000000,-7) / 60 / 60 / 24)) - FLOOR(CONVERT(FLOAT,([TimeStamp] * POWER(10.00000000000,-7) / 60 / 60 / 24))))) as FH
,* from Registro.MovimientoOperacion where EventoID = 'ID:SRVASROS02-22519-637329923072712646-1:0:1:8:18107'
*/

