--select * from Registro.MovimientoOperacion where CuentaNeteoID = 825817
--select * from Compensacion.MovimientoPrecio where ContratoID = 18176

DECLARE @ultimosMargen TABLE (CuentaNeteoID INT, GrupoEscenarioID INT, GrupoProductoID INT, MonedaID INT, MontoEscenario DECIMAL(18,6), MontoProducto DECIMAL(18,6), MontoEntreProductos DECIMAL(18,6), MontoLpa DECIMAL(18,6), MontoContrato DECIMAL(18,6), MontoOtro DECIMAL(18,6),
									MontoInterTemporal DECIMAL(18,6), ValorIntrinsecoOpcion DECIMAL(18,6), MontoOpcion DECIMAL(18,6))
DECLARE @ultimosMargen_ TABLE (CuentaNeteoID INT, GrupoEscenarioID INT, MonedaID INT, MontoEscenario DECIMAL(18,6), MontoProducto DECIMAL(18,6), MontoEntreProductos DECIMAL(18,6), MontoLpa DECIMAL(18,6), MontoContrato DECIMAL(18,6), MontoOtro DECIMAL(18,6),
									MontoInterTemporal DECIMAL(18,6), ValorIntrinsecoOpcion DECIMAL(18,6), MontoOpcion DECIMAL(18,6))
DECLARE @MargenesFinal TABLE (CuentaNeteoID INT, GrupoEscenarioID INT, GrupoProductoID INT, MonedaID INT, MontoEscenario DECIMAL(18,6), MontoProducto DECIMAL(18,6), MontoEntreProductos DECIMAL(18,6), MontoLpa DECIMAL(18,6), MontoContrato DECIMAL(18,6), MontoOtro DECIMAL(18,6),
									MontoInterTemporal DECIMAL(18,6), ValorIntrinsecoOpcion DECIMAL(18,6), MontoOpcion DECIMAL(18,6))
DECLARE @MargenesFinal_ TABLE (CuentaNeteoID INT, GrupoEscenarioID INT, MonedaID INT, MontoEscenario DECIMAL(18,6), MontoProducto DECIMAL(18,6), MontoEntreProductos DECIMAL(18,6), MontoLpa DECIMAL(18,6), MontoContrato DECIMAL(18,6), MontoOtro DECIMAL(18,6),
									MontoInterTemporal DECIMAL(18,6), ValorIntrinsecoOpcion DECIMAL(18,6), MontoOpcion DECIMAL(18,6))

--DECLARE @ComparaMargenes TABLE (CuentaNeteoID INT, GrupoEscenarioID INT, MonedaID INT, MontoEscenario DECIMAL(18,6), MontoProducto DECIMAL(18,6), MontoEntreProductos DECIMAL(18,6), MontoLpa DECIMAL(18,6), MontoContrato DECIMAL(18,6), MontoOtro DECIMAL(18,6))

--DECLARE @grupoEscenarioID int = 6
--DECLARE @cta int = 4043

INSERT INTO @ultimosMargen
select CuentaNeteoID, GrupoEscenarioID, GrupoProductoID, MonedaID, MontoEscenario, MontoProducto, MontoEntreProductos, MontoLpa, MontoContrato, 
			MontoOtro,MontoIntertemporal, ValorIntrinsecoOpcion, MontoOpcion
from Compensacion.Margen
--WHERE GrupoEscenarioID = @grupoEscenarioID

insert into @ultimosMargen_ 
select CuentaNeteoID, GrupoEscenarioID, MonedaID, SUM(MontoEscenario) MontoEscenario, SUM(MontoProducto) MontoProducto, 
					SUM(MontoEntreProductos) MontoEntreProductos, SUM(MontoLpa) MontoLpa, SUM(MontoContrato) MontoContrato, 
					SUM(MontoOtro) MontoOtro,SUM(MontoInterTemporal) MontoInterTemporal, SUM(ValorIntrinsecoOpcion) ValorIntrinsecoOpcion,
					SUM(MontoOpcion) MontoOpcion
from @ultimosMargen 
group by  CuentaNeteoID, GrupoEscenarioID, MonedaID

