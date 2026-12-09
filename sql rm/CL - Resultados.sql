--resultados Clearing
declare
@pfecha as date = '20261013'

select Resultado.CuentaRegistroID, Resultado.ContratoID, --c.TipoContratoID, 
ParametroContrato.GrupoEscenarioID, 
Resultado.MonedaID, SUM(Resultado.Importe) Importe
from Registro.Resultado
	join Compensacion.ParametroContrato on Resultado.ContratoID = ParametroContrato.ContratoID
	join Productos.Contrato c on c.ContratoID = ParametroContrato.ContratoID
	inner join personas.cuentaregistro reg on reg.cuentaregistroid = resultado.cuentaregistroid
	inner join personas.cuentaneteo net on net.cuentaneteoid = reg.cuentaneteoid
where FechaCancelacion = @pfecha 
--and CuentaRegistroID in (187263,187810)
--and ParametroContrato.ContratoID in (36153,38451,40406,41307,27706)
and ParametroContrato.GrupoEscenarioID in (2,12,6,13,17,19)--13
--and c.TipoContratoID = 2
group by Resultado.CuentaRegistroID, Resultado.ContratoID, --c.TipoContratoID, 
ParametroContrato.GrupoEscenarioID
,Resultado.MonedaID
having SUM(Resultado.Importe) <> 0
ORDER BY CuentaRegistroID, resultado.ContratoID, MonedaID ,Importe



/*
select * from Registro.OperacionCartera
where OperacionCarteraID in (16665902
,16670817
,16670846
,16670848
)

select * from Registro.AccionOperacion where AccionOperacionID in (73725,73727)
select * from Sistema.TipoAccionOperacion where TipoAccionOperacionID = 19

select * from Registro.CancelacionCartera
 where --Fecha = '20200821' and 
 OperacionCarteraVentaID in (16670817,16670846,16670848)

 select * from Registro.CancelacionCartera
 where Fecha = '20200821' and 
 OperacionCarteraCompraID in (16667328)
 */

 --select * from Personas.CuentaNeteo where CuentaNeteoCodigo = '78072'
 --select * from Personas.CuentaNeteo where CuentaNeteoDescripcion like '%MKM AGRO%'
 --select * from Personas.CuentaRegistro where CuentaNeteoID = 1765161
 
