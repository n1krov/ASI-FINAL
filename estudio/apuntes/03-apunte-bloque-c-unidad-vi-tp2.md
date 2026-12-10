# Apunte Explicativo — Bloque C: Unidad VI (Seguridad y Auditoría de SI/TI) + TPI Parte 2 (Sección 3)

> **Trazabilidad:** Basado estrictamente en `docs/specs/apuntes/SPEC.md`, `docs/03-mapa-tpi-teoria.md` (`TP2-06`..`TP2-09`, `Bloque D #1–#2`, `Bloque E`), `material/Unidad-VI-Completa/{Unidad VI - Temario, Unidad VI - Seguridad y Auditoría, Unidad VI - Cuestionario de Autoestudio - Resolución}.pdf` y `material/TPI-Parte-2-DVP/{Trabajo Práctico - Parte 2, Explicación - Trabajo Práctico - Parte 2}.pdf`.  
> **Autores oficiales permitidos (Unidad VI):** **Robson** (Cap. 13 — Management seguro y administración de riesgos), **Alberto R. Lardent** (Caps. 20–26 — Riesgos, DRP, Delito informático y Auditoría de SI), **Mario Piattini & Emilio del Peso** (Cap. 22 — Delito informático, Control Interno Informático y Auditoría del desarrollo), **Prof. Soria Ojeda** (Políticas de seguridad, pirámide normativa y matices de auditoría/continuidad) e **ISACA** (definición de riesgo y etapas genéricas de auditoría). *(Nota: `TP2` mapea IRAM-ISO/IEC 27001/27002 como marco aplicado, pero en teoría oficial de cátedra ISO 27001 aparece solo como ejemplo breve e ISO 27002 no figura; en el examen priorizar siempre los autores oficiales).*

---

## Mapa de Lectura y Contexto de la DVP

Este bloque es el de **mayor riesgo en el examen final**. ¿Por qué? Porque el **Temario Oficial de Unidad VI** se divide en **dos mitades iguales**: **(1) Seguridad de los SI** y **(2) Auditoría de los SI**. En el **TP2 (Sección 3, pp. 11–36)** se trabajó extensamente la primera mitad sobre la DVP (matriz A-V-A, cuantificación ALE, portfolio de controles, políticas y Plan de Contingencias/DRP), pero **se omitió casi por completo la otra mitad evaluable**: **Delito Informático** (riesgos de *Insiders* y fraudes al Fondo Vial / `SiCC`) y **Auditoría de SI/TI** (central para auditar el desarrollo *In-House* del `ERP Vial` y la rendición pública ante el Tribunal de Cuentas). Este apunte explica desde cero ambas mitades y blinda los desvíos internos de TP2.

---

## 1. Seguridad de SI y las 4 Etapas de Administración de Riesgos (Robson, Lardent, ISACA, Soria)

### 1.1. Control del Ambiente Informático, Management Seguro y Pérdida de Seguridad
* **¿Qué es?** El **Control del Ambiente Informático** abarca hardware, software, áreas usuarias y **hasta procesos manuales en papel** (como las planillas de emergencia cuando cae un sistema), ejecutándose mediante dos procesos complementarios: **Seguridad** (proteger activos y continuidad) y **Auditoría** (evaluar funcionamiento, fiabilidad y controles). Dentro de este marco, **Robson (Cap. 13)** define qué significa administrar los SI de un **«modo seguro» (Management Seguro)** y qué es una **pérdida de seguridad**.
* **¿Por qué existe y para qué se usa?** Sirve para salir de la mirada ingenua de que "seguridad = poner antivirus y firewall". En un organismo público como la DVP (que maneja el **Fondo Provincial de Vialidad** y licitaciones), una falla técnica desencadena responsabilidad ética y legal.
* **¿Cómo funciona?**
  * **Management Seguro (3 aspectos superpuestos de Robson):**
    1. *Organizacional / Técnico:* uso de herramientas técnicas, formularios y procedimientos de control interno.
    2. *Social / Ético:* obligaciones morales sobre el manejo responsable y la privacidad de los datos.
    3. *Judicial / Legal:* cumplimiento estricto de leyes y normativas vigentes (aspecto que debe poder **demostrarse ante una Auditoría Externa**).
  * **Pérdida de Seguridad (Robson):** es *la falla de los elementos de un SI para realizar la función o brindar el servicio para el cual estaba destinado*. Involucra **3 aspectos técnicos interdependientes** (si cae uno, arrastra a los otros):
    1. **Integridad / Precisión:** destruye la confianza en los datos; en el **peor caso**, deja a la organización trabajando con **datos de precisión incierta**.
    2. **Operatividad / Disponibilidad:** impide acceder a los datos o sistemas cuando se necesitan.
    3. **Confidencialidad:** destruye la posesión exclusiva de la información según rol, provocando pérdida de poder y confianza.
  * **Consecuencias Primarias vs. Secundarias:** las **primarias** son directas e inmediatas (reinstalar un servidor, reponer una tablet robada); las **secundarias** surgen a largo plazo como efecto dominó (intereses por mora legal en certificaciones, parálisis de obras, sanciones del Tribunal de Cuentas, pérdida de confianza ciudadana), son difíciles de cuantificar (se evalúan cualitativamente) y **suelen ser mucho más costosas**.
  * **3 Premisas de Cátedra y Equilibrio Óptimo:** **(1)** La seguridad del 100% es **imposible** (solo existe un nivel razonable); **(2)** **no se administra la seguridad en sí, sino el nivel de riesgo** (a menor riesgo, mayor seguridad); y **(3)** se busca el **Equilibrio Óptimo** (punto de **mínimo costo total** sumando el costo de las medidas de control más el costo de las pérdidas potenciales: no gastar ni de menos ni de más).

