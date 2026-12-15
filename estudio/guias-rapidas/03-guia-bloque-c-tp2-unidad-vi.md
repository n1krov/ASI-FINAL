# Guía Rápida — Bloque C: TPI Parte 2 (Sec. 3) ↔ Unidad VI (Seguridad y Auditoría)

> **Trazabilidad:** Basado en `docs/specs/guias-rapidas/SPEC.md`, `docs/03-mapa-tpi-teoria.md` (`TP2-06`..`TP2-09`, `Bloque D #1–#2`), `material/TPI-Parte-2-DVP/{Trabajo Práctico - Parte 2, Explicación - Trabajo Práctico - Parte 2}.pdf` y `material/Unidad-VI-Completa/{Temario, Seguridad y Auditoría, Cuestionario de Autoestudio - Resolución}.pdf`.  
> **Autores oficiales permitidos (U.VI):** **Robson** (Cap. 13), **Alberto R. Lardent** (Caps. 20–26), **Mario Piattini & Emilio del Peso** (Cap. 22), **Prof. Soria Ojeda** e **ISACA** *(IRAM-ISO/IEC 27001/27002 se menciona solo como marco aplicado en `TP2`, no sustituye a los autores de cátedra)*.

---

## 1. Hilo Conductor en Criollo + Fundamentos de Seguridad

* **Control del Ambiente Informático:** Abarca hardware, software, áreas usuarias y **hasta procesos en papel** (planillas de emergencia), operando mediante dos procesos complementarios: **Seguridad** (proteger activos y continuidad) y **Auditoría** (evaluar fiabilidad y controles).
* **El problema del TP2:** Unidad VI se divide en **dos mitades iguales** (Seguridad + Auditoría). El TP2 trabajó bien la mitad de Riesgos y DRP (`pp. 11–36`), pero **omitió casi por completo Delito Informático y Auditoría de SI/TI**. Esta guía explica ambas mitades desde cero y cuándo aplicar cada opción.
* **Management Seguro (Robson Cap. 13 — 3 aspectos superpuestos):**
  1. *Organizacional / Técnico:* herramientas, formularios y controles diarios (ej. 2FA, logs del `ERP Vial`).
  2. *Social / Ético:* deber moral de resguardar datos de empleados, contratistas y ciudadanos.
  3. *Judicial / Legal:* cumplir leyes (Ley 4.787 / Tribunal de Cuentas), demostrable ante **Auditoría Externa**.
* **Pérdida de Seguridad (3 pilares interdependientes):** **(1) Integridad / Precisión** *(el **peor caso**: deja al organismo operando con datos de precisión incierta)*; **(2) Operatividad / Disponibilidad** (sistemas inaccesibles); **(3) Confidencialidad** (fuga de información reservada). **Consecuencias:** **Primarias** (directas: reponer server/tablet) vs. **Secundarias** (largo plazo, intangibles y **mayores**: intereses por mora, obras paradas, sanciones).
* **3 Premisas de cátedra:** (1) Seguridad 100% **imposible**; (2) **se administra el riesgo, no la seguridad**; (3) buscar **Equilibrio Óptimo** (punto de **mínimo costo total** entre inversión en controles y pérdidas esperadas).

---

## 2. Mitad 1 — Las 4 Etapas de Administración de Riesgos, Políticas y DRP

### 2.1. Etapa 1 — Identificación del Riesgo (ORDEN ESTRICTO A-V-A)
* **Riesgo (ISACA):** potencial de que una amenaza explote una vulnerabilidad ocasionando daño. Participan **personal interno** (conoce el negocio) + **consultores externos** (expertos técnicos).
* **Orden A-V-A inalterable:** **1.º Activos** *(el más crítico y difícil de valuar = **Datos e información**, no el HW)* → **2.º Ubicación / Vulnerabilidades** *(dependen de personal, tamaño de red y calidad de transmisión)* → **3.º Fuentes de Amenazas**. Distinguir **Riesgo Global** (antes de controles) vs. **Riesgo Residual** (remanente tras aplicar controles).

| Tipo de Amenaza | Origen Accidental *(sin intención)* | Origen Deliberado *(con intención)* |
|---|---|---|
| **Física** *(entorno/fierro)* | Incendio por cortocircuito en sede o inundación. | Hurto de tablets `SiCC` en obra o sabotaje de fibra. |
| **Lógica** *(datos/software)* | Error humano borrando tabla o bug en script. | Ransomware en BD, phishing o fraude *Insider*. |