;WITH ultimosMargenes as (
	select CuentaNeteoID, GrupoEscenarioID, GrupoProductoID, MonedaID, max(TimeStamp) TS
	from Compensacion.MovimientoMargen
	group by CuentaNeteoID, GrupoEscenarioID, GrupoProductoID, MonedaID
	)
	insert into @MargenesFinal
	select mm.CuentaNeteoID, mm.GrupoEscenarioID, MM.GrupoProductoID, mm.MonedaID, mm.MontoEscenario, mm.MontoProducto, mm.MontoEntreProductos, 
	mm.MontoLpa, mm.MontoContrato, mm.MontoOtro,MM.MontoIntertemporal,  MM.ValorIntrinsecoOpcion,MM.MontoOpcion
	from Compensacion.MovimientoMargen MM
		join ultimosMargenes ultimos on mm.CuentaNeteoID = ultimos.CuentaNeteoID
						and MM.GrupoEscenarioID = ultimos.GrupoEscenarioID
						--ANTES ERA SIN IS NULL, SE AGREGÓ POR MARGEN ADICIONAL SIN GRUPO DE PRODUCTO
						and isnull(mm.GrupoProductoID,0) = isnull(ultimos.GrupoProductoID,0)
						and MM.MonedaID = ultimos.MonedaID
						and mm.TimeStamp = ultimos.TS
						--and MM.MovimientoMargenID = ultimos.IDMaximo
	--where MM.GrupoEscenarioID = @grupoEscenarioID
	where MM.GrupoEscenarioID IN (2,6,12,13,17,19)--13
	order by MM.CuentaNeteoID, MM.GrupoEscenarioID, MM.MonedaID
	

insert into @MargenesFinal_
select CuentaNeteoID, GrupoEscenarioID, MonedaID, SUM(MontoEscenario) MontoEscenario, SUM(MontoProducto) MontoProducto, 
					SUM(MontoEntreProductos) MontoEntreProductos, SUM(MontoLpa) MontoLpa, SUM(MontoContrato) MontoContrato, 
					SUM(MontoOtro) MontoOtro,SUM(MontoInterTemporal) MontoInterTemporal, SUM(ValorIntrinsecoOpcion) ValorIntrinsecoOpcion,
					SUM(MontoOpcion) MontoOpcion
FROM @MargenesFinal 		
group by CuentaNeteoID, GrupoEscenarioID, MonedaID
order by CuentaNeteoID, GrupoEscenarioID, MonedaID

--INSERT INTO @ComparaMargenes
select 
	ISNULL(MF.CuentaNeteoID, UM.CuentaNeteoID) CuentaNeteoID,
	ISNULL(MF.grupoEscenarioID, UM.grupoEscenarioID) grupoEscenarioID,
	ISNULL(MF.MonedaID, UM.MonedaID) MonedaID,
	SUM(ISNULL(MF.MontoEscenario, UM.MontoEscenario)) MontoEscenario,
	SUM(ISNULL(MF.MontoProducto, UM.MontoProducto)) MontoProducto,
	SUM(ISNULL(MF.MontoEntreProductos, UM.MontoEntreProductos)) MontoEntreProducto,
	sUM(ISNULL(mf.MontoInterTemporal, UM.MontoInterTemporal)) MontoInterTemporal, 
	SUM(ISNULL(MF.MontoLpa, UM.MontoLpa)) MontoLpa,
	SUM(ISNULL(MF.MontoContrato, UM.MontoContrato)) MontoContrato,
	SUM(ISNULL(MF.MontoOtro, UM.MontoOtro)) MontoOtro,
	SUM(ISNULL(mf.ValorIntrinsecoOpcion, UM.ValorIntrinsecoOpcion)) ValorIntrinsecoOpcion,
	SUM(ISNULL(mf.MontoOpcion, UM.MontoOpcion)) MontoOpcion	
from @MargenesFinal MF
	FULL OUTER JOIN @ultimosMargen UM
			on MF.CuentaNeteoID = UM.CuentaNeteoID
			and MF.grupoEscenarioID = UM.grupoEscenarioID
			--ANTES ERA SIN IS NULL, SE AGREGÓ POR MARGEN ADICIONAL SIN GRUPO DE PRODUCTO
			and ISNULL(MF.GrupoProductoID,0) = ISNULL(UM.GrupoProductoID,0)
			and MF.MonedaID = UM.MonedaID
	inner join Personas.CuentaNeteoPublicacion net on net.CuentaNeteoID = ISNULL(MF.CuentaNeteoID, UM.CuentaNeteoID)
 where --ISNULL(MF.grupoEscenarioID, UM.grupoEscenarioID) = @grupoEscenarioID and
 --ISNULL(MF.CuentaNeteoID, UM.CuentaNeteoID) in  (7666) and
 ISNULL(MF.grupoEscenarioID, UM.grupoEscenarioID) IN (2,6,12,13,17,19)--13
 and net.CuentaNeteoCodigo = '147197'
 group by 
	ISNULL(MF.CuentaNeteoID, UM.CuentaNeteoID), 
	ISNULL(MF.grupoEscenarioID, UM.grupoEscenarioID),
	ISNULL(MF.MonedaID, UM.MonedaID)
