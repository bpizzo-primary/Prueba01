-- Primas Clearing
declare 
@pfecha as date = '20261013'
/*
SELECT [CuentaRegistroID]
     ,Prima.[ContratoID]	
	 ,ParametroContrato.GrupoEscenarioID
     ,[MonedaID]
     ,[Importe]
 FROM [Registro].[Prima]
	JOIN Compensacion.ParametroContrato on Prima.ContratoID = ParametroContrato.ContratoID
 WHERE [FechaOperacion] = @pfecha 
 	--AND ParametroContrato.GrupoEscenarioID = 2
 and Importe <> 0
 --and CuentaRegistroID = 40552
 order by CuentaRegistroID, Prima.contratoID
 */

SELECT prima.CuentaRegistroID
     ,Prima.[ContratoID]	
	 ,ParametroContrato.GrupoEscenarioID
     ,[MonedaID]
     ,sum([Importe])
 FROM [Registro].[Prima]
	JOIN Compensacion.ParametroContrato on Prima.ContratoID = ParametroContrato.ContratoID
    inner join personas.CuentaRegistro reg on prima.CuentaRegistroID = reg.CuentaRegistroID
    inner join Personas.CuentaNeteo net on reg.CuentaNeteoID = net.CuentaNeteoID
 WHERE [FechaOperacion] = @pfecha 
 	AND ParametroContrato.GrupoEscenarioID in (2,6,12,13,17,19)--13
 and Importe <> 0
 --and CuentaRegistroID in (187263,187810)
 and net.CuentaNeteoCodigo = '147197'
  group by prima.CuentaRegistroID,prima.ContratoID,GrupoEscenarioID,MonedaID
 order by prima.CuentaRegistroID, Prima.contratoID

 --select * from General.Proceso order by ProcesoID desc