### 2.2. Etapa 2 — Análisis del Riesgo (Cuantificación — Robson)
* **Teoría en criollo:** Sirve para rankear qué riesgo duele más plata al año y no gastar fortunas en proteger algo barato.
* **Fórmulas clave:** $\text{Frec.} = P(\text{agresión}) \times P(\text{éxito})$ | $\text{ALE (Exposición Anual)} = \text{Pérdida (\$)} \times \text{Frecuencia}$ | $\text{Pérdida Total} = \text{Primarias} + \text{Secundarias}$. *(Nota: si el impacto secundario es enorme, puede justificar invertir aunque el ALE directo parezca bajo).*

### 2.3. Etapa 3 — Manejo del Riesgo: 4 Estrategias y Clasificación de Controles
* **Regla económica del portfolio:** $\text{Inversión en control} + \text{Riesgo Residual} < \text{ALE original}$.

| Estrategia Genérica | Qué significa en criollo | Cuándo conviene elegirla | Cuándo NO + Ejemplo DVP |
|---|---|---|---|
| **1. Prevenir** | Cortar la raíz para que el incidente no pueda ocurrir. | Amenazas evitables con diseño físico o normativa estricta. | No basta sola para fallas complejas. *Ej.:* grupo electrógeno/extintores en Instalaciones. |
| **2. Asumir** | No pagar control extra y absorber el costo si pasa. | Riesgo **bajo/tolerable** donde controlar sale más caro que el daño. | Jamás en activos críticos/legales. *Ej.:* rotura menor de periférico no crítico. |
| **3. Reducir** | Bajar probabilidad de ataque o tamaño del daño (ej. 2FA, backups). | Riesgos medios/altos o responsabilidades **indelegables**. | *Ej.:* **`ERP Fondo Vial`** → **solo Reducir** (el Estado no puede delegar responsabilidad pública). |
| **4. Transferir** | Pasar el costo financiero a un tercero (seguros / contrato SLA). | Eventos de **alto costo y baja probabilidad** o daño físico asegurable. | Nunca transfiere culpa legal. *Ej.:* seguro por hurto de `Tablets SiCC` o ransomware. |

* **Controles vs. Contramedidas (trampa cátedra):** **Controles** actúan **antes** del incidente (**1.ª Línea Prevención**: firewalls, permisos, políticas; **2.ª Línea Detección**: alertas, logs, auditoría); **Contramedidas** actúan **después** (**3.ª Línea Recuperación**: backups, DRP).
* **Otras clasificaciones:** Por **Alcance:** *Generales* (todo el organismo/datacenter, ej. control de acceso al edificio) vs. *De Aplicación* (propios de un sistema, ej. validar que no dupliquen certificados de obra). Por **Naturaleza:** *Lógicos* (contraseñas, cifrado) vs. *Físicos* (rejas, biometría — **los más caros y los que generan mayor rechazo humano**).

* **Bajada TP2 DVP (`pp. 13–26`) + Flancos:** TP2 evalúa **7 activos** por ALE **$26.765.000** → Inv. **$9.500.000** + Residual **$9.990.000** = Beneficio Neto **$7.275.000** (`BD Certif./Ransomware` $11,25M *Red+Transf*; `ERP Fondo Vial` $7M **solo Reducir**; `GeoVial` $2,16M *Red*; `Tablets SiCC` $1,755M *Transf+Red*; `Red VPN` $1,6M *Red+Transf* [-$140k]; `Estaciones/Phishing` $2,1M *Red*; `Instalaciones` $900k *Prev+Transf*).
  * **Defensa Red VPN (-$140k):** inversión **habilitante de disponibilidad/RTO** de toda la red provincial que evita consecuencias secundarias muy superiores a $140.000.
  * **Flancos a aclarar:** (1) `Instalaciones` ($900k) faltó en Fase II y contradice umbrales de p. 16; (2) TP2 mezcla `Transferencia` en columna *Alcance*, `Legal/Org.` en *Naturaleza* y llama *"Intenciones"* a las 3 líneas de defensa.

### 2.4. Políticas de Seguridad y Pirámide Normativa (Prof. Soria)
* **Qué es:** Medida **preventiva (1.ª línea)** que fija qué está permitido y qué no, protegiendo **6 elementos** (*Disponibilidad, Utilidad, Integridad, Autenticidad, Confidencialidad, Posesión*), con **4 fases de vida** (*Desarrollo → Implementación → Mantenimiento contingente → Eliminación*). Por amplitud pueden ser **Generales** (toda la org.) o **Específicas** (por activo/rol).

