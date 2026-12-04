DECLARE @ultimosCartera TABLE (CuentaNeteoID INT, ContratoID INT, Signo NUMERIC , GrupoEscenarioID INT, Cantidad DECIMAL(18,5), PrecioPromedio DECIMAL(18,6), MontoEscenario DECIMAL(18,6), MontoDiferencia DECIMAL(18,6), ContratoDescripcion varchar(100))
DECLARE @carteraFinal TABLE (CuentaNeteoID INT, ContratoID INT, Signo NUMERIC , PrecioPromedio DECIMAL(18,6), GrupoEscenarioID INT, Cantidad DECIMAL(18,5),MontoEscenario DECIMAL(18,6), MontoDiferencia DECIMAL(18,6), ContratoDescripcion varchar(100) )

--declare @inicio table (cuentaNeteoID int, contratoID int, cantidad int)
--declare @fin table (cuentaNeteoID int, contratoID int, cantidad int)

--declare @ge int = 6

INSERT INTO @ultimosCartera 
select mc.CuentaNeteoID, mc.ContratoID, mc.Signo, c.GrupoEscenarioID ,mc.Cantidad, mc.PrecioPromedio, mc.MontoEscenario, mc.MontoDiferencia,c.ContratoDescripcion
from Compensacion.SimulacionCartera mc
	inner join Compensacion.SimulacionContrato c on mc.ContratoID = c.ContratoID --and c.Fecha = mc.Fecha
where --c.Fecha = @fecha and
GrupoEscenarioID in (2,6,12,13,14,17,19,24) --13, = @ge --and GrupoProductoID = 54

;WITH carteraFinal as (
select CuentaNeteoID, ContratoID, Signo, MAX(TimeStamp) TS
from Registro.MovimientoCartera 
--where Fecha = @fecha
group by CuentaNeteoID, ContratoID, signo
)
insert into @carteraFinal
select MC.CuentaNeteoID, MC.ContratoID, MC.Signo, MC.PrecioPromedio, c.GrupoEscenarioID, SUM(MC.Cantidad) Cantidad, 
       SUM(MC.MontoEscenario) MontoEscenario,  SUM(mc.MontoDiferencia) MontoDiferencia, c.ContratoDescripcion
from Registro.MovimientoCartera MC
	join carteraFinal CF 
		on MC.CuentaNeteoID = CF.CuentaNeteoID
					and MC.ContratoID = CF.ContratoID
					and MC.Signo = CF.Signo
					and MC.TimeStamp = CF.TS
	join Compensacion.SimulacionContrato c on c.ContratoID = mc.ContratoID
												--and c.Fecha = mc.Fecha
where-- MC.Fecha = @fecha
GrupoEscenarioID in (2,6,12,13,14,17,19,24) -- 13, = @ge --and GrupoProductoID = 54
group by MC.CuentaNeteoID, MC.ContratoID, MC.Signo, MC.PrecioPromedio, c.GrupoEscenarioID,c.ContratoDescripcion

--ESTA ES LA CONSULTA QUE SE COMPARA
select 
	ISNULL(cf.CuentaNeteoID, uc.CuentaNeteoID) CuentaNeteoID,
	ISNULL(cf.ContratoID, uc.ContratoID) ContratoID,
	--isnull(sc.FechaVencimiento, null) FechaVencimiento,
	ISNULL(cf.GrupoEscenarioID, uc.GrupoEscenarioID) GrupoEscenarioID,
	ISNULL(CF.Signo, uc.signo) Signo,
	ISNULL(cf.Cantidad, uc.cantidad) Cantidad,
	ISNULL(cf.PrecioPromedio, uc.PrecioPromedio) PrecioPromedio,
	ISNULL(cf.MontoEscenario, uc.MontoEscenario) MontoEscenario,
	ISNULL(cf.MontoDiferencia, uc.MontoDiferencia) MontoDiferencia,
	ISNULL(cf.ContratoDescripcion, uc.ContratoDescripcion) ContratoDescripcion
from @carteraFinal cf
	FULL OUTER JOIN @ultimosCartera uc
			on cf.CuentaNeteoID = uc.CuentaNeteoID
			and cf.ContratoID = uc.ContratoID
			and cf.Signo = uc.Signo
--join Compensacion.SimulacionContrato sc
--	on sc.ContratoID = cf.ContratoID
	inner join Personas.CuentaNeteoPublicacion net on ISNULL(cf.CuentaNeteoID, uc.CuentaNeteoID) = net.CuentaNeteoID
where 
--ISNULL(cf.CuentaNeteoID, uc.CuentaNeteoID) in (27047516)	and
--ISNULL(cf.ContratoID, uc.ContratoID) IN (25084) and 
ISNULL(cf.GrupoEscenarioID, uc.GrupoEscenarioID) in (2,6,12,13,14,17,19,24)--13, = @ge and
and ISNULL(cf.Cantidad, uc.cantidad) > 0
and net.CuentaNeteoCodigo = '147197'
order by CuentaNeteoID, ContratoID--, GrupoEscenarioID
, Signo

--select * from Personas.CuentaNeteoPublicacion where CuentaNeteoCodigo = '291748'