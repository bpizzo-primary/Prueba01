# Documento de Objetivos Laborales 2026 — QA Risk Manager (RM)

- **Módulo:** Risk Manager (`RM`)
- **Fecha de generación:** `04/12/2026`
- **Fecha límite de cumplimiento:** `31/12/2026`
- **Fuentes utilizadas (exclusivamente material compartido):**
  1. Imagen con la definición de los **5 objetivos laborales**.
  2. Colección de Postman `RM - Objetivos` ([RM - Objetivos.postman_collection 25-11-26.json](postman/RM%20-%20Objetivos.postman_collection%2025-11-26.json), `id`: `63e531e1-296a-4d56-a19d-a59aec0ba83d`), detalle individual por endpoint ([postman/endpoints/README.md](postman/endpoints/README.md)) y **5 environments de prueba** sanitizados ([postman/environments/README.md](postman/environments/README.md)).
  3. Carpeta con **14 consultas SQL** ([sql rm/](sql%20rm/)).

> [!NOTE]
> Este documento fue generado desde cero utilizando únicamente los objetivos, la colección de Postman y las consultas SQL compartidas. En los casos donde la definición original presenta parámetros faltantes (Objetivos #2 y #3) o donde la evidencia operativa no forma parte de los archivos compartidos (Objetivos #1 y #4), se señalan explícitamente los campos a completar antes del cierre del **31/12/2026**.

---

## 1. Resumen Ejecutivo

| # | Objetivo (según definición compartida) | Meta | Evidencia observada en el material compartido | Estado / Observaciones | Datos a completar para cierre |
| :-: | :--- | :---: | :--- | :--- | :--- |
| **1** | Diseñar y ejecutar el 100% de las pruebas de regresión e integración en RM para los releases asignados antes del 31/12/2026. | `100%` | No se adjuntaron registros de releases ni ejecuciones de regresión en este paquete. | **Pendiente de carga de evidencia** | Listado de releases asignados, casos diseñados/ejecutados y porcentaje de cierre. |
| **2** | Implementar validaciones automatizadas en *[herramienta]* para el 70% de las APIs críticas de RM antes del 31/12/2026. | `70%` | Colección Postman `RM - Objetivos`: **113 requests** (`104` rutas únicas), **112 con scripts `pm.test`** (**99,1%** de la colección). | **Evidencia sólida en Postman** *(enunciado original omite la herramienta luego de "en")* | Confirmar herramienta en el texto (`Postman` / `Newman`) y validar el total de APIs críticas de RM (denominador del `70%`). |
| **3** | Mejorar las consultas SQL de validación de datos en RM reduciendo en *[X%]* el tiempo de preparación de datos de prueba antes del 31/12/2026. | *[X%]* | **14 scripts SQL** estructurados por dominio (`6` Clearing, `7` Riesgo, `1` Saldos) con optimizaciones para conciliación y filtrado por `CuentaNeteoCodigo`. | **Scripts entregados; falta métrica** *(enunciado original omite el valor luego de "reduciendo en")* | Definir el `%` o tiempo objetivo y registrar tiempos comparativos **antes vs. después**. |
| **4** | Mantener antes del 31/12/2026 una tasa de escape de defectos a producción inferior al 5% en el módulo de RM. | `< 5%` | No se adjuntaron registros de defectos QA/Producción en este paquete. | **Pendiente de carga de métricas** | Total de defectos detectados en QA, defectos escapados a PROD y fórmula acordada. |
| **5** | Documentar en la wiki el 100% de las colecciones de API y consultas SQL clave creadas antes del 31/12/2026. | `100%` | Inventario técnico completo relevado: **1 colección Postman (113 requests)** y **14 consultas SQL clave** (listado en Anexos A y B). | **Base documental lista para publicar** | Publicar/actualizar las páginas correspondientes en la wiki y registrar los enlaces finales. |

---

## 2. Detalle por Objetivo

### Objetivo 1 — Pruebas de Regresión e Integración en RM
> **Texto original:** *"Diseñar y ejecutar el 100% de las pruebas de regresión e integración en RM para los releases asignados antes del 31/12/2026."*

- **Criterio de cumplimiento:** `100%` de diseño y ejecución sobre los releases de RM asignados hasta el `31/12/2026`.
- **Situación según el material compartido:** No se incluyeron archivos de releases, planes de prueba ni reportes de ejecución en el material provisto.
- **Planilla de registro para completar:**

| Release / Sprint RM | Alcance (Regresión / Integración) | Casos diseñados | Casos ejecutados | Cobertura (`%`) | Estado | Evidencia / Enlace |
| :--- | :--- | :-: | :-: | :-: | :--- | :--- |
| *(Completar release)* | | | | | | |
| *(Completar release)* | | | | | | |

---

### Objetivo 2 — Validaciones Automatizadas en APIs Críticas de RM
> **Texto original:** *"Implementar validaciones automatizadas en para el 70% de las APIs críticas de RM antes del 31/12/2026."*  
> **Observación de redacción:** Falta especificar la herramienta entre *"en"* y *"para"*. De acuerdo con la colección compartida, la herramienta utilizada es **Postman** (ejecutable localmente o vía **Newman**).

#### Evidencia técnica observada en `RM - Objetivos.postman_collection 25-11-26`
- **Volumen total de la colección:** **113 requests** distribuidos en **4 carpetas principales** (`111 GET` y `2 POST`), abarcando **104 combinaciones únicas de host + ruta**.
- **Cobertura de tests automatizados dentro de la colección:**
  - **112 de 113 requests (`99,1%`)** poseen bloque `test` con aserciones `pm.test(...)`.
  - **111 requests** validan **3 reglas automáticas**:
    1. Ausencia de propiedad `error` en el JSON de respuesta (`pm.expect(jsonData).to.not.have.property('error')`).
    2. Código HTTP de éxito `2xx` (`pm.response.to.be.success`).
    3. Tiempo de respuesta bajo SLA: `< 5000 ms` en **110 requests** y `< 10000 ms` en **1 request** (`AP5 - Modo normal / Pantallas / api/carteraescenario`).
  - **1 request** (`AP5 - Modo Simulación / PostSimulacionIniciar`) valida **2 reglas automáticas** (`2xx` y `< 5000 ms`, sin aserción de propiedad `error` en JSON).
  - **1 request sin tests (`0,9%`):** `AP5 - Modo Simulación / PostSimulacionCerrar` (`POST {{IP-Environment}}/api/simulacion`).
- **Automatización de flujo y pre-condiciones:**
  - `APIBO / AuthToken (autenticación)` extrae `respuesta.Value` y guarda automáticamente la variable de entorno `tok`.
  - Los **8 GET de `AP5 - Modo Simulación`** (`GetSimulacion`, `GetCartera`, `GetDRP`, `GetMargenes`, `GetSaldosFinalidad`, `GetLOPALyC`, `GRÁFICOS`, `GetDatosOriginales`) incluyen un script `prerequest` activo con espera de **30 segundos** (`setTimeout(..., 30000)`) para dar tiempo al procesamiento de la simulación antes de consultar resultados.
  - Los GET de `APIBO` incluyen un script `prerequest` de 60 segundos actualmente comentado.
- **Variables de entorno parametrizadas (`14`) y environments (`5`):** `IP-Environment`, `IP-Environment-PBP`, `user`, `pass`, `tok`, `Token`, `token`, `Usuario`, `MCCod`, `CELId`, `NeteoId`, `ContratoId`, `Precio`, `Rango` — distribuidas en los **5 environments** versionados sin secretos en [postman/environments/README.md](postman/environments/README.md) (`RM - TEST - ADMIN`, `RM - TEST - CEL`, `RM - TEST - MC`, `Simulaciones TEST` y `Controles - Riesgos - TEST`).

> [!IMPORTANT]
> En la colección conviven `{{tok}}` (usado en `Authorization: Token {{tok}}` dentro de `APIBO`), `{{Token}}` (en rutas de `Dashboard`) y un nombre de request con `{{token}}` en minúscula (`api/interesabierto/{{token}}/getfiltersneteo`, cuya URL usa `{{Token}}`). Conviene unificar el naming en el environment antes de ejecutar toda la colección en runner/Newman.

#### Distribución por módulo/carpeta

| Carpeta / Subcarpeta | Total requests | Con `pm.test` | Sin `pm.test` | Dominio / Cobertura funcional |
| :--- | :-: | :-: | :-: | :--- |
| **APIBO** | 8 | 8 | 0 | Autenticación (`AuthToken`) y endpoints `/Risk/*` (parámetros, escenarios, márgenes, balances, reportes) |
| **AP5 - Modo Simulación** | 10 | 9 | 1 | Inicio/cierre de simulación (`POST /api/simulacion`) y consultas simuladas con espera de 30s |
| **AP5 - Modo normal — Filtros** | 11 | 11 | 0 | Catálogos y filtros de AP5 (`miembrocompensador`, `cuentacompensacion`, `cuentaneteo`, `entidadbursatil`, `finalidad`, `contrato`, `moneda`, etc.) |
| **AP5 - Modo normal — Pantallas** | 20 | 20 | 0 | `Dash RM en AP5` (`4`) + consultas operativas de caución, LOP comitente, cartera, precios, DRP, márgenes, saldos y parametría (`16`) |
| **Dashboard — Interés Abierto** | 12 | 12 | 0 | Detalle, por cuenta, filtros y drill-downs ALyC / Comitente (bruto y neto, comprado y vendido) |
| **Dashboard — Volumen Operado** | 6 | 6 | 0 | Detalle 1er nivel, por cuenta, por ALyC, por Comitente y filtros |
| **Dashboard — Márgenes y Activos** | 6 | 6 | 0 | Caché de márgenes activos y filtros por ALyC, CIM y Cuenta de Neteo |
| **Dashboard — Variación Precios** | 2 | 2 | 0 | Variaciones de precio por producto y por contrato |
| **Dashboard — Saldo Deudor** | 5 | 5 | 0 | Opciones de filtro, saldo actual, total proyectado, DRP proyectado y saldo MTM |
| **Dashboard — LOP Comitente** | 9 | 9 | 0 | Saldos consolidados, inicio ALyC/CEL, filtros, drill-downs y cortes LOP 13 hs |
| **Dashboard — Otras Notificaciones** | 3 | 3 | 0 | Márgenes LPA y garantía inicial ALyC (resumen y detalle) |
| **Dashboard — Cauciones** | 1 | 1 | 0 | Detalle de cauciones por cuenta de neteo |
| **Dashboard — Solicitudes de Extracción** | 8 | 8 | 0 | Flujo por ALyC, CIM, Neteo, mensajes y filtros asociados |
| **Dashboard — Controles** | 12 | 12 | 0 | Cruce comparativo entre **PBP** (`5` endpoints en `{{IP-Environment-PBP}}/compensacion/*`) y **RM** (`7` endpoints en `{{IP-Environment}}/api/*`) |
| **Total** | **113** | **112** | **1** | **99,1% de los requests de la colección automatizados** |

#### Acciones de cierre al 31/12/2026
- [ ] Completar la herramienta en el enunciado del objetivo (`Postman`).
- [ ] Agregar aserciones `pm.test` a `PostSimulacionCerrar` (y la aserción de ausencia de `error` en `PostSimulacionIniciar` si aplica).
- [ ] Documentar el **inventario total de APIs críticas de RM** (denominador) para dejar asentado el `%` exacto frente al umbral del `70%` (`APIs críticas automatizadas / Total APIs críticas >= 70%`).

---

### Objetivo 3 — Mejora de Consultas SQL de Validación y Preparación de Datos
> **Texto original:** *"Mejorar las consultas SQL de validación de datos en RM reduciendo en el tiempo de preparación de datos de prueba antes del 31/12/2026."*  
> **Observación de redacción:** Falta el porcentaje o magnitud de reducción entre *"reduciendo en"* y *"el tiempo"*.

#### Evidencia técnica observada en los 14 scripts SQL compartidos
Las consultas entregadas cubren de forma integral la validación de datos entre **Clearing (`CL - *`)**, **Riesgo (`Riesgo - *`)** y **Saldos de Integración (`RM - *`)**:

1. **Bloque Clearing (`6` scripts):** [CL - Cartera.sql](sql%20rm/CL%20-%20Cartera.sql), [CL - Cauciones.sql](sql%20rm/CL%20-%20Cauciones.sql), [CL - Diferencias.sql](sql%20rm/CL%20-%20Diferencias.sql), [CL - Margenes NUEVO.sql](sql%20rm/CL%20-%20Margenes%20NUEVO.sql), [CL - Primas.sql](sql%20rm/CL%20-%20Primas.sql), [CL - Resultados.sql](sql%20rm/CL%20-%20Resultados.sql).
2. **Bloque Riesgo (`7` scripts):** [Riesgo - Carteras.sql](sql%20rm/Riesgo%20-%20Carteras.sql), [Riesgo - Cauciones AP5.sql](sql%20rm/Riesgo%20-%20Cauciones%20AP5.sql), [Riesgo - Cauciones Comp PBP.sql](sql%20rm/Riesgo%20-%20Cauciones%20Comp%20PBP.sql), [Riesgo - Diferencias.sql](sql%20rm/Riesgo%20-%20Diferencias.sql), [Riesgo - Margenes NUEVO.sql](sql%20rm/Riesgo%20-%20Margenes%20NUEVO.sql), [Riesgo - Primas.sql](sql%20rm/Riesgo%20-%20Primas.sql), [Riesgo - Resultados.sql](sql%20rm/Riesgo%20-%20Resultados.sql).
3. **Bloque Saldos (`1` script):** [RM - Saldos por cuenta.sql](sql%20rm/RM%20-%20Saldos%20por%20cuenta.sql).

#### Mejoras de diseño identificadas directamente en los scripts
- **Filtrado directo por código legible de cuenta (`CuentaNeteoCodigo`):** En lugar de requerir búsquedas previas de IDs internos, las consultas incorporan `INNER JOIN` con `Personas.CuentaNeteo` (en Clearing) o `Personas.CuentaNeteoPublicacion` (en Riesgo/Saldos).
- **Consolidación en una única consulta de foto inicial + movimientos incrementales:** Las consultas `Riesgo - Carteras.sql`, `Riesgo - Cauciones AP5.sql`, `Riesgo - Cauciones Comp PBP.sql`, `Riesgo - Diferencias.sql` y `Riesgo - Margenes NUEVO.sql` combinan la tabla de estado inicial con la tabla de movimientos filtrada por `MAX(TimeStamp)` mediante `CTEs` y `FULL OUTER JOIN`.
- **Resolución determinística del último saldo con `ROW_NUMBER()`:** `RM - Saldos por cuenta.sql` unifica `Integracion.SaldoCuentaCorriente` (`PrioridadOrigen = 0`) con `Integracion.MovimientoSaldo` (`PrioridadOrigen = 1`) y obtiene el registro vigente en una sola pasada (`rn = 1` ordenado por `TimeStamp DESC, PrioridadOrigen DESC`).
- **Normalización y casos de borde ya resueltos en la query:**
  - Manejo de margen adicional sin grupo de producto mediante `ISNULL(GrupoProductoID, 0)` en `Riesgo - Margenes NUEVO.sql`.
  - Conversión de formato numérico (`REPLACE(sc.PrecioPromedio, ',', '.')`) y signos (`1 / -1`) en `CL - Cartera.sql`.
  - Cálculo de inversión de signos (`FactorInversion`) y agregación con `CTEs` (`DatosBase`, `SumaPorCuenta`) en `CL - Cauciones.sql`.
  - Pares simétricos **Clearing vs. Riesgo** (Carteras, Cauciones, Diferencias, Márgenes, Primas y Resultados) con filtros alineados de `GrupoEscenarioID` y exclusión de importes en cero (`<> 0`), listos para conciliación directa.

#### Tabla de medición de tiempos (completar manualmente)

| Grupo / Script SQL | Propósito en preparación/validación de datos | Tiempo antes (min) | Tiempo después (min) | Reducción (`%`) |
| :--- | :--- | :-: | :-: | :-: |
| `CL - Cartera.sql` / `Riesgo - Carteras.sql` | Validación y conciliación de carteras Clearing vs. Riesgo | *(completar)* | *(completar)* | *(completar)* |
| `CL - Cauciones.sql` / `Riesgo - Cauciones AP5.sql` / `Riesgo - Cauciones Comp PBP.sql` | Validación de cauciones en Clearing, AP5 y comparación PBP | *(completar)* | *(completar)* | *(completar)* |
| `CL - Diferencias.sql` / `Riesgo - Diferencias.sql` | Conciliación de diferencias por grupo de escenario y moneda | *(completar)* | *(completar)* | *(completar)* |
| `CL - Margenes NUEVO.sql` / `Riesgo - Margenes NUEVO.sql` | Validación desagregada de márgenes (escenario, producto, LPA, opciones, etc.) | *(completar)* | *(completar)* | *(completar)* |
| `CL - Primas.sql` / `Riesgo - Primas.sql` | Control de primas por cuenta de registro y contrato | *(completar)* | *(completar)* | *(completar)* |
| `CL - Resultados.sql` / `Riesgo - Resultados.sql` | Control de resultados por cuenta de registro, contrato y moneda | *(completar)* | *(completar)* | *(completar)* |
| `RM - Saldos por cuenta.sql` | Obtención del último saldo verificado/no verificado por cuenta y finalidad | *(completar)* | *(completar)* | *(completar)* |

---

### Objetivo 4 — Tasa de Escape de Defectos a Producción `< 5%`
> **Texto original:** *"Mantener antes del 31/12/2026 una tasa de escape de defectos a producción inferior al 5% en el módulo de RM."*

- **Meta:** Tasa de escape `< 5%`.
- **Fórmula estándar de referencia:**
  $$\text{Tasa de escape (\%)} = \frac{\text{Defectos escapados a Producción en RM}}{\text{Total de defectos en RM (QA + Producción)}} \times 100$$
- **Situación según el material compartido:** No se incluyeron listados de defectos de QA ni incidentes de Producción en los archivos provistos.
- **Datos a completar para el cierre al 31/12/2026:**
  - **Defectos detectados en QA / Pre-Producción (`RM`):** *(completar cantidad)*
  - **Defectos detectados en Producción (`RM`):** *(completar cantidad)*
  - **Total de defectos del período:** *(completar cantidad)*
  - **Tasa de escape calculada (`%`):** *(completar `%`)*

---

### Objetivo 5 — Documentación en la Wiki (100% Colecciones API y SQL Clave)
> **Texto original:** *"Documentar en la wiki el 100% de las colecciones de API y consultas SQL clave creadas antes del 31/12/2026."*

- **Inventario total identificado en el material compartido (alcance 100%):**
  - **Colecciones de API:** **1 colección** (`RM - Objetivos`, con **113 requests** en **4 carpetas**: `APIBO`, `AP5 - Modo Simulación`, `AP5 - Modo normal`, `Dashboard`).
  - **Consultas SQL clave:** **14 scripts `.sql`** (`6` de Clearing, `7` de Riesgo, `1` de Saldos).
- **Aporte de este documento:** Los **Anexos A y B** estructuran el 100% de los endpoints y consultas SQL compartidas para facilitar su publicación directa en la wiki.
- **Checklist de cierre al 31/12/2026:**
  - [ ] Publicar en la wiki la página de la colección de Postman `RM - Objetivos` (con guía de variables de entorno y detalle de carpetas/endpoints del Anexo A).
  - [ ] Publicar en la wiki el catálogo de las **14 consultas SQL clave** (propósito, tablas fuente y parámetros de filtro del Anexo B + bloques SQL).
  - [ ] Verificar que no existan otras colecciones o consultas clave creadas en 2026 fuera de este paquete antes de dar el `100%` como cerrado.

---

## Anexo A — Inventario Completo de la Colección Postman `RM - Objetivos` (113 Requests)

> Fuente: [RM - Objetivos.postman_collection 25-11-26.json](postman/RM%20-%20Objetivos.postman_collection%2025-11-26.json) | Índice por endpoint: [postman/endpoints/README.md](postman/endpoints/README.md)  
> Nota: Salvo indicación contraria, todos los requests tienen `3` aserciones (`!error`, `2xx`, tiempo `< 5000 ms`).

### A.1. `APIBO` (`8` requests)

| # | Nombre del Request | Método | Endpoint | Observaciones |
| :-: | :--- | :---: | :--- | :--- |
| 1 | `AuthToken (autenticación)` | `GET` | `https://{{IP-Environment}}/AuthToken/AuthToken?nombreUsuario={{user}}&password={{pass}}` | Guarda `respuesta.Value` en `{{tok}}` |
| 2 | `InstrumentParams` | `GET` | `https://{{IP-Environment}}/Risk/InstrumentParams` | Header `Token {{tok}}` |
| 3 | `ContractScenarios` | `GET` | `https://{{IP-Environment}}/Risk/ContractScenarios` | Header `Token {{tok}}` |
| 4 | `SpreadMargins` | `GET` | `https://{{IP-Environment}}/Risk/SpreadMargins` | Header `Token {{tok}}` |
| 5 | `ProductsSpreadMargins` | `GET` | `https://{{IP-Environment}}/Risk/ProductsSpreadMargins` | Header `Token {{tok}}` |
| 6 | `MarginBalance - balanceType 1 Sal Gar - 2 Sal Cons` | `GET` | `https://{{IP-Environment}}/Risk/MarginBalance?marketID=1&balanceType=1` | Header `Token {{tok}}` |
| 7 | `AccountSummaryReport - ReportType 1 DRP, 2 Márgenes` | `GET` | `https://{{IP-Environment}}/Risk/AccountSummaryReport?marketID=1&CurrencyDetails=false&ReportType=1` | Header `Token {{tok}}` |
| 8 | `RiskPositionReport 1 Cartera 2 LOP 3 Res Operativo` | `GET` | `https://{{IP-Environment}}/Risk/RiskPositionReport?marketID=1&ReportType=1&Detail=false&PurposeId=2` | Header `Token {{tok}}` |

### A.2. `AP5 - Modo Simulación` (`10` requests)

| # | Nombre del Request | Método | Endpoint | Observaciones |
| :-: | :--- | :---: | :--- | :--- |
| 9 | `PostSimulacionIniciar` | `POST` | `{{IP-Environment}}/api/simulacion` | `2` tests (`2xx`, `< 5000 ms`); body JSON con `OperacionesSimuladas` |
| 10 | `PostSimulacionCerrar` | `POST` | `{{IP-Environment}}/api/simulacion` | **`0` tests**; body `{"Usuario": "{{Usuario}}"}` |
| 11 | `GetSimulacion` | `GET` | `{{IP-Environment}}/api/simulacion?usuario={{Usuario}}` | `prerequest` espera 30s |
| 12 | `GetCartera` | `GET` | `{{IP-Environment}}/api/cartera?usuario={{Usuario}}` | `prerequest` espera 30s |
| 13 | `GetDRP` | `GET` | `{{IP-Environment}}/api/drp?usuario={{Usuario}}` | `prerequest` espera 30s |
| 14 | `GetMargenes` | `GET` | `{{IP-Environment}}/api/margenes?usuario={{Usuario}}` | `prerequest` espera 30s |
| 15 | `GetSaldosFinalidad` | `GET` | `{{IP-Environment}}/api/saldofinalidad?usuario={{Usuario}}` | `prerequest` espera 30s |
| 16 | `GetLOPALyC` | `GET` | `{{IP-Environment}}/api/lopdrp/getlopalycdrill?usuario={{Usuario}}&mcid={{MCCod}}&EntidadBursatilId=1` | `prerequest` espera 30s |
| 17 | `GRÁFICOS` | `GET` | `{{IP-Environment}}/api/graficos/cartera?usuario={{Usuario}}&MCId={{MCCod}}&NeteoId={{NeteoId}}&ContratoID={{ContratoId}}` | `prerequest` espera 30s |
| 18 | `GetDatosOriginales` | `GET` | `{{IP-Environment}}/api/simulacion/GetDatosOriginales?usuario={{Usuario}}&ContratoId={{ContratoId}}` | `prerequest` espera 30s |

### A.3. `AP5 - Modo normal` (`31` requests)

#### Subcarpeta `Filtros` (`11` requests)

| # | Nombre del Request | Método | Endpoint |
| :-: | :--- | :---: | :--- |
| 19 | `api/ap5filters/miembrocompensadorfilter` | `GET` | `{{IP-Environment}}/api/ap5filters/miembrocompensadorfilter` |
| 20 | `api/ap5filters/cuentacompensacionfilter` | `GET` | `{{IP-Environment}}/api/ap5filters/cuentacompensacionfilter` |
| 21 | `api/ap5filters/cuentaneteofilter` | `GET` | `{{IP-Environment}}/api/ap5filters/cuentaneteofilter?CelID={{CELId}}` |
| 22 | `api/ap5filters/entidadbursatilfilter -- sin parámetros se usa para Mercado` | `GET` | `{{IP-Environment}}/api/ap5filters/entidadbursatilfilter?TipoEntidadBursatilID[0]=1&TipoEntidadBursatilID[1]=8` |
| 23 | `api/extras/GetEntidadBursatilByCodigoAlycOrCel -- EB de un MC o CIM` | `GET` | `{{IP-Environment}}/api/extras/GetEntidadBursatilByCodigoAlycOrCel?MCCods={{MCCod}}` |
| 24 | `api/ap5filters/finalidadfilter` | `GET` | `{{IP-Environment}}/api/ap5filters/finalidadfilter` |
| 25 | `api/ap5filters/contratofilter` | `GET` | `{{IP-Environment}}/api/ap5filters/contratofilter` |
| 26 | `api/contrato/getfiltersposicion` | `GET` | `{{IP-Environment}}/api/contrato/getfiltersposicion` |
| 27 | `api/ap5filters/monedafilter` | `GET` | `{{IP-Environment}}/api/ap5filters/monedafilter` |
| 28 | `api/ap5filters/grupoescenariofilter` | `GET` | `{{IP-Environment}}/api/contrato/getfiltersgrupoescenario?EntidadBursatilID=1&FinalidadID=2&MostrarEnVolumenOperado=true` |
| 29 | `api/contrato/getfiltersgrupoproducto` | `GET` | `{{IP-Environment}}/api/contrato/getfiltersgrupoproducto` |

#### Subcarpeta `Pantallas > Dash RM en AP5` (`4` requests)

| # | Nombre del Request | Método | Endpoint |
| :-: | :--- | :---: | :--- |
| 30 | `api/saldodeudor/getDrpProyectadoResumen` | `GET` | `{{IP-Environment}}/api/saldodeudor/getDrpProyectadoResumen?MCCods={{MCCod}}&EntidadBursatilID=1&FinalidadID=2` |
| 31 | `api/margenactivocache/GetMargenesActivos` | `GET` | `{{IP-Environment}}/api/margenactivocache/GetMargenesActivos?MCCods={{MCCod}}&FinalidadID=2&EntidadBursatilID=1` |
| 32 | `api/preciovariacion/GetVariacionesPrecioByCartera 2` | `GET` | `{{IP-Environment}}/api/preciovariacion/GetVariacionesPrecioByCartera_v2?MCCods={{MCCod}}&EntidadBursatilID=1&FinalidadID=2` |
| 33 | `api/volumenoperado/GetVOPorAgente` | `GET` | `{{IP-Environment}}/api/volumenoperado/GetVOPorAgente?MCCods={{MCCod}}&EntidadBursatilID=1&FinalidadID=26` |

#### Subcarpeta `Pantallas` (`16` requests)

| # | Nombre del Request | Método | Endpoint | Observaciones |
| :-: | :--- | :---: | :--- | :--- |
| 34 | `api/caucion` | `GET` | `{{IP-Environment}}/api/caucion?MCCods={{MCCod}}` | |
| 35 | `api/lopcomitente/getlopalycdrill` | `GET` | `{{IP-Environment}}/api/lopcomitente/getlopalycdrill?MCCods[0]={{MCCod}}&EntidadBursatilID=1&CurrentPage=null&FinalidadID=2` | |
| 36 | `api/lopcomitente/getlopceldrill` | `GET` | `{{IP-Environment}}/api/lopcomitente/getlopceldrill?MCCods[0]={{MCCod}}&CelID={{CELId}}&FinalidadId=2&EntidadBursatilID=1&CurrentPage=-1` | |
| 37 | `api/lopcomitente/getlopcomitentedetalle` | `GET` | `{{IP-Environment}}/api/lopcomitente/getlopcomitentedetalle?MCCods[0]={{MCCod}}&EntidadBursatilID=1&FinalidadID=2` | |
| 38 | `api/cartera` | `GET` | `{{IP-Environment}}/api/cartera?MCCods={{MCCod}}&EntidadBursatilID=1` | |
| 39 | `api/precioactual` | `GET` | `{{IP-Environment}}/api/precioactual?MCCods={{MCCod}}&Portfolio=true` | |
| 40 | `api/ResumenDeCuenta` | `GET` | `{{IP-Environment}}/api/ResumenDeCuenta?MCCods={{MCCod}}&EntidadBursatilID=1&FinalidadID=2` | |
| 41 | `api/drp` | `GET` | `{{IP-Environment}}/api/drp?MCCods={{MCCod}}&EntidadBursatilID=1` | |
| 42 | `api/margenes` | `GET` | `{{IP-Environment}}/api/margenes?MCCods={{MCCod}}&EntidadBursatilID=1` | |
| 43 | `api/carteraescenario` | `GET` | `{{IP-Environment}}/api/carteraescenario?MCCods={{MCCod}}` | SLA `< 10000 ms` |
| 44 | `api/saldosconsolidados` | `GET` | `{{IP-Environment}}/api/saldosconsolidados?MCCods={{MCCod}}&EntidadBursatilID=1` | |
| 45 | `api/saldos` | `GET` | `{{IP-Environment}}/api/saldos?MCCods={{MCCod}}&EntidadBursatilID=1` | |
| 46 | `api/saldofinalidad` | `GET` | `{{IP-Environment}}/api/saldofinalidad?MCCods={{MCCod}}&EntidadBursatilID=1` | |
| 47 | `api/parametria/margenproducto` | `GET` | `{{IP-Environment}}/api/parametria/margenproducto` | |
| 48 | `api/parametria/margenentreproducto` | `GET` | `{{IP-Environment}}/api/parametria/margenentreproducto` | |
| 49 | `api/contrato/parametros` | `GET` | `{{IP-Environment}}/api/contrato/parametros` | |

### A.4. `Dashboard` (`64` requests)

#### `Interés Abierto` (`12` requests)

| # | Nombre del Request | Método | Endpoint |
| :-: | :--- | :---: | :--- |
| 50 | `api/interesabierto/getinteresabiertodetalle` | `GET` | `{{IP-Environment}}/api/interesabierto/getinteresabiertodetalle?EntidadBursatilID=1&FinalidadID=2` |
| 51 | `api/interesabierto/{{Token}}/getoiporcuenta` | `GET` | `{{IP-Environment}}/api/interesabierto/{{Token}}/getoiporcuenta?GrupoProductoID=18` |
| 52 | `api/interesabierto/{{Token}}/getfiltersalyc` | `GET` | `{{IP-Environment}}/api/interesabierto/{{Token}}/getfiltersalyc?EntidadBursatilID=1&FinalidadID=2` |
| 53 | `api/interesabierto/{{token}}/getfiltersneteo` | `GET` | `{{IP-Environment}}/api/interesabierto/{{Token}}/getfiltersneteo?EntidadBursatilID=1&FinalidadID=2&AlycID=35` |
| 54 | `api/interesabierto/{{Token}}/getoidetallealyccomprado` | `GET` | `{{IP-Environment}}/api/interesabierto/{{Token}}/getoidetallealyccomprado?CurrentPage=1&ItemsPerPage=15&GrupoProductoID=18` |
| 55 | `api/interesabierto/{{Token}}/getoidetallealycvendido` | `GET` | `{{IP-Environment}}/api/interesabierto/{{Token}}/getoidetallealycvendido?CurrentPage=1&ItemsPerPage=15&GrupoProductoID=18` |
| 56 | `api/interesabierto/{{Token}}/getoinetodetallealyccomprado` | `GET` | `{{IP-Environment}}/api/interesabierto/{{Token}}/getoinetodetallealyccomprado?CurrentPage=1&ItemsPerPage=15&GrupoProductoID=18` |
| 57 | `api/interesabierto/{{Token}}/getoinetodetallealycvendido` | `GET` | `{{IP-Environment}}/api/interesabierto/{{Token}}/getoinetodetallealycvendido?CurrentPage=1&ItemsPerPage=15&GrupoProductoID=18` |
| 58 | `api/interesabierto/{{Token}}/getoinetodetallecomitentecomprado` | `GET` | `{{IP-Environment}}/api/interesabierto/{{Token}}/getoinetodetallecomitentecomprado?CurrentPage=1&ItemsPerPage=15&GrupoProductoID=18` |
| 59 | `api/interesabierto/{{Token}}/getoinetodetallecomitentevendido` | `GET` | `{{IP-Environment}}/api/interesabierto/{{Token}}/getoinetodetallecomitentevendido?CurrentPage=1&ItemsPerPage=15&GrupoProductoID=18` |
| 60 | `api/interesabierto/{{Token}}/getoidetallecomitentecomprado` | `GET` | `{{IP-Environment}}/api/interesabierto/{{Token}}/getoidetallecomitentecomprado?CurrentPage=1&ItemsPerPage=15&GrupoProductoID=18` |
| 61 | `api/interesabierto/{{Token}}/getoidetallecomitentevendido` | `GET` | `{{IP-Environment}}/api/interesabierto/{{Token}}/getoidetallecomitentevendido?CurrentPage=1&ItemsPerPage=15&GrupoProductoID=18` |

#### `Volumen Operado` (`6` requests)

| # | Nombre del Request | Método | Endpoint |
| :-: | :--- | :---: | :--- |
| 62 | `getvolumenoperadodetalle 1erD` | `GET` | `{{IP-Environment}}/api/volumenoperado/getvolumenoperadodetalle?EntidadBursatilID=1&FinalidadID=2` |
| 63 | `getVOPorCuenta  2doD` | `GET` | `{{IP-Environment}}/api/volumenoperado/{{Token}}/getVOPorCuenta?EntidadBursatilID=1&FinalidadID=2&grupoProductoID=18` |
| 64 | `getVOPorCuenta  2doD ALyC` | `GET` | `{{IP-Environment}}/api/volumenoperado/{{Token}}/getVODetallePorALyC?EntidadBursatilID=1&FinalidadId=2&CurrentPage=1&ItemsPerPage=50&grupoProductoID=18&Neteado=false` |
| 65 | `getVOPorCuenta  2doD Comitente` | `GET` | `{{IP-Environment}}/api/volumenoperado/{{Token}}/getVODetallePorComitente?EntidadBursatilID=1&FinalidadID=2&CurrentPage=1&ItemsPerPage=50&grupoProductoID=18&Neteado=false` |
| 66 | `getfiltersalyc` | `GET` | `{{IP-Environment}}/api/volumenoperado/{{Token}}/getfiltersalyc?EntidadBursatilID=1` |
| 67 | `getfiltersneteo` | `GET` | `{{IP-Environment}}/api/volumenoperado/{{Token}}/getfiltersneteo?EntidadBursatilID=1&AlycID=22` |

#### `Márgenes y Activos` (`6` requests)

| # | Nombre del Request | Método | Endpoint |
| :-: | :--- | :---: | :--- |
| 68 | `api/margenactivocache/{token}/getmargenesactivos` | `GET` | `{{IP-Environment}}/api/margenactivocache/{{Token}}/getmargenesactivos?EntidadBursatilID=1&FinalidadID=2&CurrentPage=1&ItemsPerPage=50` |
| 69 | `api/margenactivocache/{token}/getfiltersalyc` | `GET` | `{{IP-Environment}}/api/margenactivocache/{{Token}}/getfiltersalyc?EntidadBursatilID=1&FinalidadId=2` |
| 70 | `api/margenactivocache/{token}/getmargenesactivoscim` | `GET` | `{{IP-Environment}}/api/margenactivocache/{{Token}}/getmargenesactivoscim?EntidadBursatilID=1&FinalidadID=2&CurrentPage=1&ItemsPerPage=50&MiembroCompensadorId=267` |
| 71 | `api/margenactivocache/{token}/getfilterscim` | `GET` | `{{IP-Environment}}/api/margenactivocache/{{Token}}/getfilterscim?EntidadBursatilID=1&FinalidadID=2&MiembroCompensadorId=267` |
| 72 | `api/margenactivocache/{token}/getmargenesactivoscn` | `GET` | `{{IP-Environment}}/api/margenactivocache/{{Token}}/getmargenesactivoscn?EntidadBursatilID=1&FinalidadID=2&CurrentPage=1&ItemsPerPage=50&MiembroCompensadorId=267&CuentaCompensacionId=6521` |
| 73 | `api/margenactivocache/{token}/getfiltersneteo` | `GET` | `{{IP-Environment}}/api/margenactivocache/{{Token}}/getfiltersneteo?EntidadBursatilID=1&FinalidadID=2&MiembroCompensadorId=267&CuentaCompensacionId=6521` |

#### `Variación Precios` (`2` requests)

| # | Nombre del Request | Método | Endpoint |
| :-: | :--- | :---: | :--- |
| 74 | `api/preciovariacion/getvariacionespreciobyproductodetalle` | `GET` | `{{IP-Environment}}/api/preciovariacion/getvariacionespreciobyproductodetalle?EntidadBursatilID=1&FinalidadID=2` |
| 75 | `api/preciovariacion/getvariacionespreciobycontratodetalle` | `GET` | `{{IP-Environment}}/api/preciovariacion/getvariacionespreciobycontratodetalle?EntidadBursatilID=1&FinalidadID=2` |

#### `Saldo Deudor` (`5` requests)

| # | Nombre del Request | Método | Endpoint |
| :-: | :--- | :---: | :--- |
| 76 | `api/saldodeudor/getsaldodeudorfiltersoptions` | `GET` | `{{IP-Environment}}/api/saldodeudor/getsaldodeudorfiltersoptions?EntidadBursatilID=1&FinalidadID=2` |
| 77 | `api/saldodeudor/getsaldoactualdetalles` | `GET` | `{{IP-Environment}}/api/saldodeudor/getsaldoactualdetalles?EntidadBursatilID=1&FinalidadID=2&PageSize=50&PageIndex=1&EsSegregacion=false` |
| 78 | `api/saldodeudor/gettotalproyectadodetalles` | `GET` | `{{IP-Environment}}/api/saldodeudor/gettotalproyectadodetalles?EntidadBursatilID=1&FinalidadID=2&PageSize=50&PageIndex=1&EsSegregacion=true` |
| 79 | `api/saldodeudor/getdrpproyectadodetalles` | `GET` | `{{IP-Environment}}/api/saldodeudor/getdrpproyectadodetalles?EntidadBursatilID=1&FinalidadID=2&PageSize=50&PageIndex=1&EsSegregacion=false` |
| 80 | `api/saldomtm/getsaldoMTM` | `GET` | `{{IP-Environment}}/api/saldomtm/getsaldoMTM?EntidadBursatilID=1&FinalidadID=2` |

#### `LOP Comitente` (`9` requests)

| # | Nombre del Request | Método | Endpoint |
| :-: | :--- | :---: | :--- |
| 81 | `LOP Comitente Saldos Consolidados - Datos para calcular` | `GET` | `{{IP-Environment}}/api/lopcomitente/getsaldosconsolidados?EntidadBursatilID=1&FinalidadID=2&MCCods[0]=320` |
| 82 | `api/lopcomitente/getlopalyc Inicio` | `GET` | `{{IP-Environment}}/api/lopcomitente/getlopalyc?EntidadBursatilID=1&FinalidadID=2` |
| 83 | `api/lopcomitente/getlopcel Inicio` | `GET` | `{{IP-Environment}}/api/lopcomitente/getlopcel?EntidadBursatilID=1&FinalidadID=2` |
| 84 | `api/lopcomitente/getlopcomitentefilters` | `GET` | `{{IP-Environment}}/api/lopcomitente/getlopcomitentefilters?EntidadBursatilID=1&FinalidadID=2` |
| 85 | `api/lopcomitente/getlopalycdrill` | `GET` | `{{IP-Environment}}/api/lopcomitente/getlopalycdrill?EntidadBursatilID=1&FinalidadID=2&CurrentPage=null` |
| 86 | `api/lopcomitente/getlopceldrill` | `GET` | `{{IP-Environment}}/api/lopcomitente/getlopceldrill?EntidadBursatilID=1&FinalidadId=2&CurrentPage=-1` |
| 87 | `api/lopcomitente/getlopcomitentedetalle` | `GET` | `{{IP-Environment}}/api/lopcomitente/getlopcomitentedetalle?EntidadBursatilID=1&FinalidadID=2` |
| 88 | `LOP 13 hs api/lopcomitente/getSaldosLOPComitente` | `GET` | `{{IP-Environment}}/api/lopcomitente/getSaldosLOPComitente?EntidadBursatilId=1&FinalidadId=2` |
| 89 | `LOP 13 hs getSituacionInicialLOPComitente - Para calcular` | `GET` | `{{IP-Environment}}/api/lopcomitente/getSituacionInicialLOPComitente?EntidadBursatilId=1&FinalidadID=2` |

#### `Otras Notificaciones` (`3` requests)

| # | Nombre del Request | Método | Endpoint |
| :-: | :--- | :---: | :--- |
| 90 | `api/margeneslpa` | `GET` | `{{IP-Environment}}/api/margeneslpa?EntidadBursatilID=1&FinalidadID=2` |
| 91 | `api/garantiainicial/getgarantiainicialalyc` | `GET` | `{{IP-Environment}}/api/garantiainicial/getgarantiainicialalyc?EntidadBursatilID=1&FinalidadID=2` |
| 92 | `api/garantiainicial/getgarantiainicialalycdetail` | `GET` | `{{IP-Environment}}/api/garantiainicial/getgarantiainicialalycdetail?EntidadBursatilID=1&FinalidadID=2&McId=971` |

#### `Cauciones` (`1` request)

| # | Nombre del Request | Método | Endpoint |
| :-: | :--- | :---: | :--- |
| 93 | `api/Caucion/GetCaucionesDetalleByCuentaNeteo` | `GET` | `{{IP-Environment}}/api/Caucion/GetCaucionesDetalleByCuentaNeteo?EntidadBursailID=1&FinalidadID=3` |

*(Nota: en la colección el parámetro figura escrito como `EntidadBursailID=1`).*

#### `Solicitudes de Extracción` (`8` requests)

| # | Nombre del Request | Método | Endpoint |
| :-: | :--- | :---: | :--- |
| 94 | `api/solicitudextraccion/{token}/getsolicitudextraccionbyalyc` | `GET` | `{{IP-Environment}}/api/solicitudextraccion/{{Token}}/getsolicitudextraccionbyalyc?EntidadBursatilID=1&FinalidadID=2&CurrentPage=1&ItemsPerPage=50&UsarLopComitente=true` |
| 95 | `api/solicitudextraccion/{token}/getfiltrosfinalidad` | `GET` | `{{IP-Environment}}/api/solicitudextraccion/{{Token}}/getfiltrosfinalidad?EntidadBursatilID=1&FinalidadID=2&CurrentPage=1&ItemsPerPage=30` |
| 96 | `api/solicitudextraccion/{token}/getsolicitudextraccionbycim` | `GET` | `{{IP-Environment}}/api/solicitudextraccion/{{Token}}/getsolicitudextraccionbycim?EntidadBursatilID=1&FinalidadID=2&ALyCId=733` |
| 97 | `api/solicitudextraccion/{token}/getsolicitudextraccionbyneteo` | `GET` | `{{IP-Environment}}/api/solicitudextraccion/{{Token}}/getsolicitudextraccionbyneteo?EntidadBursatilID=1&FinalidadId=2&ALyCId=733&CimID=14772` |
| 98 | `api/solicitudextraccion/{token}/getsolicitudextraccionbymensajes` | `GET` | `{{IP-Environment}}/api/solicitudextraccion/{{Token}}/getsolicitudextraccionbymensajes?EntidadBursatilID=1&FinalidadId=2&ALyCId=733&CimID=14772&NeteoID=14133921` |
| 99 | `api/solicitudextraccion/{token}/getfiltrosAlyc` | `GET` | `{{IP-Environment}}/api/solicitudextraccion/{{Token}}/getfiltrosAlyc?EntidadBursatilID=1` |
| 100 | `api/solicitudextraccion/{token}/getfiltroscim` | `GET` | `{{IP-Environment}}/api/solicitudextraccion/{{Token}}/getfiltroscim?EntidadBursatilID=1&ALyCId=733` |
| 101 | `api/solicitudextraccion/{token}/getfiltrosneteo` | `GET` | `{{IP-Environment}}/api/solicitudextraccion/{{Token}}/getfiltrosneteo?EntidadBursatilID=1&ALyCId=733&CimID=14772` |

#### `Controles` (`12` requests — cruce PBP vs. RM)

| # | Nombre del Request | Método | Endpoint |
| :-: | :--- | :---: | :--- |
| 102 | `compensacion/GetVolumenOperadoControles PBP` | `GET` | `{{IP-Environment-PBP}}/compensacion/GetVolumenOperadoControles?EntidadBursatilID=1&FinalidadID=2` |
| 103 | `api/parametria/VolumenOperado RM` | `GET` | `{{IP-Environment}}/api/parametria/VolumenOperado?EntidadBursatilID=1&FinalidadID=2` |
| 104 | `api/parametria/GetCantidadOperaciones RM` | `GET` | `{{IP-Environment}}/api/parametria/GetCantidadOperaciones?EntidadBursatilID=1&FinalidadID=2` |
| 105 | `api/drp/GetDRPPorGrupoEscenarioMoneda RM` | `GET` | `{{IP-Environment}}/api/drp/GetDRPPorGrupoEscenarioMoneda?EntidadBursatilID=1&FinalidadID=2` |
| 106 | `compensacion/GetDiferenciasPorGrupoEscenario PBP` | `GET` | `{{IP-Environment-PBP}}/compensacion/GetDiferenciasPorGrupoEscenario?EntidadBursatilID=1&FinalidadID=2` |
| 107 | `api/drp/getdiferenciasporgrupoescenario RM` | `GET` | `{{IP-Environment}}/api/drp/getdiferenciasporgrupoescenario?EntidadBursatilID=1&FinalidadID=2` |
| 108 | `compensacion/GetResultadosPorGrupoEscenario PBP` | `GET` | `{{IP-Environment-PBP}}/compensacion/GetResultadosPorGrupoEscenario?EntidadBursatilID=1&FinalidadID=2` |
| 109 | `api/drp/getresultadosporgrupoescenario RM` | `GET` | `{{IP-Environment}}/api/drp/getresultadosporgrupoescenario?EntidadBursatilID=1&FinalidadID=2` |
| 110 | `compensacion/GetPrimasPorGrupoEscenario PBP` | `GET` | `{{IP-Environment-PBP}}/compensacion/GetPrimasPorGrupoEscenario?EntidadBursatilID=1&FinalidadID=2` |
| 111 | `api/drp/getprimasporgrupoescenario RM` | `GET` | `{{IP-Environment}}/api/drp/getprimasporgrupoescenario?EntidadBursatilID=1&FinalidadID=2` |
| 112 | `compensacion/GetMargenesPorGrupoEscenario PBP` | `GET` | `{{IP-Environment-PBP}}/compensacion/GetMargenesPorGrupoEscenario?EntidadBursatilID=1&FinalidadID=2` |
| 113 | `api/margenes/GetMargenesPorGrupoEscenario RM` | `GET` | `{{IP-Environment}}/api/margenes/GetMargenesPorGrupoEscenario?EntidadBursatilID=1&FinalidadID=2` |

---

## Anexo B — Catálogo Técnico de las 14 Consultas SQL Clave

| # | Archivo | Dominio | Tablas principales | Filtros y lógica clave | Propósito funcional |
| :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | [CL - Cartera.sql](sql%20rm/CL%20-%20Cartera.sql) | Clearing | `Compensacion.SimulacionCartera`, `Compensacion.SimulacionContrato`, `Personas.CuentaNeteo` | `ProcesoID`, `CuentaNeteoID`, `GrupoEscenarioID IN (2,6,12,13,14,17,19,24)`, `Cantidad <> 0`; normaliza `TipoOperacionID` a `1/-1` y coma/punto decimal | Verificar posiciones de cartera simulada en Clearing |
| 2 | [CL - Cauciones.sql](sql%20rm/CL%20-%20Cauciones.sql) | Clearing | `Compensacion.SimulacionCaucion`, `Compensacion.SimulacionContrato`, `Personas.CuentaNeteo` | CTEs `DatosBase` y `SumaPorCuenta`; `ProcesoID`, `GrupoEscenarioID IN (5,7,29)`, `CuentaNeteoCodigo`; aplica `FactorInversion` | Validar montos de cauciones simuladas a liquidar en Clearing |
| 3 | [CL - Diferencias.sql](sql%20rm/CL%20-%20Diferencias.sql) | Clearing | `Compensacion.Diferencia`, `Personas.CuentaNeteo` | `ProcesoID`, `GrupoEscenarioID IN (2,6,12,13,17,19)`, `Monto <> 0`, `CuentaNeteoCodigo` | Verificar diferencias de compensación por cuenta, escenario y moneda |
| 4 | [CL - Margenes NUEVO.sql](sql%20rm/CL%20-%20Margenes%20NUEVO.sql) | Clearing | `Compensacion.Margen`, `Personas.CuentaNeteo` | `ProcesoID`, `GrupoEscenarioID IN (2,6,12,13,17,19)`, `CuentaNeteoCodigo`; suma 9 componentes de margen con `HAVING <> 0` | Validar márgenes consolidados por cuenta, grupo de escenario y moneda |
| 5 | [CL - Primas.sql](sql%20rm/CL%20-%20Primas.sql) | Clearing | `Registro.Prima`, `Compensacion.ParametroContrato`, `Personas.CuentaRegistro`, `Personas.CuentaNeteo` | `@pfecha` (`FechaOperacion`), `GrupoEscenarioID IN (2,6,12,13,17,19)`, `Importe <> 0`, `CuentaNeteoCodigo`; `SUM(Importe)` | Controlar primas operadas en Clearing por cuenta de registro y contrato |
| 6 | [CL - Resultados.sql](sql%20rm/CL%20-%20Resultados.sql) | Clearing | `Registro.Resultado`, `Compensacion.ParametroContrato`, `Productos.Contrato`, `Personas.CuentaRegistro`, `Personas.CuentaNeteo` | `@pfecha` (`FechaCancelacion`), `GrupoEscenarioID IN (2,12,6,13,17,19)`, `HAVING SUM(Importe) <> 0` | Controlar resultados por cuenta de registro, contrato y moneda en Clearing |
| 7 | [Riesgo - Carteras.sql](sql%20rm/Riesgo%20-%20Carteras.sql) | Riesgo | `Compensacion.SimulacionCartera`, `Registro.MovimientoCartera`, `Compensacion.SimulacionContrato`, `Personas.CuentaNeteoPublicacion` | `FULL OUTER JOIN` entre foto inicial y último movimiento (`MAX(TimeStamp)`), `GrupoEscenarioID IN (2,6,12,13,14,17,19,24)`, `Cantidad > 0`, `CuentaNeteoCodigo` | Obtener cartera vigente en Riesgo para comparar contra Clearing/UI |
| 8 | [Riesgo - Cauciones AP5.sql](sql%20rm/Riesgo%20-%20Cauciones%20AP5.sql) | Riesgo | `Compensacion.SimulacionCaucion`, `Compensacion.MovimientoSimulacionCaucion`, `Compensacion.SimulacionContrato`, `Personas.CuentaNeteoPublicacion` | `FULL OUTER JOIN` foto base + `MAX(TimeStamp)` en movimientos, `GrupoEscenarioID IN (5,7,29)`, `CuentaNeteoCodigo` | Validar cauciones en tiempo real mostradas en AP5 |
| 9 | [Riesgo - Cauciones Comp PBP.sql](sql%20rm/Riesgo%20-%20Cauciones%20Comp%20PBP.sql) | Riesgo / PBP | `Compensacion.SimulacionCaucion`, `Compensacion.MovimientoSimulacionCaucion`, `Compensacion.SimulacionContrato`, `Personas.CuentaNeteoPublicacion` | Igual unificación que AP5, filtrando `FechaLiquidacion > CAST(GETDATE() AS DATE)` y exponiendo `CuentaNeteoCodigo` y `MontoALiquidar` | Contrastar cauciones futuras contra PBP / Clearing |
| 10 | [Riesgo - Diferencias.sql](sql%20rm/Riesgo%20-%20Diferencias.sql) | Riesgo | `Compensacion.Diferencia`, `Compensacion.MovimientoDiferencia`, `Personas.CuentaNeteoPublicacion` | `FULL OUTER JOIN` foto base + `MAX(TimeStamp)` en movimientos, `GrupoEscenarioID IN (2,6,12,13,17,19)`, `Monto <> 0`, `CuentaNeteoCodigo` | Obtener diferencias vigentes en Riesgo por escenario y moneda |
| 11 | [Riesgo - Margenes NUEVO.sql](sql%20rm/Riesgo%20-%20Margenes%20NUEVO.sql) | Riesgo | `Compensacion.Margen`, `Compensacion.MovimientoMargen`, `Personas.CuentaNeteoPublicacion` | `FULL OUTER JOIN` contemplando `ISNULL(GrupoProductoID, 0)`, último `MAX(TimeStamp)`, `GrupoEscenarioID IN (2,6,12,13,17,19)`, suma de 9 componentes con exclusión de ceros | Reconciliar márgenes totales vigentes en Riesgo |
| 12 | [Riesgo - Primas.sql](sql%20rm/Riesgo%20-%20Primas.sql) | Riesgo | `Compensacion.MovimientoPrima`, `Compensacion.SimulacionContrato`, `Personas.CuentaNeteoPublicacion` | Último registro por `MAX(TimeStamp)` por `CuentaRegistroID, ContratoID, MonedaLiquidacionID`; `GrupoEscenarioID IN (2,6,12,13,17,19)`, `Monto <> 0` | Verificar primas vigentes en Riesgo por cuenta y contrato |
| 13 | [Riesgo - Resultados.sql](sql%20rm/Riesgo%20-%20Resultados.sql) | Riesgo | `Compensacion.MovimientoResultado`, `Compensacion.SimulacionContrato`, `Personas.CuentaNeteoPublicacion` | Último registro por `MAX(TimeStamp)`, `GrupoEscenarioID IN (2,6,12,13,17,19)`, `HAVING SUM(Monto) <> 0` | Verificar resultados vigentes en Riesgo por cuenta, contrato y moneda |
| 14 | [RM - Saldos por cuenta.sql](sql%20rm/RM%20-%20Saldos%20por%20cuenta.sql) | Integración / Saldos | `Integracion.SaldoCuentaCorriente`, `Integracion.MovimientoSaldo`, `Personas.CuentaNeteoPublicacion` | `UNION ALL` + `ROW_NUMBER()` particionado por cuenta/finalidad/moneda ordenado por `TimeStamp DESC, PrioridadOrigen DESC` (`rn = 1`) | Consultar saldo inicial, verificado, no verificado, rescates y suscripciones vigentes por cuenta |