| Por grado de restricción | Regla base y redacción | Ventaja y riesgo | Cuándo elegirla + Ejemplo |
|---|---|---|---|
| **1. Prohibitiva (*whitelist*)** | Todo denegado salvo lo autorizado (*"Solo se permite..."*). | **Más segura**; exige mantener lista blanca al día. | **Recomendada en finanzas/DVP:** *"Solo Contaduría aprueba pagos del Fondo Vial"*. |
| **2. Permisiva (*blacklist*)** | Todo permitido salvo lo prohibido (*"Está prohibido..."*). | Más libertad operativa; **menor seguridad** (huecos). | Entornos abiertos o uso general web: *"Está prohibido descargar ejecutables"*. |

| Pirámide Normativa (5 niveles) | Qué define y obligatoriedad | Ejemplo concreto en DVP |
|---|---|---|
| **1. Política** *(arriba)* | Intención directiva de largo plazo. **Obligatoria** (excepción formal). | *"Todo acceso externo a BD críticas requiere autenticación robusta."* |
| **2. Estándar / Norma** | Regla técnica obligatoria de **qué** exigir. | *"Usar túnel cifrado IPsec y contraseñas de 12 caracteres."* |
| **3. Mejor práctica** | Configuración óptima recomendada por industria/técnica. | Segregación de redes VLAN entre servidores ERP y usuarios. |
| **4. Procedimiento** | Paso a paso operativo obligatorio de **cómo** hacerlo. | Instructivo paso 1 a 5 para alta/baja de usuario y backup diario. |
| **5. Guía** *(abajo)* | Recomendación orientativa (**no obligatoria**). | Consejos para detectar correos de phishing en campamentos. |

> ⚠️ **Flanco TP2 (`pp. 15–25`):** Inventa políticas *"obligatorias"* (categoría inexistente en cátedra: solo existen Prohibitivas/Permisivas) y redacta reglas técnicas de **Estándares** y **Procedimientos** llamándolas "políticas".

### 2.5. Etapa 4 — Plan de Contingencias / DRP (Robson, Lardent, Soria)
* Responsable último: **Gerencia Superior** + **Comité de Crisis** + TI/Usuarios + **Auditor de SI** (**8 funciones**: evaluar plan/tolerancias, inventario alternativo, capacitación, fusión de datos, seguridad física, contrato del sitio, pruebas previas y seguros). Claves: **RTO** (tiempo máx. tolerable caído) y **RPO** (pérdida máx. tolerable de datos).

| Grado de Tolerancia | Qué significa y reemplazo manual | Ejemplo DVP (TP2) |
|---|---|---|
| **1. Críticos** | Tolerancia casi nula; **no** reemplazables manualmente. | `Red VPN` (RTO 2h), `BD Certif. / ERP Fondo Vial` (RTO 4h, RPO 12h). |
| **2. Vitales** | Tolerancia moderada; reemplazo manual breve posible. | `SIG GeoVial` y `Correo/Mesa` (RTO 24h). |
| **3. Sensibles** | Tolerancia flexible; puede operarse por otros medios más tiempo. | `SiCC Móvil` (RTO 8h — opera con vales en papel). |
| **4. No críticos** | Tolerancia amplia; su caída no frena operación diaria. | `Tableros DVP-BI` (RTO 72h). |

| Situación (Lardent) | Qué implica y cómo responde (`↔ 5 Niveles TP2`) |
|---|---|
| **1. No desastre** | Falla breve **≤ 1 día**, recuperación local sin mudanza (*Niveles 1–2 TP2*). |
| **2. Desastre** | Caída **> 1 día**, sede original recuperable; obliga a activar **sitio alternativo** y backups *off-site* (*Niveles 3–4 TP2*; unificar disparador VPN en **> 4h** [p. 32], no > 8h [p. 27], y sumar `Datos y Analítica` al Comité V3). |
| **3. Catástrofe** | Destrucción física total de instalaciones; reconstrucción completa (*Nivel 5 TP2*). |