### 1.2. Las 4 Etapas de Administración de Riesgos (Integrantes, Entradas, Puntos Clave y Salidas)
Según **ISACA**, el **riesgo** es *el potencial de que una amenaza explote las vulnerabilidades de un activo o grupo de activos ocasionando pérdida o daño* (ligado a su **materialidad** o impacto económico). Se administra en **4 etapas genéricas**:

1. **Etapa 1 — Identificación del Riesgo** *(encontrar qué proteger y qué puede dañarlo)*
   * *Integrantes clave:* combinación de **personal interno** (conoce el negocio, los circuitos y amenazas reales) y **consultores externos** (aportan experiencia técnica en vulnerabilidades).
   * *Entradas:* inventario de procesos críticos y sistemas de la organización, arquitectura de red/hardware y marco legal-estratégico.
   * *Puntos clave:* debe ejecutarse en **ORDEN ESTRICTO A-V-A** (alterarlo es error grave de examen):
     * **1.º Activos vulnerables:** HW, SW, **Datos e información** *(el activo cuya pérdida es más seria y difícil de cuantificar, no el fierro)*, capacidad de procesamiento, personal y fondos.
     * **2.º Ubicación y Vulnerabilidades:** puntos atacables (dependen de la calidad del personal, tamaño de la red y calidad de transmisión).
     * **3.º Fuentes de Amenazas:** condiciones con capacidad de daño, clasificables en **Físicas o Lógicas** × **Accidentales o Deliberadas**.
     * Distinguir **Riesgo Global** (antes de controles) vs. **Riesgo Residual** (el remanente que queda después de aplicar controles).
   * *Salidas (y a qué alimenta):* inventario valorado de activos y matriz A-V-A de riesgos → **alimenta a la Etapa 2**.

2. **Etapa 2 — Análisis del Riesgo** *(cuantificar y priorizar la exposición)*
   * *Integrantes clave:* especialistas de Seguridad/TI + responsables de negocio y finanzas (para estimar pérdidas operativas y legales).
   * *Entradas:* matriz A-V-A de la Etapa 1 + registros históricos de incidentes y estimación de impactos primarios y secundarios.
   * *Puntos clave:* aplicar las ecuaciones de **Robson**:
     $$\text{Frecuencia de pérdida} = P(\text{agresión}) \times P(\text{éxito})$$
     $$\text{ALE (Exposición Anual de Pérdidas)} = \text{Pérdida potencial (\$)} \times \text{Frecuencia}$$
     $$\text{Pérdida Total} = \text{Consecuencias Primarias} + \text{Consecuencias Secundarias}$$
   * *Salidas (y a qué alimenta):* ranking cuantificado de riesgos ordenados por ALE (y ponderados por consecuencias secundarias) → **alimenta a la Etapa 3**.

