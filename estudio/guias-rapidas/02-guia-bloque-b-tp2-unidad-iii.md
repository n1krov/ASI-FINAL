# Guía Rápida — Bloque B: TPI Parte 2 (Sec. 1–2) ↔ Unidad III (Subsistema de Aplicación)

> **Trazabilidad:** Basado en `docs/specs/guias-rapidas/SPEC.md`, `docs/03-mapa-tpi-teoria.md` (`TP2-01`..`TP2-05`, `Bloque D #3–#4`), `material/TPI-Parte-2-DVP/{Diccionario de Competencias, Nuevo Organigrama, Trabajo Práctico - Parte 2, Explicación - Trabajo Práctico - Parte 2}.pdf` y `material/Unidad-III-Completa/{Temario, Subsistema de Aplicación, Cuestionario de Autoestudio - Resolución}.pdf`.  
> **Autores oficiales permitidos (U.III):** **Chiavenato** (RRHH), **Robson** (RUO), **Puigjaner** (Rendimiento/Prestaciones/Carga) y **Molero** (Capacidad 0–5, Predicción, UPN) + **Martha Alles** (solo para competencias en `Diccionario de Competencias.pdf` y TP2 Punto 1.B).

---

## 1. Hilo Conductor Causal (Caso DVP Chaco)

El **Subsistema de Aplicación** actúa como puente operativo entre **Provisión** y **Mantenimiento** en dos frentes espejados: **RRHH** y **SI/TI**. En la DVP, el Dpto. de Informática actual (Clase XVII, desarrollo subordinado a servidores) y su gestión reactiva de infraestructura (**Nivel 0–1 de Molero**) no pueden sostener el `ERP Vial` ni `GeoVial`. Por eso TP2 propone: (1) reorganizar el área en la **Dirección de TICs** (modelo **RUO de Robson**, ubicación centralizada con IaaS en **ECOM Chaco**); (2) definir el perfil del **Director de TICs** por competencias (**Martha Alles**, que en examen debe integrarse con **Chiavenato**: socialización, roles, diseño situacional, DyAC, equipos y evaluación); y (3) pasar a una planificación de capacidad orientada al negocio (**Nivel 5 de Molero**) mediante **3 UPN** y curvas de carga (**Puigjaner/Molero**).

### Mapa Espejo y Bidireccionalidad (`Cuestionario U.III` P1.9, P2.13)
| Dimensión del Subsistema de Aplicación | Frente RRHH (Chiavenato) | Frente SI/TI (Robson + Puigjaner + Molero) |
|---|---|---|
| **1. Asignación / Estructuración** | Diseño y DyAC de cargos + **RUO** del área SI | Configuración + Planificación de capacidad / SLA |
| **2. Puesta en marcha / Normativa** | Socialización organizacional (1–5 días + tutor) | Explotación operativa + Marco normativo (Políticas→Guías) |
| **3. Medición / Control** | Evaluación del desempeño (+ entrevista devolución) | Evaluación de rendimiento/prestaciones + *tuning* |
| **Ciclo ↔ Provisión** | DyAC fija perfiles y Eval. detecta faltantes → dispara Provisión | Evaluación + UPN + Capacidad detectan fin de *tuning* → disparan nueva Provisión (con modelo **funcional** para *benchmarking*) |

---

## 2. Reestructuración DVP Traducida a RUO (Robson)

> ⚠️ **Trampa clave (`Cuestionario U.III` P1.10):** **RUO refiere al ÁREA de SI y sus RRHH (definición organizativa), NO a las aplicaciones ni a la tecnología.** Además, TP2 tiene **2 organigramas en conflicto**: vale **V3 (`TP2` p. 3)**, NO V2 (`pp. 5–35`).