having not (	
	SUM(ISNULL(MF.MontoEscenario, UM.MontoEscenario)) = 0
	AND SUM(ISNULL(MF.MontoProducto, UM.MontoProducto)) = 0
	AND SUM(ISNULL(MF.MontoEntreProductos, UM.MontoEntreProductos)) = 0
	AND	SUM(ISNULL(mf.MontoInterTemporal, UM.MontoInterTemporal)) = 0
	AND SUM(ISNULL(MF.MontoLpa, UM.MontoLpa)) = 0
	AND SUM(ISNULL(MF.MontoContrato, UM.MontoContrato)) = 0
	AND SUM(ISNULL(MF.MontoOtro, UM.MontoOtro)) = 0
	AND SUM(ISNULL(mf.ValorIntrinsecoOpcion, UM.ValorIntrinsecoOpcion)) = 0
	AND SUM(ISNULL(mf.MontoOpcion, UM.MontoOpcion)) = 0
	) 
order by CuentaNeteoID, grupoEscenarioID, MonedaID 

/*
select * from Compensacion.SimulacionCartera ca
join Compensacion.SimulacionContrato co on ca.ContratoID=co.ContratoID
where GrupoEscenarioID=@grupoEscenarioID
--and CuentaNeteoID=@cta


select * from Compensacion.Margen
where GrupoEscenarioID= @grupoEscenarioID
--and CuentaNeteoID=@cta

select * from Compensacion.MovimientoMargen
where GrupoEscenarioID= @grupoEscenarioID
--and EventoID = 'ID:XSRVASROS03-64885-637492412663372596-1:0:1:3:7'
--and CuentaNeteoID=@cta
order by timestamp
*/
--select P.MiembroCompensadorID, P.MiembroCompensadorDescripcion, m.* from @ComparaMargenes m
--JOIN Personas.CuentaNeteoPublicacion N ON N.CuentaNeteoID = M.CuentaNeteoID
--JOIN Personas.MiembroCompensadorPublicacion P ON N.MiembroCompensadorID = P.MiembroCompensadorID 
--order by MiembroCompensadorID


--insert into @FINAL
--SELECT 
--	P.MiembroCompensadorID,
--	GrupoEscenarioID,
--	PrimerLimite,
--	SegundoLimite,
--	TercerLimite,
--	sum(MontoEscenario+MontoProducto+MontoEntreProductos+MontoContrato+MontoLpa+MontoOtro) as MontoTotal

--FROM @ComparaMargenes M
--JOIN Personas.CuentaNeteoPublicacion N ON N.CuentaNeteoID = M.CuentaNeteoID
--JOIN Personas.MiembroCompensadorPublicacion P ON N.MiembroCompensadorID = P.MiembroCompensadorID 
--group by p.MiembroCompensadorID, GrupoEscenarioID, PrimerLimite,	SegundoLimite,	TercerLimite


--SELECT 
--	F.MCID MiembreCompensadorID,
--	MiembroCompensadorCodigo,
--	MiembroCompensadorDescripcion,
--	PrimerLimite,
--	SegundoLimite,
--	TercerLimite,
--	/*CASE 
--		WHEN F.MargenTotal > TercerLimite THEN 'LOP 3'
--		WHEN F.MargenTotal <= TercerLimite AND F.MargenTotal > SegundoLimite THEN 'LOP 2'
--		WHEN F.MargenTotal <= SegundoLimite AND F.MargenTotal > PrimerLimite THEN 'LOP 1'
--		--WHEN F.MargenTotal < PrimerLimite THEN 'SIN LOP'
--	END AS ESTADO_LOP,*/
--	ABS(SUM(F.MargenTotal)) AS MargenTotal
--FROM @FINAL F
--JOIN Personas.MiembroCompensadorPublicacion P ON F.MCID=P.MiembroCompensadorID
--GROUP BY 	F.MCID,	MiembroCompensadorCodigo,	MiembroCompensadorDescripcion,	PrimerLimite,	SegundoLimite,	TercerLimite
--ORDER BY f.MCID

/*
	select * from General.MovimientoCotizacion

	select * from Compensacion.Margen
	where GrupoEscenarioID=13 
	and CuentaNeteoID=1032

	select * from Compensacion.MovimientoMargen
	where GrupoEscenarioID=13 
	--and EventoID = 'ID:XSRVASROS03-64885-637492412663372596-1:0:1:3:7'
	and CuentaNeteoID=1032
	order by timestamp

	select * from Compensacion.Margen
	where GrupoEscenarioID=12
		and CuentaNeteoID=16809
	
select * from Compensacion.MovimientoMargen
	where GrupoEscenarioID=12
		and CuentaNeteoID=16809
	order by timestamp

*/