| Sitio Alternativo | Qué incluye y tiempo arranque | Costo | Cuándo elegirlo + Ejemplo |
|---|---|---|---|
| **1. Hot Site** | Centro duplicado listo en espejo (HW/SW/red activos). | Muy alto | RTO de **minutos** (ej. bancos). Prohibitivo para DVP. |
| **2. Warm Site** | Local con red/energía/puestos sin carga completa previa. | Medio | **Equilibrio DVP:** **2.º DC ECOM + Deleg. Resistencia (15 puestos)** cumple RTO 4h sin costo Hot. |
| **3. Cold Site** | Solo sala acondicionada (piso, energía, aire) sin equipos. | Bajo | Sistemas con tolerancia de **días/semanas**; violaría RTO 4h del `ERP`. |
| **4. Instalac. móviles** | Tráilers equipados trasladables al lugar afectado. | Medio/Alto | Catástrofes zonales o campamentos sin sede física cercana. |

* **Telecomunicaciones y Energía:** **Rutas alternativas** (otra tecnología/proveedor, ej. fibra + **4G/5G** o radio VHF) vs. **Rutas diversificadas** (cables por **distinto trazado físico** para que no los corte la misma excavadora) + **Redes de energía** (Prof. Soria: **UPS + grupo electrógeno 8h**).
* **10 Pasos de recuperación (Lardent):** (1) vida humana → (2) evaluar daños/tiempo → (3) recuperar datos críticos/BD → (4) restaurar SW base/apps → (5) red → (6) datos fuente/registro → (7) almacenamiento alternativo → (8) seguridad física/lógica → (9) apoyo admin. y balanceo → (10) aspectos legales.

---

## 3. Mitad 2 — Delito Informático (Brecha TP2 — Piattini & Del Peso; Lardent Cap. 22)

* **Concepto:** Acción u omisión culpable tipificada por ley en entorno informático (**delitos de cuello blanco**, sin violencia, en milisegundos). La PC actúa como **medio** (estafa contable) o **fin** (sabotaje de BD).
* **Modalidades:** **Ataques Pasivos** (solo escuchan/espían tráfico sin alterar → se previenen con **cifrado**) vs. **Ataques Activos** (alteran/suplantan/bloquean). Se agrupan en **4 categorías al flujo**: **(1) Interrupción** *(ataca Disponibilidad — ej. cortar VPN)*, **(2) Intercepción** *(Confidencialidad — ej. sniffer)*, **(3) Modificación** *(Integridad — ej. cambiar monto de certificado)*, **(4) Fabricación** *(Autenticidad — ej. inyectar vale falso)*.

| 7 Artífices (Sujetos Activos) | Qué los define + Riesgo en DVP |
|---|---|
| **1. Personal interno / ex-empleados (*Insiders*)** | Conocen claves y procesos; **riesgo #1 estadístico en DVP**. |
| **2. Hackers** | Entran por desafío intelectual/curiosidad sin fin destructivo inicial. |
| **3. Crackers** | Rompen seguridad con **fin malicioso o lucro ilícito** (ej. ransomware). |
| **4. Phreakers** | Vulneran redes de telecomunicaciones/telefonía para acceso gratis o desvío. |
| **5. Piratas / Bucaneros** | Copian y venden software, bases de datos o licencias ilegalmente. |
| **6. Lamers / Script-kiddies** | Usan herramientas/scripts de terceros sin comprender cómo funcionan. |
| **7. Espías / Ciberterroristas** | Intrusos remunerados que buscan secretos de Estado o daño masivo. |

| Técnica de Fraude (Lardent) | Qué hace en criollo | Ejemplo aplicado a la DVP |
|---|---|---|
| **1. Data Diddling** *(más frecuente)* | Alterar datos al momento de cargarlos antes o durante la entrada. | Playero adultera litros en vales papel/manuales de `SiCC`. |
| **2. Trojan Horse (Caballo Troya)** | Esconder instrucciones ocultas maliciosas dentro de un programa legítimo. | Módulo utilitario modificado que copia claves de obra. |
| **3. Técnica del Salame / Redondeo** | Robar centavos/fracciones imperceptibles de miles de operaciones. | Desviar centavos acumulados en pagos del `Fondo Vial`. |
| **4. Superzapping (Llave Maestra)** | Usar utilitario de emergencia para editar BD sin dejar rastro/log. | DBA corrigiendo directo en tablas de certificados sin auditoría. |
| **5. Virus / Gusanos / Bombas lógicas** | Código autorreplicante o disparado por fecha/condición para dañar. | Bomba lógica que borra tablas si despiden a un programador. |
| **6. Trap Doors (Puertas traseras)** | Atajo secreto dejado por el programador para entrar sin autenticar. | **Riesgo alto en `ERP Vial In-House`** sin revisión de código. |
| **7. Piggy-backing (A caballito)** | Aprovechar sesión o acceso abierto de otro usuario autorizado. | Operario entra tras usuario de Contaduría que dejó PC abierta. |
| **8. Ataque asincrónico** | Explotar el intervalo de tiempo entre validación y ejecución real. | Cambiar archivo de transferencia bancaria justo tras aprobarlo. |
| **9. Scavenging / Fuga de datos** | Rescatar basura física/lógica (papeles, temporales, discos sin borrar). | Obtener precios de licitación de papelera o respaldo descartado. |