3. **Etapa 3 — Manejo del Riesgo** *(elegir estrategias y diseñar capas de defensa)*
   * *Integrantes clave:* Alta Dirección/Comité (define tolerancia al riesgo y aprueba presupuesto), Área de Seguridad/TI (diseña políticas y controles) y dueños de procesos.
   * *Entradas:* ranking ALE de la Etapa 2 + presupuesto disponible y restricciones legales/normativas.
   * *Puntos clave:* construir un **portfolio** seleccionando para cada riesgo una o más de las **4 Estrategias Genéricas**: **Prevenir** (evitar que ocurra), **Asumir** (aceptar el costo si es tolerable), **Reducir** (achicar probabilidad o impacto, ej. backups/2FA) o **Transferir** (seguros/contratos, ideal para eventos de **alto costo y baja probabilidad**). Implementación con **distinción estricta de cátedra**: **Controles** actúan *antes* del incidente (**1.ª Línea Prevención** y **2.ª Línea Detección**), mientras que **Contramedidas** actúan *después* (**3.ª Línea Recuperación**). Además se clasifican por **Alcance** (*Generales* vs. *De Aplicación*) y por **Naturaleza** (*Lógicos* vs. *Físicos* —los físicos suelen ser los más costosos y generan mayor rechazo humano—). Regla económica: $\text{Inversión} + \text{Riesgo Residual} < \text{ALE original}$.
   * *Salidas (y a qué alimenta):* portfolio de estrategias, políticas de seguridad, arquitectura de controles/contramedidas y análisis costo-beneficio → **alimenta a la Etapa 4** con los riesgos residuales de alto impacto que requieren continuidad operativa.

4. **Etapa 4 — Recuperación ante el Desastre / Plan de Contingencias (DRP)** *(sobrevivir cuando la prevención falla)*
   * *Integrantes clave:* responsabilidad última de la **Gerencia Superior** + **Comité de Crisis** + Área TI + áreas usuarias + **Auditor de SI** (revisa adecuación y pruebas).
   * *Entradas:* riesgos residuales críticos, inventario de aplicaciones y requisitos legales/SLA (**RTO**: tiempo máximo tolerable de caída; **RPO**: pérdida máxima tolerable de datos).
   * *Puntos clave:*
     * **4 Grados de tolerancia a la interrupción:** **Críticos** (tolerancia casi nula, no reemplazables manualmente), **Vitales** (tolerancia moderada, reemplazo manual breve), **Sensibles** (tolerancia flexible) y **No críticos** (tolerancia amplia).
     * **3 Situaciones de Lardent:** **No desastre** (interrupción breve ≤ 1 día), **Desastre** (interrupción > 1 día que obliga a operar en sede alternativa con copias *off-site* hasta reparar la sede original) y **Catástrofe** (destrucción física total de instalaciones).
     * **Recursos del Plan:** copias *off-site*, acoplamiento manual, capacitación, telecomunicaciones (**rutas alternativas** [otro proveedor/4G-5G] y **rutas diversificadas** [distinto trazado físico]), **redes de energía** (agregado de Prof. Soria) y sitio alternativo: **Hot Site** (activación inmediata, muy costoso), **Warm Site** (semiequipado sin CPU central, equilibrio costo-tiempo), **Cold Site** (solo local acondicionado sin equipos) o instalaciones móviles.
     * **10 Pasos de recuperación (Lardent):** *(1)* protección de la vida humana → *(2)* evaluación de daños y tiempo de recuperación → *(3)* coordinación para recuperar datos críticos/BD → *(4)* restauración de SW de base y aplicación en sede alternativa → *(5)* recuperación de la red → *(6)* preparación de datos fuente y registro → *(7)* almacenamiento en sede alternativa → *(8)* condiciones de seguridad → *(9)* apoyo administrativo, control y balanceo de datos → *(10)* gestión de aspectos legales. *(Además el **Auditor** cumple **8 funciones** en continuidad: evaluar plan/tolerancias, inventario en sede alternativa, capacitación, fusión de datos de emergencia, seguridad física alternativa, contrato del sitio, pruebas anteriores y seguros).*
   * *Salidas:* Plan de Contingencias (DRP) formalizado, probado en simulacros y mantenido en mejora continua.

