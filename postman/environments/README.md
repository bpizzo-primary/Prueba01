# Environments de Postman — QA Risk Manager (`RM`)

En esta carpeta se encuentran los **5 environments** necesarios para ejecutar la colección [RM - Objetivos.postman_collection 25-11-26.json](../RM%20-%20Objetivos.postman_collection%2025-11-26.json).

> [!IMPORTANT]
> Por seguridad, los valores de `pass`, `tok` y `Token` se versionan vacíos (`""`) y marcados como `secret`. Completalos localmente en Postman luego de importar cada environment.

| Environment | Archivo | Uso principal en la colección | Variables incluidas |
| :--- | :--- | :--- | :--- |
| `RM - TEST - ADMIN` | [RM - TEST - ADMIN.postman_environment.json](RM%20-%20TEST%20-%20ADMIN.postman_environment.json) | `APIBO` (perfil Administrador) | `user` (`QAWSBPIZZO`), `pass` *(completar)*, `tok` *(auto)*, `IP-Environment` (`apibo.testing.acsa`) |
| `RM - TEST - CEL` | [RM - TEST - CEL.postman_environment.json](RM%20-%20TEST%20-%20CEL.postman_environment.json) | `APIBO` (perfil CEL) | `user` (`QAWSBPIZZOCEL`), `pass` *(completar)*, `tok` *(auto)*, `IP-Environment` (`apibo.testing.acsa`) |
| `RM - TEST - MC` | [RM - TEST - MC.postman_environment.json](RM%20-%20TEST%20-%20MC.postman_environment.json) | `APIBO` (perfil Miembro Compensador) | `user` (`QAWSBPIZZOMC`), `pass` *(completar)*, `tok` *(auto)*, `IP-Environment` (`apibo.testing.acsa`) |
| `Simulaciones TEST` | [Simulaciones TEST.postman_environment.json](Simulaciones%20TEST.postman_environment.json) | `AP5 - Modo Simulación` | `IP-Environment` (`http://192.168.99.56:9098`), `ContratoId`, `Precio`, `Rango`, `Usuario`, `MCCod`, `NeteoId` |
| `Controles - Riesgos - TEST` | [Controles - Riesgos - TEST.postman_environment.json](Controles%20-%20Riesgos%20-%20TEST.postman_environment.json) | `AP5 - Modo normal` y `Dashboard` (incl. `Controles`) | `IP-Environment` (`https://rm4api.testing.acsa:8099`), `Token` *(completar)*, `IP-Environment-PBP` *(completar para endpoints PBP)* |