- **Estructura V3 válida (`TP2` p. 3):** `Dirección de TICs` (**Clase XIX**, depende del Adm. General) → **3 Dptos. (Clase XVIII)**:
  1. **Dpto. Gestión de Datos y Analítica** *(área core)*: `Div. SIG y Datos Espaciales` + `Div. Inteligencia de Negocios`.
  2. **Dpto. Desarrollo de Soluciones**: `Div. Arquitectura y Prog.` + `Div. Análisis Funcional` *(segregación Dev vs. QA)*.
  3. **Dpto. Operaciones y Servicios [Internos]**: `Div. Infraestructura y Ciberseg.` (SLA ECOM) + `Div. Mesa de Ayuda y Soporte`.
- **R — Rol (¿Qué hacen?):** Evoluciona de *hacer algo para ellos* (**Modelo de Servicio** = centro de reparaciones) hacia *hacer algo con ellos* (**Participación** / **Expansión** con arquitectura API/PostGIS, apuntando a **Ventaja Estratégica**). Debe cubrir **3 roles lógicos**: (1) Infraestructura/Operación, (2) I+D largo plazo y (3) Facilitar usuario final.
- **U — Ubicación (¿Dónde deciden?):** **Centralizada** (retiene en Sede Central decisiones estratégicas, presupuesto, estándares, BD, designación de jefes y desarrollo *In-House*). Solo terceriza alojamiento físico (**IaaS ECOM Chaco**) bajo SLA (**99,5% 07–14h; escalabilidad <24h; RPO 12h; RTO 4h**) — ⚠️ *Error en TP2 p. 5:* la penalización cita caída de *GeoVial* impidiendo certificar obras, pero las certificaciones corren en el **ERP Vial**.
  - **Trampa Ubicación:** El verdadero opuesto a *Centralizada* es **Delegada** (dispersión geográfica + de *management* en usuarios; exige automatizar seguridad/red), **NO Descentralizada** (que son simples réplicas operativas sin delegar desarrollo).
- **O — Organización (¿Cómo se disponen?):** Cubre los **3 niveles gerenciales** (**Información/CIO** = Director TICs; **Uso** = 3 Jefes Dpto.; **Tecnología** = Divisiones técnicas) y combina **4 enfoques estructurales coexistentes** (Robson): **Bases de Datos** (Dpto. Datos/Analítica), **Grupos de Proyectos** (Desarrollo — cuidar de no crear *"murallas chinas"* ni cargas desparejas), **Centro de Información** (BI/SIG) y **Estructura Externa / SLA** (IaaS ECOM).

---

## 3. Puente Martha Alles (TP2) ↔ Chiavenato (Unidad III Oficial)

| Qué hizo `TP2` (`pp. 5–7` + `Diccionario de Competencias.pdf`) | Qué exige la teoría oficial de **Chiavenato** (lo que falta en `TP2`) |
|---|---|
| Aplicó **Martha Alles** **solo** al `Director de TICs`: competencias conductuales (10–20 años), 3 niveles (**cardinales**, **específicas gerenciales**, **específicas por área**), 9 competencias en grados **A y B** *(en escala A–D donde **D = mínimo requerido, NO ausencia**)*, Trilogía de diccionarios, Entrevista BEI y codesarrollo. *(Nota: en `Nuevo Organigrama` `Liderazgo Ejecutivo` era B y en `TP2` sube a A).* | 1. **Diseño de cargos:** Usar **Modelo Situacional/Contingencial** (estructura + tarea + persona; **3 estados psicológicos** + **5 dimensiones V-A-S-I-R**: *Variedad, Autonomía, Significado, Identidad, Retroalimentación*) + **enriquecimiento horizontal** (mismo nivel) y **vertical** (más planeación/control; riesgo = resistencia al cambio).<br>2. **DyAC completa:** Sumar **aspectos intrínsecos** (qué/cuándo/cómo/por qué) + **4 áreas extrínsecas / 16 factores** (intelectuales 5, físicos 4, responsabilidades implícitas 5, condiciones 2), elegidos por **Universalidad (≥75%)** y **Discriminación**, con **Entrevista/Mixto** (para Director TICs) y **Observación+Entrevista** (para técnicos). Responsabilidad **de línea** + función **de staff**.<br>3. **Socialización:** 3 momentos + **5 métodos** (selección, tarea inicial retadora, tutor, grupos, programa 1–5 días) + **Plan de carrera** (resuelve tensión *Socialización vs. Personalización*).<br>4. **Sistema de roles:** **4 discrepancias** (expectativa, con el rol, retroalimentación de la discrepancia, en el desempeño).<br>5. **Equipos formales / de proyecto:** **5 etapas** (Formación → **Tormenta** → Normatividad → Desempeño → Disolución), **8 características** de equipo efectivo, y **5 rasgos de proyecto** (creados por tarea, **«multiculturales»**, efímeros, subordinados al objetivo).<br>6. **Evaluación de desempeño:** **7 responsables** (incl. **APO 6 pasos** y **360°**), **6 métodos tradicionales** (Escalas gráficas sufre *efecto halo* → neutralizado por **Elección forzada**; **Investigación de campo** = el más completo), cierre obligatorio con **Entrevista de devolución**. |