### 1.3. Fundamentación y Blindaje Crítico de TP2 Sección 3 (`TP2` pp. 11–36)
* **Qué fundamenta:** TP2 recorre las 4 etapas de Robson/Lardent sobre la DVP respetando el orden **A-V-A** en Fase I, cuantificando **7 riesgos** en Fase III por **$26.765.000** (`BD Certificaciones/Ransomware` $11,25M → *Reducir+Transferir*; `ERP Fondo Vial/Fraude` $7M → **solo Reducir** porque la responsabilidad pública estatal es indelegable; `SIG GeoVial` $2,16M → *Reducir*; `Tablets SiCC` $1,755M → *Transferir+Reducir*; `Red VPN` $1,6M → *Reducir+Transferir*; `Estaciones/Phishing` $2,1M → *Reducir*; `Instalaciones` $900k → *Prevenir+Transferir*) con una inversión total de **$9.500.000**, riesgo residual de **$9.990.000** y beneficio neto de **$7.275.000**. En Fase IV acierta al elegir **Warm Site** (2.º datacenter ECOM + 15 puestos en Delegación Resistencia) porque *Hot Site* sería prohibitivo y *Cold Site* violaría el **RTO de 4h** de Certificaciones/Fondo Vial, respaldado por 4G/5G, radio VHF, UPS/grupo electrógeno 8h y planillas manuales aprobadas por Contaduría.
* **Cómo defender la inversión negativa de Red VPN (-$140.000 en `TP2` p. 25):** Aunque la cuenta directa arroja $1.600.000 - ($1.100.000 + $640.000) = -$140.000, se sostiene porque la VPN es **habilitante de disponibilidad y RTO** de toda la red provincial (`ERP`, `SiCC`, 5 delegaciones) y evita **consecuencias secundarias** (mora legal, fraude y parálisis) muy superiores a $140.000.
* **5 Flancos críticos a blindar en examen:**
  1. **Huecos numéricos (`TP2` pp. 12–16):** las escalas cualitativas de pp. 12–13 no coinciden con los números usados en tabla ALE (p. 13), y el **7.º activo (`Instalaciones` $900k) NO existe en Fase II** ($25,865M → aparece de golpe en Fase III sumando $26,765M) además de contradecir los umbrales de p. 16 (junto con `Fondo Vial` $7M). En oral reconocerlo como omisión editorial a completar en Fase II.
  2. **Taxonomía mezclada (`TP2` pp. 15–25):** en columna *Alcance* pusieron `Transferencia` (es estrategia, no General/Aplicación) y en *Naturaleza* pusieron `Legal/Organizacional` (Robson usa Físico/Lógico); llaman "controles" a todo sin separar **Contramedidas** (3.ª línea) y llaman *"Intenciones"* a las **3 Líneas de Defensa**.
  3. **Comité de Crisis (`TP2` p. 30) en organigrama V2:** deja afuera a `Gestión de Datos y Analítica`. En oral reconciliarlo con V3 (p. 3): el Jefe de Datos y Analítica asume la continuidad de `GeoVial/PostGIS` y `DVP-BI`.
  4. **Disparador VPN inconsistente:** `TP2` p. 27 dice caída **> 8 horas**, pero p. 32 dice caída en ≥2 delegaciones **> 4 horas**. Unificar en oral al criterio preventivo más exigente (**> 4 horas**).
  5. **Mapeo 5 niveles TP2 ↔ 3 situaciones de Lardent:** Niveles 1–2 = *No desastre (≤1 día)*; Niveles 3–4 = *Desastre (>1 día, activa DRP desde Nivel 3)*; Nivel 5 = *Catástrofe (destrucción total)*.

---

## 2. Políticas de Seguridad y Pirámide Normativa (Apunte Prof. Soria)

* **¿Qué es, por qué existe y cómo funciona?** Una **política de seguridad** es una medida preventiva (**1.ª línea de defensa**) establecida por los responsables del sistema que indica, en términos generales, qué está permitido y qué no durante su operación. Documenta el análisis de riesgos y debe proteger **6 elementos clave**: *Disponibilidad, Utilidad, Integridad, Autenticidad, Confidencialidad y Posesión*.
  * **Clasificación por grado de restricción:** **Prohibitiva / Restrictiva (*whitelist*)** → *«Todo lo que no está expresamente permitido está denegado»* (su redacción típica dice *"Solo se permite..."*; es **más efectiva en seguridad**) vs. **Permisiva (*blacklist*)** → *«Todo lo que no está expresamente prohibido está permitido»* (su redacción dice *"Está prohibido..."*; da más libertad pero **menor seguridad**).
  * **Clasificación por amplitud:** **Generales** (lineamientos globales para toda la org.) vs. **Específicas** (reglas precisas por activo, situación o perfil de usuario).
  * **Pirámide normativa de 5 niveles (de arriba hacia abajo):** **(1) Política** *(pocas, largo plazo, obligatorias; incumplirlas requiere excepción aprobada)* → **(2) Estándar / Norma** *(regla técnica obligatoria de qué hacer)* → **(3) Mejor práctica** *(configuración óptima aceptada en la industria)* → **(4) Procedimiento** *(paso a paso operativo de cómo aplicarla)* → **(5) Guía** *(recomendación no obligatoria)*.
  * **Ciclo de vida (4 fases):** *(1) Desarrollo* (creación, revisión, aprobación) → *(2) Implementación* (comunicación, cumplimiento, excepciones) → *(3) Mantenimiento* (concientización continua, monitoreo, revisión contingente) → *(4) Eliminación* (retiro por obsolescencia).
