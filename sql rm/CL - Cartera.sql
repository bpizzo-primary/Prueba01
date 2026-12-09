
--select * from General.Proceso(nolock) where TipoProcesoID IN (2) and CAST(Fecha as date) = '20261117' order by procesoid
select * from Personas.CuentaNeteo where cuentaneteocodigo = '147197'

select sc.CuentaNeteoID,c.contratoID,
	c.GrupoEscenarioID, --co.TipoContratoID, co.ContratoDescripcion, c.FechaSimulacion,
	CASE WHEN sc.TipoOperacionID IN (1,11,14,15) THEN 1 ELSE -1 END TipoOperacionID,
	sc.Cantidad, 
	--sc.PrecioPromedio ,
	REPLACE(sc.PrecioPromedio, ',','.') PrecioPromedioReplace, sc.MontoEscenario, sc.MontoDiferencia
from Compensacion.SimulacionCartera sc
inner join Compensacion.SimulacionContrato c on sc.SimulacionContratoID = c.SimulacionContratoID
--inner join Productos.Contrato co on co.ContratoID = c.ContratoID
where ProcesoID = 395038
--and c.ContratoID IN (25084)
and CuentaNeteoID IN (5508596)
and c.GrupoEscenarioID in(2,6,12,13,14,17,19,24)--13
and Cantidad <> 0
order by sc.CuentaNeteoID,c.contratoID,  c.GrupoEscenarioID, TipoOperacionID--, c.FechaSimulacion desc
