# Guía Rápida — Bloque C: TPI Parte 2 (Sec. 3) ↔ Unidad VI (Seguridad y Auditoría)

> **Trazabilidad:** Basado en `docs/specs/guias-rapidas/SPEC.md`, `docs/03-mapa-tpi-teoria.md` (`TP2-06`..`TP2-09`, `Bloque D #1–#2`), `material/TPI-Parte-2-DVP/{Trabajo Práctico - Parte 2, Explicación - Trabajo Práctico - Parte 2}.pdf` y `material/Unidad-VI-Completa/{Temario, Seguridad y Auditoría, Cuestionario de Autoestudio - Resolución}.pdf`.  
> **Autores oficiales permitidos (U.VI):** **Robson** (Cap. 13), **Alberto R. Lardent** (Caps. 20–26), **Mario Piattini & Emilio del Peso** (Cap. 22), **Prof. Soria Ojeda** e **ISACA** *(IRAM-ISO/IEC 27001/27002 se menciona solo como marco aplicado en `TP2`, no sustituye a los autores de cátedra)*.

---

## 1. Hilo Conductor Causal (Caso DVP Chaco)

El **Control del Ambiente Informático** (que abarca hardware, software, áreas usuarias y **hasta procesos en papel** como planillas de emergencia) busca prevenir pérdidas, verificar cumplimiento de normas y asegurar niveles de servicio mediante dos procesos: **Seguridad** y **Auditoría**. En la DVP (`TP2` Sec. 3), como la seguridad del 100% es imposible, se **administra el riesgo** en 4 etapas (**A-V-A → ALE → Portfolio/3 Líneas/Políticas → DRP Warm Site**). Sin embargo, `TP2` **omite la mitad del temario oficial de Unidad VI**: **Delito Informático** (*Insiders* y fraudes al Fondo Vial/`SiCC`) y **Auditoría de SI/TI** (clave para auditar el desarrollo *In-House* del `ERP Vial`). Esta guía integra ambos frentes sobre el caso DVP.

---

## 2. Mitad 1 — Seguridad y Continuidad (TP2 Sec. 3 + Teoría Oficial)

### 2.1. Fundamentos y las 4 Etapas de Administración de Riesgos (Robson / Lardent / ISACA)
- **Management Seguro (Robson Cap. 13 — 3 aspectos superpuestos):** (1) **Organizacional/Técnico** (herramientas, formularios, procedimientos), (2) **Social/Ético** (obligaciones morales), (3) **Judicial/Legal** (leyes vigentes; se demuestran ante Auditoría Externa).
- **Pérdida de Seguridad (3 aspectos técnicos interdependientes):** **Integridad/Precisión** *(peor caso: incertidumbre)*, **Operatividad/Disponibilidad** y **Confidencialidad**. **Premisas:** 100% imposible; **se administra el riesgo, no la seguridad**; buscar **Equilibrio Óptimo** (mínimo costo total entre controles y pérdidas).

1. **Etapa 1 — Identificación (ORDEN ESTRICTO A-V-A):** **1.º Activos** *(el más crítico y difícil de valuar = **Datos e información**, no HW)* → **2.º Ubicación/Vulnerabilidades** *(depende de personal, tamaño de red y calidad de transmisión)* → **3.º Fuentes de Amenazas** *(Físicas/Lógicas × Accidentales/Deliberadas)*. Combinar **personal interno + consultores externos**. **Riesgo (ISACA):** potencial de que amenaza explote vulnerabilidad de activo ocasionando daño (**Riesgo Global** vs. **Riesgo Residual**).
2. **Etapa 2 — Análisis del Riesgo:**
   - $\text{Frecuencia de pérdida} = P(\text{agresión}) \times P(\text{éxito})$
   - $\text{ALE (Exposición anual de pérdidas)} = \text{Pérdida potencial (\$)} \times \text{Frecuencia}$
   - $\text{Pérdida Total} = \text{Consecuencias Primarias (directas)} + \text{Consecuencias Secundarias (largo plazo, intangibles/mayores)}$