* **Corrección crítica TP2 (`pp. 15–25`):** TP2 inventa una tercera categoría inexistente de **políticas *"obligatorias"*** (aparece una vez en 3.5 y luego desaparece con numeración rota) y redacta como "políticas" reglas técnicas detalladas (ej. cifrado IPsec en 24h o prueba mensual de backup) que en realidad pertenecen al nivel de **Estándares** y **Procedimientos**. En oral aclarar que por restricción solo existen **Prohibitivas** y **Permisivas**.

---

## 3. Delito Informático, 7 Artífices y 9 Técnicas de Fraude (Brecha TP2 — Piattini & Del Peso; Lardent Cap. 22)

* **¿Qué es?** Según **Piattini & Del Peso**, el **delito informático** es *toda acción (u omisión) culpable realizada por un ser humano que cause perjuicio a otras personas (sin que necesariamente se beneficie el autor) o que produzca un beneficio ilícito a su autor (aunque no perjudique directamente), tipificada por la ley, realizada en un entorno informático y sancionada con pena*. La computadora puede actuar como **medio/instrumento** (estafa contable) o como **fin/objeto** (sabotaje de BD); son **delitos de cuello blanco** (sin violencia física, a distancia, en milisegundos y difíciles de probar).
* **¿Quiénes son sus 7 artífices (sujetos activos)?** **(1) Personal interno y ex-empleados (*Insiders* — estadísticamente la mayor fuente de riesgo)**, **(2) Hackers** (desafío intelectual sin intención destructiva inicial), **(3) Crackers** (fines maliciosos o lucro ilícito), **(4) Phreakers** (vulneran telecomunicaciones), **(5) Piratas informáticos / Bucaneros** (copia/venta ilegal), **(6) Lamers / Script-kiddies** (ejecutan scripts ajenos sin conocimiento profundo) y **(7) Espías industriales / Intrusos remunerados / Ciberterroristas**.
* **¿Cómo operan?**
  * **Modalidades generales sobre el flujo de información:** **Ataques Pasivos** (solo escuchan/monitorean tráfico sin alterar datos; se previenen con **cifrado**) vs. **Ataques Activos** (suplantación, reactuación, modificación, degradación). Se agrupan en **4 categorías**: **Interrupción** (ataca *Disponibilidad*), **Intercepción** (ataca *Confidencialidad*), **Modificación** (ataca *Integridad*) y **Fabricación** (ataca *Autenticidad*).
  * **9 Técnicas operativas de fraude (Lardent):** **(1) Manipulación de datos de entrada (*Data Diddling*)** *(la más frecuente)*; **(2) Caballo de Troya (*Trojan Horse*)**; **(3) Técnica del Salame y Redondeo por defecto** (sustraer centavos de miles de operaciones); **(4) Llave Maestra (*Superzapping*)** (utilitarios de emergencia sin dejar logs); **(5) Virus, Gusanos y Bombas lógicas**; **(6) Puertas traseras (*Trap Doors / Backdoors*)**; **(7) Ingreso a caballito (*Piggy-backing*)**; **(8) Ataque asincrónico**; y **(9) Recolección de residuos (*Scavenging*) y fuga de datos**.
* **Bajada directa a la DVP (brecha ausente en TP2):** El principal vector en la DVP son los **Insiders**: por ejemplo, adulteración de vales de combustible en papel (`Data Diddling` en `SiCC`), micro-desvíos en liquidaciones (`Técnica del Salame` en el `Fondo Vial`) o puertas secretas dejadas por un desarrollador (`Trap Doors` en el `ERP Vial In-House`). Esto fundamenta la captura en origen (`SiCC Móvil`), el cifrado VPN, el control de cambios en bibliotecas y la segregación estricta de funciones (`Dev ≠ QA ≠ Producción` y carga ≠ autorización de pago).

