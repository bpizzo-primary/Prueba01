/*
select distinct( ProcesoID)
from Compensacion.Margen
where CAST(Fecha AS date) = '20230203'
order by ProcesoID

select * from General.Proceso
where CAST(Fecha AS date) = '20261013' and tipoProcesoID=2
order by ProcesoID
*/

select 
	margen.CuentaNeteoID,
	GrupoEscenarioID,
	MonedaID,
--	ProcesoID,
	SUM(isnull(MontoEscenario,0)) MontoEscenario,
	SUM(isnull(MontoProducto,0)) MontoProducto,
	SUM(isnull(MontoEntreProductos,0)) MontoEntreProductos,
	SUM(isnull(MontoIntertemporal,0)) MontoIntertemporal,
	SUM(isnull(MontoLpa,0)) MontoLpa,
	SUM(isnull(MontoContrato,0)) MontoContrato,
	SUM(isnull(MontoOtro,0)) MontoOtro,
	SUM(isnull(ValorIntrinsecoOpcion,0)) ValorIntrinsecoOpcion,
	SUM(isnull(MontoOpcion,0)) MontoOpcion
from Compensacion.Margen
inner join Personas.CuentaNeteo net on net.CuentaNeteoID = margen.CuentaNeteoID
where ProcesoID = 394667 --172531,172539
--convert(date, Fecha) = '20200228' --@fechaAnalisis
--and GrupoProductoID is not null
--and CuentaNeteoID IN  (1161508)
and GrupoEscenarioID  IN (2,6,12,13,17,19)--13 
and net.CuentaNeteoCodigo = '147197'
group by margen.CuentaNeteoID, GrupoEscenarioID, MonedaID--, ProcesoID
having 
	SUM(isnull(MontoEscenario,0)) <> 0  OR
	SUM(isnull(MontoProducto,0)) <> 0 OR
	SUM(isnull(MontoEntreProductos,0)) <> 0 OR
	SUM(isnull(MontoIntertemporal,0)) <> 0 OR
	SUM(isnull(MontoOpcion,0)) <> 0 OR
	SUM(isnull(MontoLpa,0)) <> 0 OR
	SUM(isnull(MontoContrato,0)) <> 0 OR
	SUM(isnull(MontoOtro,0)) <> 0 OR
	SUM(isnull(ValorIntrinsecoOpcion,0)) <> 0 OR
	SUM(isnull(ValorNetoOpcion,0)) <> 0
order by margen.CuentaNeteoID, GrupoEscenarioID, MonedaID

--select * from Compensacion.Margen
--where CuentaNeteoID=1032
--order by Fecha desc

--select * from Productos.ContratoAFijar
--where ContratoID =26163