---

## 4. Mitad 2 — Auditoría de SI/TI Completa (Brecha Mayor TP2)

* **Qué es:** Opinión profesional independiente basada en procedimientos preestablecidos para verificar si los sistemas reflejan la realidad. **Lardent (5 propiedades):** *Vigencia, Concordancia, Permanencia del diseño, Eficiencia, Seguridad*. **Piattini:** salvaguarda activos + integridad datos + eficacia/eficiencia. **Trampa:** **Auditoría ≠ Seguridad ≠ Certificación de calidad.**

| Rol / Unidad | Frecuencia | De quién depende | Alcance y Fe Pública en DVP |
|---|---|---|---|
| **1. Control Interno Informático (CII)** | Día a día | Reporta al **Director de TICs** | Solo el área TI (versiones, SLA ECOM, licencias, operación diaria); **sin fe pública**. |
| **2. Auditoría Interna** | Periódica (plan) | Staff del **Adm. General / Directorio** *(sin autoridad de línea)* | Todos los SI de la DVP (`Fondo Vial`, `ERP`, delegaciones); mejora continua; **sin fe pública**. |
| **3. Auditoría Externa** | Puntual | Independiente **sin vínculo laboral** (terceros/Estado) | Cumplimiento legal y sistemas públicos (Tribunal Cuentas); **da fe pública** (valida 3 aspectos Management Seguro). |

* **Proceso (3 Etapas ISACA ↔ 6 Pasos):** **(I) Planeación** (`1. objetivos/alcance` + `2. estudio inicial entorno` → redactar *Programa de Revisión* por área) → **(II) Trabajo de Campo** (`3. recolectar Evidencia` [Relevante, Fiable, Suficiente=cantidad, Adecuada=calidad] vía Pruebas) → **(III) Reporte y Seguimiento** (`4. cierre/materialidad`, `5. informe firmado`, `6. seguimiento acciones`).

| Tipo de Prueba (el verbo) | Qué revisa y subtipos | Cuándo elegirla (regla clave) | Ejemplo DVP |
|---|---|---|---|
| **1. De Cumplimiento** | Verifica si la gente/sistema **respeta controles y reglas** (*de detalles* = papeles/código; *observación/indagación* = entrevistas/datos test). | Prioritaria cuando el **control interno es fuerte** y querés validar que opera en la práctica. | Verificar actas de pase a producción Dev→QA→Prod. |
| **2. Sustantivas (Validación)** | Revisa directamente **datos reales, saldos e inventarios** (procesamiento paralelo, backups, recuentos). | **OBLIGATORIA si el control interno es débil** o hay sospecha de fraude. | Cruzar pagos del `Fondo Vial` contra Contaduría/Banco. |

| Riesgo del Auditor | Qué es en criollo | Responsable y cómo se baja | Ejemplo DVP |
|---|---|---|---|
| **1. Inherente** | Propio de la complejidad/actividad auditada. | Nadie es culpable; baja con **estudio inicial + especialistas**. | Complejidad legal de redeterminaciones en obras viales. |
| **2. De Control** | Error que el CII/control interno **no frenó ni detectó**. | Dirección/CII (si el auditor lo halla, es **hallazgo**). | Mismo empleado carga y aprueba pagos sin segregación. |
| **3. De Detección** | Pruebas mal elegidas no descubren un error existente. | **Culpa exclusiva del auditor** (ligado a materialidad). | Mirar solo papeles sin cruzar BD cuando el control era flojo. |

| Tipo de Informe (Lardent) | Cuándo se emite + Ejemplo |
|---|---|
| **1. Sin salvedades (Limpio)** | Controles y datos razonables sin desvíos materiales (solo mejoras menores). |
| **2. Con salvedades** | Funciona bien en general, **salvo una excepción concreta** acotada y expuesta. |
| **3. Opinión adversa** | Incumplimiento grave o controles débiles **no compensados** que invalidan confiabilidad. |
| **4. Sin opinión (Abstención)** | Alcance limitado (faltan logs/accesos) o duda seria de continuidad operativa. |