---

## 4. Auditoría de SI/TI Completa (Brecha Mayor TP2 — Lardent, Piattini, Soria, ISACA)

### 4.1. Qué es Auditoría de SI/TI y en qué se diferencia de Seguridad y Certificación
* **¿Qué es?** La **Auditoría** (definición general de cátedra) es la *emisión de una opinión (Contenido) profesional (Condición) y fundamentada en procedimientos preestablecidos (Justificación) sobre información concreta en cierto soporte (Objeto)* para evaluar si refleja la realidad o cumple expectativas de funcionamiento y fiabilidad.
  * **Según Lardent:** componente de la Auditoría General que revisa sistemáticamente los sistemas en marcha para verificar **5 propiedades**: **(1) Vigencia** de objetivos originales, **(2) Concordancia** con esos objetivos (efectividad), **(3) Permanencia del diseño** (sin degradaciones operativas), **(4) Eficiencia** (costo-beneficio) y **(5) Seguridad**.
  * **Según Piattini:** recolección y evaluación de evidencias para determinar cuándo se **salvaguardan los activos**, cómo se mantiene la **integridad de los datos**, y cómo se logran con **eficacia** los objetivos usando con **eficiencia** los recursos.
* **Trampa clave:** **Auditoría ≠ Seguridad ≠ Certificación de calidad** (la seguridad implementa controles operativos; la auditoría emite una opinión independiente basada en evidencias).

### 4.2. Control Interno Informático (CII) vs. Auditoría Interna vs. Auditoría Externa
El **Control Interno** es toda acción manual o automática para prevenir, detectar o corregir errores (salvaguardar activos, verificar exactitud de datos, promover eficiencia y adhesión a políticas). Es vital no confundir los 3 roles en el examen:

| Rol / Unidad | Frecuencia y Vínculo | Dependencia Jerárquica | Alcance y Fe Pública (en la DVP) |
|---|---|---|---|
| **Control Interno Informático (CII)** | **Día a día** (personal interno de sistemas). | Reporta al **Director de Informática / TICs**. *(Nota: p. 4.21.2 sugiere independencia, pero 4.3.1, 4.14 y Cuestionario confirman que informa al Director de Informática).* | Solo el **Departamento de Informática**: controla versiones, SLA con ECOM, producción diaria y licencias; es insumo del auditor. |
| **Auditoría Interna Informática** | **Periódica / sistemática** (vínculo laboral; **sin autoridad de línea**). | Función asesora de staff que reporta al **Administrador General / Directorio**. | **Todos los SI de la DVP** (`Fondo Vial`, `ERP`, `SiCC`, delegaciones); busca mejora continua; informes internos (**sin fe pública**). |
| **Auditoría Externa Informática** | **Puntual** (profesional externo **sin vínculo laboral**). | Independiente; reporta a organismos públicos o terceros (ej. Tribunal de Cuentas). | Aspectos específicos (seguridad, disponibilidad, cumplimiento legal); **da fe pública** y valida los 3 aspectos del management seguro. |