---

## 4. Puigjaner y Molero Aplicados a la DVP

### 4.1. Rendimiento vs. Prestaciones, Variables y Opciones de Mejora (**Puigjaner**)
- **Rendimiento (mirada interna):** eficacia/eficiencia con que el SW usa el HW bajo una carga (**7 variables internas** medidas con monitor: *utilización, solapamiento, overhead, factor carga multiprogramación, fallos de página, ganancia multiprogramación, swapping*).
- **Prestaciones (mirada externa):** servicio observable por el usuario/SLA (**3 variables externas**: *productividad/throughput, capacidad, tiempo de respuesta* + **5 de comportamiento**: *fiabilidad, disponibilidad, seguridad, performabilidad, mantenibilidad*).
- **3 Sistemas:** *Batch* (turnaround + productividad); *Transaccional* (**Tiempo respuesta = reacción + ejecución + retorno** + productividad); *Interactivo* (**Tiempo de reflexión $Z$** + respuesta + productividad).
- **3 Técnicas:** **Monitorización** (sistema real), **Modelado** (cuando HW/SW **no está instalado**, ej. `ERP Vial` antes del despliegue) y **Benchmarking** (prototipo frente a carga representativa).
- **4 Niveles de representatividad de carga:** **Físico** (*tuning*, capacidad residual) | **Virtual** (ampliación) | **Funcional** (independiente del sistema → **selección y planificación de capacidad**) | **Comportamiento**. *(Cargas de test: Reales [no reproducibles], Sintéticas naturales/híbridas, Artificiales).*
- **5 Opciones de mejora (orden racional antes de gastar):** (1) **Tuning de 8 parámetros del SO** (*quantum*, prioridad, multiprogramación, partición memoria, ventana trabajo, máx. fallos página, índice supervivencia, máx. usuarios) → (2) Modificar programas (modifica la carga) → (3) Políticas SO → (4) Equilibrar carga → (5) **Ampliar HW** (VMs en ECOM).

### 4.2. Planificación de Capacidad, 6 Niveles, Predicción y 3 UPN (**Molero**)
- **Capacidad Adecuada:** Función de (1) **SLA / QoS** ($\text{Desviación QoS} = \frac{\text{QoS conseguida} - \text{QoS deseada}}{\text{QoS deseada}}$), (2) **Arquitectura** y (3) **Presupuesto / TCO** (implementación + operación). Metodología en **5 pasos**: instrumentar → monitorizar → caracterizar carga → predecir rendimiento → seleccionar alternativa.
- **Contradicción Niveles de Molero (`TP2` pp. 7–8 vs. Teoría Oficial):** `TP2` simplifica en 3 nombres (*Componente, Sistema, Negocio*); la teoría oficial exige **6 niveles (0 a 5)**: **N0** reactivo → **N1** tendencia en picos → **N2** uso por recurso/carga → **N3** análisis automático → **N4** predice SLA desde capacidad → **N5** predice SLA directo desde **UPN**. *(DVP AS-IS = **N0–1** → TO-BE = **N5**).*
- **3 UPN DVP (completar los 3 eslabones: `UPN → Transacciones → Recursos físicos`):**
  1. `Certificaciones de Obra` (ERP): carga **cíclica mensual** (⚠️ *Error Gráfico A `TP2` p. 10:* texto dice pico días 25–30, gráfico cae tras día 25). Cierre estresa **CPU/RAM**; histórico → **Disco**.
  2. `Mapas / Inventario Espacial` (GeoVial): renderizado interactivo → **RAM/GPU/CPU**; capas → **Disco**.
  3. `Ensayos de Laboratorio` (LabVial): pico **10:30–12:30** y cae a **0% a las 14:00** *(en `Explicación TP2` dice 13:00)* → **CPU** en emisión y **Disco** a largo plazo.