3. **Etapa 3 — Manejo del Riesgo (Portfolio DVP en `TP2` pp. 13–26):**
   - **4 Estrategias:** *Prevenir*, *Asumir*, *Reducir*, *Transferir* (alto costo / baja probabilidad).
   - **Controles vs. Contramedidas (matiz cátedra):** **Controles** = *antes* del incidente (**1.ª Línea Prevención**, **2.ª Línea Detección**); **Contramedidas** = *después* (**3.ª Línea Recuperación**). Por alcance: **Generales** o **De Aplicación**; por naturaleza: **Lógicos** o **Físicos** *(más caros y generan rechazo)*.

| Activo / Amenaza en `TP2` | ALE Original | Estrategia Elegida | Inv. Anual | Residual | Beneficio Neto | Alerta / Defensa Oral |
|---|---:|---|---:|---:|---:|---|
| 1. BD Certificaciones / Ransomware | $11.250.000 | Reducir + Transferir | $3.500.000 | $3.750.000 | $4.000.000 | Crítico (> $7M). |
| 2. ERP Fondo Vial / Hacking-Fraude | $7.000.000 | **Solo Reducir** | $2.200.000 | $2.800.000 | $2.000.000 | Responsabilidad pública indelegable (en p. 16 umbral Crítico era >$7M). |
| 3. SIG GeoVial / Virus-Corrupción | $2.160.000 | Reducir | $900.000 | $960.000 | $300.000 | Alto ($2M–$7M). |
| 4. Tablets SiCC / Hurto en campo | $1.755.000 | Transferir + Reducir | $700.000 | $700.000 | $355.000 | Moderado ($1M–$2M). |
| 5. Red VPN / Caída-Interceptación | $1.600.000 | Reducir + Transferir | $1.100.000 | $640.000 | **-$140.000** | **Defendible:** habilita disponibilidad/RTO de toda la DVP y evita pérdidas secundarias. |
| 6. Estaciones / Phishing credenciales | $2.100.000 | Reducir | $600.000 | $840.000 | $660.000 | Vector humano → capacitación/2FA. |
| 7. Instalaciones / Incendio-energía | *$900.000* | Prevenir + Transferir | $500.000 | $300.000 | $100.000 | ⚠️ **Falta su fila en Fase II** (salta de $25,865M a $26,765M) y umbral decía Asumir. |
| **TOTALES (`TP2` p. 25)** | **$26.765.000** | — | **$9.500.000** | **$9.990.000** | **$7.275.000** | Criterio OK: $\text{Inv} + \text{Residual} < \text{ALE original}$. |

4. **Etapa 4 — Plan de Contingencias / DRP (Robson / Lardent / Soria):**
   - **4 Grados de tolerancia:** **Críticos** (*VPN RTO 2h*, *BD/ERP Certif.+Fondo Vial RTO 4h / RPO 12h*), **Vitales** (*GeoVial, Correo/Mesa RTO 24h*), **Sensibles** (*SiCC Móvil RTO 8h — opera en papel*), **No críticos** (*Tableros BI RTO 72h*).
   - **3 Situaciones de Lardent ↔ 5 Niveles `TP2`:** **No desastre (≤1 día)** = Niveles 1–2; **Desastre (>1 día, sede original recuperable)** = Niveles 3–4 (activa DRP desde Nivel 3; ⚠️ *VPN >8h en p. 27 vs. >4h en p. 32*); **Catástrofe (destrucción total)** = Nivel 5.
   - **Sitios alternativos:** *Hot* (caro para DVP) vs. **Warm Site (2.º DC ECOM + Delegación Resistencia 15 puestos)** vs. *Cold* (violaría RTO 4h). Sumar **backups off-site**, telecomunicaciones (**rutas alternativas + diversificadas**) y **redes de energía** (Prof. Soria), **10 pasos de recuperación** y **8 funciones del auditor en continuidad**.

### 2.2. Políticas de Seguridad (Apunte Prof. Soria — 1.ª Línea Preventiva)
- **Por restricción:** **Prohibitivas** (*whitelist*: todo denegado salvo lo autorizado → *"Solo se permite..."*, **más seguras**) vs. **Permisivas** (*blacklist*: *"Está prohibido..."*). **Por amplitud:** Generales vs. Específicas. *(⚠️ `TP2` inventa políticas "obligatorias", que NO existen en cátedra).*
- **6 Elementos a proteger:** Disponibilidad, Utilidad, Integridad, Autenticidad, Confidencialidad, Posesión.
- **Pirámide normativa (5 niveles):** **Política** *(obligatoria, largo plazo)* → **Estándar** *(regla obligatoria técnica)* → **Mejor práctica** → **Procedimiento** *(paso a paso)* → **Guía** *(recomendación)*. **Ciclo de vida (4 fases):** Desarrollo → Implementación → Mantenimiento *(contingente)* → Eliminación.