*(Orden Lardent: Intro → Hallazgos → Acciones → **Opinión** → Anexos; **Prof. Soria pone Opinión primero**).* **Deontología:** (1) Beneficio del auditado; (2) **Principio de Independencia** (no auditar lo que uno operó o diseñó).
* **5 Áreas de Auditoría (Lardent) en DVP:** (1) *Función Informática* (organigrama V3, segregación); (2) *Desarrollo/Adquisición/Modificación* (factibilidad, código fuente, control cambios); (3) *Sistemas Instalados* (controles de entrada completos/exactos/únicos en `ERP`/`SiCC`); (4) *Seguridad/Continuidad* (Warm Site ECOM); (5) *Legales* (licencias, SLA, Ley 4.787).

| Criterio (`Cuestionario` P2.5) | Auditoría Desarrollo — **Lardent** | Auditoría Desarrollo — **Piattini & Del Peso** |
|---|---|---|
| **1. Objetivo principal** | Adecuación institucional, oportunidad y costo-beneficio. | Verificar cumplimiento técnico de **Métrica v3** e **ISACA**. |
| **2. Flexibilidad** | **Flexible**, adaptable a métodos ágiles o tradicionales. | **Muy estructurado, rígido y formal** (listas A–G). |
| **3. Mirada / Foco** | Integral de negocio, Plan Maestro y contratos. | Doble foco: (1) Organización área (8 obj.) y (2) Proyectos. |
| **4. Metodología** | Puntos de control y pistas en 4 niveles. | $N$ Objetivos Control → Técnicas → Pruebas Cumplimiento. |
| **5. Alcance** | Todo el ciclo hasta **posinstalación y modificaciones**. | Análisis hasta implantación (**excluye** operación/retiro). |
| **6. Cuándo elegirlo / Rol** | Ideal cuando querés **asesoría preventiva** en `ERP Vial` *(luego audita **otro** en producción por Independencia)*. | Ideal si exigís auditoría técnica estandarizada paso a paso de ingeniería de software sobre el equipo de desarrollo. |

---

## 5. Batería *"¿Y si...?"* para el Oral

1. **¿Y si el Director de TICs pide que el mismo auditor interno que asesoró controles del `ERP Vial` lo audite en producción?**  
   Se rechaza por **Principio de Independencia (Deontología)** y regla de **Lardent**: durante el desarrollo puede asesorar para plantar pistas de auditoría, pero en producción debe auditar **otra persona**.
2. **¿Y si al auditar el `Fondo Vial` ves que el mismo usuario carga y aprueba pagos (control interno débil)?**  
   Aumenta el **Riesgo de Control**; no alcanzan las **pruebas de cumplimiento** (documentales). Aplico **pruebas sustantivas** (cruce completo contra Contaduría y logs) y lo reporto exigiendo segregación de funciones.
3. **¿Y si la DVP tuviera RTO de 10 minutos para emergencias en ruta o, al revés, tolerancia de 1 semana?**  
   Cambiaría la elección de sitio alternativo: para RTO de minutos haría falta un **Hot Site** (espejo activo, muy caro); si tolera días/semanas alcanzaría un **Cold Site** (local vacío). Para RTO 4h de la DVP, el óptimo económico es **Warm Site** (2.º DC ECOM + Resistencia).
4. **¿Y si un activo vale $50.000 anuales y protegerlo sale $200.000, o si vale $10M pero es responsabilidad legal estatal?**  
   En el primer caso conviene **Asumir** el riesgo (cumple Equilibrio Óptimo); en el segundo (como el `Fondo Vial`), jamás se transfiere la culpa legal → se aplica **Reducir** con controles internos fuertes.
5. **¿Y si un playero adultera vales de combustible en `SiCC` (*Insider* / *Data Diddling*)?**  
   Se mitiga con captura en origen (`SiCC Móvil`), segregación de roles, pistas inalterables y **pruebas sustantivas** cruzando litros despachados vs. tanques vs. km en `GesTaller`.
6. **¿Y si cortan la fibra principal de Sede Central el día 28 y cuestionan el beneficio negativo (-$140k) de Red VPN?**  
   La VPN es habilitante de disponibilidad/RTO y evita consecuencias secundarias mayores a $140k. Ante corte de fibra conmuta por **ruta alternativa** (4G/5G) y **ruta diversificada** (otro trazado físico) + energía por **UPS/grupo electrógeno 8h**; si superan **> 4h**, activa DRP Nivel 3.
