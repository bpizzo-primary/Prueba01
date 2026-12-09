--CLEARING
/*
select * from General.Proceso 
where TipoProcesoID = 2 and CAST(Fecha as date) = '20230608'

select * from General.Proceso  order by procesoid desc
*/

/* De los procesos anteriores hay que buscar el más viejo hasta las 22 hs, aproximadamente 
se realiza entre las 18 y 19 hs., para que la consulta sea general no se filtra por cuenta
ni escenario pero si se desea se puede filtrar por grupos de escenario 2,6,12*/

--diferencias 
select dif.CuentaNeteoID, GrupoEscenarioID, MonedaLiquidacionID, Monto 
from Compensacion.Diferencia dif
inner join Personas.CuentaNeteo net on dif.CuentaNeteoID = net.CuentaNeteoID
where ProcesoID = 394667
--and CuentaNeteoID IN  (7612367,7696149)
AND grupoEscenarioID in (2,6,12,13,17,19)--13
and Monto <> 0
and net.CuentaNeteoCodigo = '147197'
order by dif.CuentaNeteoID, GrupoEscenarioID, MonedaLiquidacionID