### 4.3. Proceso (3 Etapas ISACA ↔ 6 Pasos), Evidencia vs. Pruebas, Riesgos, Deontología e Informes
* **Las 3 Etapas ISACA ↔ 6 Pasos (con Integrantes, Entradas, Puntos clave y Salidas):**
  1. **Planeación (Pasos 1–2):**
     * *Integrantes:* Auditor líder y equipo auditor (con especialistas según complejidad) + entrevistas iniciales con gerencia usuaria y TI.
     * *Entradas:* mandato de auditoría, planes estratégicos a largo plazo, organigrama y normativa aplicable (ej. Ley 4.787).
     * *Puntos clave:* **(1)** definir **objetivos** y **alcance** (priorizando áreas por impacto de negocio y activos controlados) + planear recursos; **(2)** hacer el **estudio inicial del entorno** (recorrer instalaciones, identificar controles clave) para **reducir el riesgo inherente** y evaluar riesgos globales; redactar un **Programa de Revisión** por cada área (deriva del plan general y detalla: naturaleza/oportunidad/alcance, objetivos, fuentes de evidencia, equipo y programa específico con pruebas, tiempos, referencia a papeles de trabajo y rúbrica).
     * *Salidas:* Plan de Auditoría y Programas de Revisión por área → **alimentan a Trabajo de Campo**.
  2. **Trabajo de Campo y Documentación (Paso 3):**
     * *Integrantes:* equipo auditor interactuando con responsables operativos/técnicos (sin interferir en la línea).
     * *Entradas:* Programas de Revisión + acceso a sistemas, logs, bibliotecas y documentación.
     * *Puntos clave:* ejecutar el programa recolectando **Evidencia** *(el sustantivo: debe ser **Relevante, Fiable, Suficiente [cantidad] y Adecuada [calidad]**)* mediante **Pruebas** *(el verbo)*:
       * **Pruebas de Cumplimiento (revisan reglas/procesos/papeles):** subclasificadas en **de detalles** (revisión documental: ej. concordancia código fuente vs. autorizado) y **de observación e indagación** (entrevistas, observar si siguen gestión de cambios o simular datos erróneos). **Se priorizan si el control interno es fuerte.**
       * **Pruebas Sustantivas o de Validación (revisan datos/sistemas a fondo):** procesamiento en paralelo o cruzamiento de datos, verificar backups e inventario físico de medios. **Se priorizan si el control interno es débil.**
     * *Salidas:* papeles de trabajo firmados y evidencias documentadas → **alimentan a Reporte y Seguimiento**.
  3. **Reporte y Seguimiento (Pasos 4–6):**
     * *Integrantes:* Auditor responsable + Alta Dirección / auditados (para descargos y plan de acción).
     * *Entradas:* evidencias y hallazgos evaluados por materialidad/riesgo.
     * *Puntos clave:* **(4) Cerrar la revisión** (reunir informes parciales y separar lo significativo según riesgo/materialidad); **(5) Emitir el Informe Final** eligiendo entre **4 tipos (Lardent)**: *Sin salvedades* (sin problemas materiales), *Con salvedades* (condición de excepción expuesta), *Opinión adversa* (incumplimiento grave o controles débiles no compensados) o *Sin opinión* (alcance limitado o riesgo de disolución). *(Estructura Lardent: Introducción → Hallazgos/recomendaciones → Acciones correctivas → Opinión → Anexos; **matiz Prof. Soria: poner la Opinión primero**)*; **(6) Seguimiento** para verificar si se adoptaron las recomendaciones.
     * *Salidas:* Informe de Auditoría firmado y matriz de seguimiento de acciones correctivas.
* **Los 3 Riesgos del Auditor (y Materialidad):**
  1. **Riesgo Inherente:** propio de la naturaleza del negocio/tecnología auditada (nadie es culpable; el auditor no lo elimina pero lo **reduce con el estudio inicial del entorno y sumando especialistas**).
  2. **Riesgo de Control:** error material que el sistema de control interno no previno ni detectó (responsabilidad de la Dirección/CII; si el auditor lo descubre es un **hallazgo**).
  3. **Riesgo de Detección:** ejecutar pruebas "exitosas" que no detectan un error real por elegir **procedimientos inadecuados** (es **responsabilidad profesional exclusiva del auditor**, ligado a la materialidad monetaria).
* **Deontología (Reglas Éticas):** **(1) Principio de beneficio del auditado** (actuar sin prejuicios buscando mejora) y **(2) Principio de independencia** (objetividad garantizada por estructura organizativa y porque el auditor **no debe involucrarse en operaciones/desarrollo de lo que luego auditará**).

### 4.4. Las 5 Áreas de Auditoría de Lardent (Aterrizadas a la DVP)
1. **Auditoría de la Función Informática (Cap. 21):** evalúa organigrama, políticas, segregación de funciones, formación/rotación y ambiente de control del área TIC *(ej. en DVP: verificar que V3 de `Dirección de TICs` separe Dev, Análisis Funcional/QA y Operaciones).*
2. **Auditoría del Desarrollo, Adquisición y Modificación de Programas (Caps. 23/25/26):** en *Desarrollo*, verifica requerimientos, Estudio de Factibilidad, metodología, pruebas y pistas de auditoría; en *Adquisición*, solvencia del proveedor, contratos y **propiedad/recupero del código fuente** *(en DVP: evitar repetir el error de `Consorcio` sin código fuente)*; en *Modificaciones*, autorización, control de bibliotecas y concordancia código fuente–objeto.
3. **Auditoría de Sistemas de Aplicación Instalados y Proceso de Datos (Caps. 25/26):** evalúa aplicativos en producción (`Fondo Vial`, `ERP`, `SiCC`), verificando **controles de entrada** (datos completos, exactos, válidos, autorizados y cargados una sola vez, más manejo de rechazos/logs), procesamiento, salidas y operación del centro de cómputos.
4. **Evaluación de la Seguridad y Continuidad (Caps. 22–24):** audita accesos físicos/lógicos, roles del DBA y logs de BD, redes/cifrado (VPN) y las **8 tareas de continuidad** sobre el Warm Site de ECOM.
5. **Evaluación de Aspectos Legales:** audita licencias de software, cláusulas SLA/confidencialidad con ECOM, protección de datos y cumplimiento de la Ley 4.787 / Tribunal de Cuentas.