| Patrón histórico de la UPN / Carga | Técnica cuantitativa (**Molero**) | Regla y ejemplo en DVP |
|---|---|---|
| **Estacional / Cíclico** *(picos por calendario)* | **Suavizado Exponencial** $f_{t+1} = f_t + \alpha(y_{t+1}-f_t)$ | `Certificaciones de Obra` a fin de mes. *(Matiz: p. 78 del apunte dice "no estacional", pero criterio de cátedra pp. 76/80 y Cuestionario asignan cíclicos/estacionales aquí).* |
| **Tendencia** *(crecimiento/caída lineal)* | **Regresión Lineal** $y = a + b \cdot x$ | Crecimiento sostenido anual de `Mapas` o nuevos campamentos conectados. |
| **Estacionario** *(estable sin tendencia)* | **Medias Móviles** ($n$ minimizando ECM) | Volumen diario estable de trámites administrativos fuera de picos. |

---

## 5. Mini-Batería *"¿Y si...?"*

1. **¿Y si las 5 Delegaciones Zonales exigen autonomía para contratar programadores y desarrollar apps locales?**  
   Explicar que eso sería ubicación **Delegada** (verdadero opuesto a centralizada): rompería estándares de datos y multiplicaría costos ocultos. En DVP conviene **Centralizar** desarrollo, BD, seguridad y presupuesto, y **Descentralizar** únicamente el soporte operativo territorial.
2. **¿Y si el `ERP Vial` se vuelve lento los días 25–30 durante el cierre de certificaciones en ECOM?**  
   Primero mido **variables externas** (tiempo respuesta = reacción + ejecución + retorno) e **internas** (CPU, fallos de página, *swapping*, *overhead*). Luego aplico las 5 opciones de **Puigjaner** en orden: *tuning* SO / equilibrado / optimizar consultas antes de pedir ampliación elástica de RAM/CPU al SLA de ECOM.
3. **¿Y si te piden evaluar el desempeño del nuevo equipo In-House del `ERP Vial` al cumplir su primer año?**  
   Complemento Alles con **Chiavenato**: aplico **APO actual** (objetivos consensuados en 6 pasos) + **360°** (o **Investigación de campo** si necesito detectar causas profundas con RRHH), evitando el *efecto halo* de escalas gráficas y cerrando con la **entrevista de devolución**.
4. **¿Y si hay que predecir la carga de `GeoVial` antes de que esté instalado en producción?**  
   Uso técnica de **Modelado** (Puigjaner: cuando el HW/SW aún no está instalado) con modelo de carga **Funcional** (independiente del sistema) + los **3 eslabones de UPN** (`Mapas/consultas → Transacciones → CPU/RAM/Disco`) para proyectar **Nivel 5 de Molero**.
5. **¿Y si en el equipo del proyecto `ERP + GeoVial` surgen roces entre ingenieros viales, contadores y programadores?**  
   Un equipo de proyecto es **«multicultural»** y efímero (Chiavenato): el Director de Proyecto/TICs debe acortar la etapa de **Tormenta** clarificando roles (evitar las **4 discrepancias de rol**), reglas de **Normatividad** y retroalimentación continua.