---

## 3. Mitad 2 — Delito Informático y Auditoría de SI/TI (Brecha Crítica Aterrizada a DVP)

### 3.1. Delito Informático (**Piattini & Del Peso**; **Lardent Cap. 22**)
- **Concepto:** Acción/omisión culpable en entorno informático tipificada por ley (computadora como **medio** o **fin**; delitos de cuello blanco).
- **7 Artífices:** **(1) Personal interno/ex-empleados (*Insiders* = riesgo #1 en DVP)**, (2) Hackers, (3) Crackers, (4) Phreakers, (5) Piratas, (6) Lamers, (7) Espías/Ciberterroristas.
- **Modalidades:** **Pasivos** (escucha/análisis tráfico → prevenir con cifrado) vs. **Activos** (suplantación, reactuación, modificación, degradación). **4 categorías al flujo:** Interrupción *(Disponibilidad)*, Intercepción *(Confidencialidad)*, Modificación *(Integridad)*, Fabricación *(Autenticidad)*.
- **9 Técnicas de fraude (Lardent):** **Data Diddling** *(la más frecuente: adulterar cargas de combustible en `SiCC` o certificaciones)*, Trojan Horse, **Técnica del Salame / redondeo** *(desvíos en Fondo Vial)*, Superzapping, Virus/Gusanos/Bombas lógicas, **Trap Doors** *(riesgo en desarrollo In-House)*, Piggy-backing, Ataque asincrónico y Scavenging/fuga.

### 3.2. Auditoría de SI/TI: Marco Completo Aplicado a DVP
- **Definiciones:** *General:* opinión profesional sustentada en procedimientos preestablecidos sobre información para evaluar funcionamiento y fiabilidad. *Lardent (5 propiedades):* **Vigencia, Concordancia, Permanencia del diseño, Eficiencia, Seguridad**. *Piattini:* salvaguarda de activos + integridad de datos (externa) + eficacia/eficiencia (interna). *(⚠️ Auditoría ≠ Seguridad ≠ Certificación de calidad).*
- **CII vs. Auditoría Interna vs. Auditoría Externa:**

| Rol / Unidad | Frecuencia | Dependencia jerárquica | Alcance y Fe Pública (en DVP) |
|---|---|---|---|
| **Control Interno Informático (CII)** | Día a día | Reporta al **Director de Informática / TICs** | Personal interno; controla versiones, SLA, producción diaria y licencias dentro del área TI. |
| **Auditoría Interna Informática** | Periódica (plan) | Staff del **Administrador General / Directorio** *(sin autoridad de línea)* | Todos los SI de la DVP (Fondo Vial, ERP, delegaciones); mejora continua; **sin fe pública**. |
| **Auditoría Externa Informática** | Puntual | Organismos externos / terceros *(sin vínculo laboral)* | Sistemas con impacto público / cumplimiento legal (Tribunal de Cuentas); **da fe pública** (demostrar 3 aspectos del management seguro). |

- **Proceso, Pruebas, Riesgos e Informes:**
  - **3 Etapas ISACA ↔ 6 Pasos:** Planeación *(1. alcance/objetivos, 2. estudio inicial entorno)* → Trabajo de campo *(3. ejecutar programa de revisión por área)* → Reporte y seguimiento *(4. cierre, 5. informe final firmado, 6. seguimiento recomendaciones)*.
  - **Evidencia (sustantivo):** *Relevante, Fiable, Suficiente (cantidad), Adecuada (calidad)*. **Pruebas (verbo):** **De cumplimiento** *(detalles / observación-indagación; prioritarias si control interno fuerte)* vs. **Sustantivas** *(procesamiento en paralelo, backups, inventario; prioritarias si control interno débil)*.
  - **3 Riesgos del Auditor:** **Inherente** *(de la actividad; baja con estudio inicial)*, **Control** *(no detectado por CII)*, **Detección** *(falla de pruebas del auditor — responsabilidad suya)*. **Deontología:** Beneficio del auditado e **Independencia**.
  - **4 Tipos de Informe (Lardent):** Sin salvedades | Con salvedades | Opinión adversa | Sin opinión. *(Estructura Lardent: Intro → Hallazgos → Acciones → **Opinión** → Anexos; **Soria pone Opinión primero**).*
  - **5 Áreas de Auditoría (Lardent):** (1) Función Informática (Cap. 21), (2) Desarrollo/Adquisición/Modificación (Caps. 23/25/26), (3) Sistemas Instalados y Proceso de Datos + Control Entrada (Caps. 25/26), (4) Seguridad + Continuidad (Caps. 22–24), (5) Aspectos Legales.

| Criterio (P2.5 Cuestionario) | Auditoría del Desarrollo — **Lardent** | Auditoría del Desarrollo — **Piattini & Del Peso** |
|---|---|---|
| 1. Objetivo principal | Calidad, oportunidad y eficiencia institucional (costo-beneficio). | Verificar cumplimiento técnico de **Métrica v3** e **ISACA** para detectar fallos de control. |
| 2. Estructuración / Flexibilidad | Flexible, adaptable a cada organismo y tamaño de proyecto. | Muy estructurado, rígido y formalizado. |
| 3. Mirada / Foco | Integral del negocio y el ciclo de vida + gestión. | Doble foco: (1) Organización del área (8 obj. A–G) y (2) Proyectos (análisis→implantación). |
| 4. Metodología | Revisión en **4 niveles**: Ciclo de vida, Documentación, Adquisición SW, Modificaciones. | *N* Objetivos de Control → Técnicas de Control → Pruebas de Cumplimiento. |
| 5. Alcance | Todo el ciclo de vida (hasta posinstalación y modificaciones). | Análisis hasta implantación (excluye explotación, mantenimiento y retiro). |
| 6. Rol e independencia en `ERP Vial` | Rol **asesor activo** durante el desarrollo (plantar pistas/controles), pero **otra persona** audita en producción (**Principio de Independencia**). | Auditor independiente verificando cumplimiento objetivo frente a estándares/evidencias. |

---

## 4. Mini-Batería *"¿Y si...?"*

1. **¿Y si el Director de TICs pide que el mismo auditor interno que asesoró el diseño de controles del `ERP Vial` lo audite ya en producción?**  
   Rechazarlo por **Principio de Independencia (Deontología)** y regla de **Lardent**: en desarrollo el auditor puede asesorar para incorporar pistas de auditoría y controles de entrada, pero en producción debe auditar **otra persona** para mantener objetividad.
2. **¿Y si al auditar el `Fondo Vial` encontrás que quien carga órdenes de pago también puede aprobarlas (control interno débil)?**  
   No alcanza con **pruebas de cumplimiento** (documentales); aplico **pruebas sustantivas o de validación** (cruce completo / procesamiento paralelo contra Contaduría, revisión de logs, conciliación de pagos) y reporto el **Riesgo de Control** como hallazgo en el informe.
3. **¿Y si se corta la fibra óptica principal de la Sede Central el día 28 en pleno cierre de certificaciones?**  
   Se activa conmutación automática **4G/5G** (**ruta alternativa** y **ruta diversificada** por otro trazado físico) + energía por **UPS/grupo electrógeno 8h** (agregado Prof. Soria). Si caen ≥2 delegaciones >4h, se activa el **DRP** (Nivel 3, Comité de Crisis) y operación manual aprobada por Contaduría con posterior acta de conciliación.
4. **¿Y si un playero de campamento adultera manualmente vales de `SiCC` (fraude *Insider* / *Data Diddling*)?**  
   Se mitiga con **SiCC Móvil** (captura en origen, validación de vehículo/operario, alertas de desvío), **segregación de funciones**, **pista de auditoría** y **pruebas sustantivas** cruzando litros despachados vs. tanques vs. km recorridos en `GesTaller`.
5. **¿Y si cuestionan que Red VPN arroje beneficio neto negativo (-$140.000) en `TP2` p. 25?**  
   Es una inversión **habilitante de disponibilidad**: sin VPN segura no se sostienen el **RPO/RTO** del ERP ni de `SiCC` en las 5 delegaciones, y su ausencia dispararía **consecuencias secundarias** (mora legal, fraude, parálisis operativa) mucho mayores a $140.000.