### 4.5. Comparativa Obligatoria — Auditoría del Desarrollo: Lardent vs. Piattini & Del Peso (`Cuestionario` P2.5)

La **Pregunta Trampa #4 de `Explicación TP2`** y el `Cuestionario U.VI` exigen dominar cómo auditar el desarrollo del `ERP Vial In-House` contrastando ambos autores en **6 criterios exactos**:

| Criterio (`Cuestionario` P2.5) | Enfoque de **Alberto R. Lardent** (Caps. 23, 25, 26) | Enfoque de **Mario Piattini & Emilio del Peso** (Cap. 22) |
|---|---|---|
| **1. Objetivo principal** | Evaluar requerimientos, riesgos y puntos de control en el desarrollo para asegurar adecuación al negocio (calidad, oportunidad, costo-beneficio). | Comprobar existencia y aplicación de controles internos basados en **Ingeniería de Software** (**Métrica v3** / **ISACA**), detectando deficiencias y riesgos. |
| **2. Estructuración y flexibilidad** | **Más flexible y general:** da lineamientos sin imponer el "cómo"; se adapta tanto a metodologías clásicas como ágiles. | **Muy estructurado, técnico y prescriptivo:** guías paso a paso y listas de verificación (niveles A–G) ligadas a cascada / normas ISO. |
| **3. Mirada y foco** | **Institucional y administrativo:** Plan Maestro, Estudio de Factibilidad, contratos con proveedores y normativa. | **Ingeniería de SW y Gestión («Doble foco»):** calidad técnica + gestión organizativa para evitar crisis del software. |
| **4. Metodología** | Definir e insertar **puntos de control** y **módulos/pistas de auditoría** durante las fases del proyecto. | Metodología de riesgos ISACA: **$N$ Objetivos de Control → $N$ Técnicas de Control → Pruebas de Cumplimiento**. |
| **5. Alcance** | **4 niveles amplios:** Ciclo de vida (desde Plan Maestro hasta **posinstalación**), Documentación, Adquisición SW y Modificaciones. | **Acotado al desarrollo en 2 bloques:** *(1)* Organización/gestión del área (8 objetivos A–G) y *(2)* Proyectos (análisis a implantación; **excluye** explotación, mantenimiento y retiro). |
| **6. Rol del auditor e independencia** | **Asesor preventivo activo** junto al equipo durante el desarrollo; pero por **Principio de Independencia**, **otra persona** debe auditar el sistema ya en producción. | **Evaluador independiente** que verifica cumplimiento objetivo mediante pruebas de cumplimiento, muestreo y evidencias. |

* **Para defender en examen (Pregunta estrella sobre `ERP Vial` y `Fondo Vial`):**
  1. *¿Cómo auditar el desarrollo del `ERP Vial In-House`?* Bajo **Lardent**, el auditor interno asesora durante el desarrollo para que `Desarrollo de Soluciones` incorpore controles de entrada y pistas de auditoría inalterables, verificando factibilidad y documentación; pero **cuando entra en producción en ECOM debe auditarlo otro profesional independiente**. Si se aplica **Piattini**, se auditan los 8 objetivos de organización del área de desarrollo más la gestión/calidad de los hitos del proyecto con pruebas de cumplimiento.
  2. *¿Qué hacer si al auditar el `Fondo Vial` detectás que el mismo empleado carga y aprueba órdenes de pago (control interno débil)?* Crece el **Riesgo de Control**; no basta con pruebas documentales de cumplimiento → ejecutar **pruebas sustantivas** (cruce completo contra Contaduría, procesamiento paralelo, revisión de logs) y reportarlo como hallazgo exigiendo segregación de funciones.
