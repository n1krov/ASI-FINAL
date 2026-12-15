# Guía Rápida — Bloque B: TPI Parte 2 (Sec. 1–2) ↔ Unidad III (Subsistema de Aplicación)

> **Trazabilidad:** Basado en `docs/specs/guias-rapidas/SPEC.md`, `docs/03-mapa-tpi-teoria.md` (`TP2-01`..`TP2-05`, `Bloque D #3–#4`), `material/TPI-Parte-2-DVP/{Diccionario de Competencias, Nuevo Organigrama, Trabajo Práctico - Parte 2, Explicación - Trabajo Práctico - Parte 2}.pdf` y `material/Unidad-III-Completa/{Temario, Subsistema de Aplicación, Cuestionario de Autoestudio - Resolución}.pdf`.  
> **Autores oficiales permitidos (U.III):** **Chiavenato** (RRHH), **Robson** (RUO), **Puigjaner** (Rendimiento/Prestaciones/Carga) y **Molero** (Capacidad 0–5, Predicción, UPN) + **Martha Alles** (solo para competencias en `Diccionario de Competencias.pdf` y TP2 Punto 1.B).

---

## 1. Hilo Conductor en Criollo + Mapa Espejo (RRHH ↔ SI/TI)

* **¿Qué es el Subsistema de Aplicación?** Es el **puente operativo** entre la **Provisión** (traer gente o comprar/desarrollar HW y SW) y el **Mantenimiento** (retener talento o conservar infraestructura). No alcanza con contratar programadores ni alquilar servidores en **ECOM Chaco**: hay que definir quién hace qué, cómo se organiza el área, bajo qué reglas se trabaja y cómo se mide si cumple lo prometido.
* **Diagnóstico DVP:** El Dpto. de Informática original (Clase XVII, Desarrollo subordinado a Servidores) y su gestión reactiva de fierros (**Nivel 0–1 de Molero**) no podían sostener `ERP Vial` ni `GeoVial`. Por eso TP2 crea la **Dirección de TICs** (RUO), define competencias del Director (Alles + Chiavenato) y planifica capacidad por negocio (Puigjaner + Molero).

| Dimensión del Subsistema | Frente RRHH (**Chiavenato**) | Frente SI/TI (**Robson + Puigjaner + Molero**) |
|---|---|---|
| **1. Asignación / Estructuración** | Diseño y DyAC de cargos + **RUO** del área SI | Configuración + Planificación de capacidad / SLA |
| **2. Puesta en marcha / Normativa** | Socialización organizacional (1–5 días + tutor) | Explotación operativa + Marco normativo (Políticas→Guías) |
| **3. Medición / Control** | Evaluación del desempeño (+ entrevista devolución) | Evaluación de rendimiento/prestaciones + *tuning* |
| **Ciclo ↔ Provisión** | DyAC fija perfiles y Eval. detecta faltantes → dispara Provisión | Eval. + UPN detectan fin de *tuning* → disparan nueva Provisión (con carga **funcional** para *benchmarking*) |

---

## 2. Modelo RUO de Robson (Organización del Área SI/TI)

> ⚠️ **Trampa #1 de Examen:** **RUO refiere al ÁREA de SI/TI y sus RR.HH. (decisión ORGANIZATIVA, no tecnológica).** No significa dónde están los racks ni las apps. Busca **efecto sinérgico** resolviendo 6 elementos (especialización, departamentalización, cadena de mando, tramo de control, centralización/descentralización y formalización).

### 2.1. R — Rol (¿Qué relación tiene el área SI con el negocio?)
* **Teoría en criollo:** Define si Sistemas trabaja encerrado como taller técnico o como socio del negocio. Evoluciona en **5 etapas** (`1. hacerles algo a ellos` → `2. hacer algo para ellos` → `3. hacer algo con ellos` → `4. ayudarlos a hacerlo solos` → `5. mantener depósito de info`) y debe cubrir **3 roles lógicos**: *(a)* **Infraestructura/Operación diaria**, *(b)* **I+D a largo plazo** (separada de urgencias) y *(c)* **Facilitar usuario final** (asesoramiento para dar autonomía).

| Modelo de Rol (Robson) | Qué es en criollo | Cuándo conviene elegirlo | Ejemplo concreto |
|---|---|---|---|
| **1. Servicio** | Usuario pide y SI entrega por obligación de soporte. | Áreas iniciales o soporte básico de tickets/PCs. | Vieja Informática DVP reparando PCs (AS-IS). |
| **2. Participación** | SI y usuarios diseñan codo a codo, pero SI **sigue siendo soporte separado**. | Proyectos funcionales con áreas usuarias maduras. | Analistas funcionales armando módulos con Contaduría. |
| **3. Vendedor** | SI comercializa y cobra sus servicios compitiendo con externos. | Holdings o áreas de TI que facturan a terceros. | Caso *Agunsa* (cátedra) o ECOM vendiendo IaaS. |
| **4. Expansión** | SI custodia arquitectura común (datos maestros, APIs) para que áreas configuren. | Entornos con múltiples apps conectadas a un núcleo común. | DVP integrando `ERP + GeoVial + SiCC` vía APIs/PostGIS. |
| **5. Ventaja Estratégica** | Unión total: **SI y negocio forman un solo equipo** que cocrea valor. | Cuando TI define el éxito estratégico del organismo *(no es mero soporte)*. | Director TICs co-decidiendo Fondo Vial y obra pública (TO-BE). |

### 2.2. U — Ubicación (¿Dónde se decide y gestiona el área de SI?)
* **Regla de Robson:** Decisiones **estratégicas** (*fondos, presupuestos, gerente SI, salarios*) tienden a centralizarse; las **operativas/producción** pueden descentralizarse según el caso.

| Ubicación (Robson) | Qué es en criollo | Pros y Contras | Cuándo elegirla + Ejemplo |
|---|---|---|---|
| **1. Centralizada** | Una gerencia única retiene decisiones, estándares, BD, presupuesto y desarrollo. | **+** Control, seguridad, integridad BD, escala, especialistas. **-** Lejanía del día a día, lentitud en nichos, costo WAN. | Integración crítica y foco en **eficiencia**: contabilidad pública, **DVP** (Sede Central decide BD y desarrollo *In-House*). |
| **2. Descentralizada** | Minidepartamentos locales que **replican** la sede central: operan cerca pero **sin desarrollo autónomo**. | **+** Soporte cercano. **-** Duplica costos fijos, aísla técnicos; no delega gestión. | Sedes con operación local repetitiva bajo regla central: **Sysacad** en cada regional UTN o **soporte local** en 5 delegaciones DVP. |
| **3. Delegada** *(opuesto real)* | Dispersión geográfica y de **management**: el usuario local decide qué desarrollar y cómo procesar. | **+** Rapidez, dato en origen (**efectividad**). **-** Silos, datos incompatibles; obliga a **automatizar seguridad y red**. | Unidades de negocio autónomas con procesos distintos: sucursales que hacen sus propios expedientes/apps (*evitar en DVP*). |

### 2.3. O — Organización (¿Cómo se ordena internamente el área?)
* **3 Niveles gerenciales (Robson):** **(1) Admin. de la Información** (*Estratégico / CIO* — qué valor aporta SI al negocio; ej. Director TICs); **(2) Admin. del Uso** (*Táctico / Jefes Dpto.* — qué sistemas usar y políticas; ej. Jefe Desarrollo o Datos); **(3) Admin. de la Tecnología** (*Operativo / CTO y Divisiones* — qué versión instalar y cómo configurar; ej. Infraestructura).

| Enfoque estructural (coexisten) | Qué es en criollo | Cuándo conviene | Riesgo o alerta / Ejemplo |
|---|---|---|---|
| **1. Tradicional (Centro Datos)** | Separa turnos de Operación y Desarrollo (analistas aparte de programadores). | Operaciones batch muy rígidas y estables. | Burocracia y sistemas aislados (*proscriptos*). |
| **2. Bases de Datos** | Separa datos de aplicaciones bajo un **DBA** común. | Cuando múltiples sistemas comparten datos maestros. | Exige gobierno fuerte; en DVP: **Dpto. Datos y Analítica**. |
| **3. Proyectos Funcionales** | Agrupa analistas/programadores por área usuaria (matricial). | Proyectos complejos cerca del usuario (`ERP Vial`). | Crea **«murallas chinas»** (silos) y cargas desparejas. |
| **4. Centro de Información** | Unidad asesora para BI y usuario final autónomo. | Organizaciones que quieren tableros y autoservicio. | En DVP: `Div. Inteligencia de Negocios + SIG`. |
| **5. Estructuras Externas** | Relación con clientes internos o proveedores por **SLA / outsourcing**. | Tercerizar fierros u operación no core sin perder control. | Dependencia del proveedor; en DVP: **IaaS ECOM Chaco**. |

### 2.4. Bajada a TP2 DVP (`pp. 3–5`) y 3 Flancos Críticos
* **Qué hizo TP2:** Eleva Informática (Clase XVII) a **Dirección de TICs (Clase XIX)** bajo el Administrador General con **3 Dptos. (Clase XVIII) y 6 Divisiones**: **(1) Gestión de Datos y Analítica** *(core)* (`Div. SIG` + `Div. BI`), **(2) Desarrollo de Soluciones** (`Div. Arquitectura/Prog.` + `Div. Análisis Funcional`, segregando Dev/QA) y **(3) Operaciones y Servicios** (`Div. Infraestructura/Ciberseg.` + `Div. Mesa de Ayuda`). El **Rol** pasa de *Servicio* a *Participación/Expansión* hacia *Ventaja Estratégica*; **Ubicación Centralizada** (solo aloja fierros IaaS en **ECOM** con **SLA 99,5% 07–14h; <24h escalar; RPO 12h; RTO 4h**) y combina 4 enfoques (BD + Proyectos + Centro Info + SLA).
* **Flancos a blindar en oral:** **(1) Doble organigrama V3 vs. V2:** vale **V3 (`p. 3`)**; desde `p. 5` a `p. 35` (atribuciones y Comité de Crisis `p. 30`) TP2 arrastra nombres V2 dejando afuera al área core `Datos y Analítica`. **(2) Trampa RUO (`p. 4`):** TP2 confunde ubicación organizativa con alojamiento físico de servidores (*"Supercentros"*). **(3) Error SLA (`p. 5`):** penalización dice *"si cae GeoVial impidiendo certificar obras"*, pero certificar obras corre en el **ERP Vial**.

---

## 3. Aplicación de RRHH: Chiavenato (Oficial) + Puente Martha Alles

> ⚠️ **Alerta de examen:** `TP2` (`pp. 5–7`) aplicó **Martha Alles** **solo** al `Director de TICs` y omitió a **Chiavenato** (bibliografía oficial de Unidad III). En el oral usás **ambos**: Alles en competencias conductuales y Chiavenato en diseño, DyAC, socialización, roles, equipos y evaluación.

### 3.1. Diseño de Cargos (Chiavenato)
Fija 4 condiciones (*qué hace, cómo, a quién reporta, a quién supervisa*) y distingue *Tarea → Atribución → Función → Cargo → Puesto*.

| Modelo de Diseño | Cómo concibe tarea y persona | Cuándo conviene | Límite / Aplicación DVP |
|---|---|---|---|
| **1. Clásico / Tradicional** | Tareas simples, rígidas y repetitivas (*hombre económico*). | Solo rutinas mecánicas de bajísima variación. | Genera rotación y apatía (**no usar en TICs**). |
| **2. Humanista** | Mantiene la tarea rígida, pero suma grupos y trato social. | Cuando la tecnología impide cambiar la tarea pero urge clima. | Parcial: no da autonomía sobre el trabajo mismo. |
| **3. Situacional / Contingencial** | Integra **estructura + tarea + persona** asumiendo autocontrol. | Cargos complejos, creativos y cambiantes (**vigente**). | Ideal para **Director TICs, Jefes y Devs DVP**. |

* **5 Dimensiones esenciales del Situacional (V-A-S-I-R)** para lograr los **3 estados psicológicos** (*trabajo significativo, responsabilidad por resultados, conocimiento de resultados*): **Variedad** de habilidades, **Autonomía**, **Significado** de la tarea, **Identidad** con la obra completa y **Retroalimentación**. Se amplía mediante **enriquecimiento horizontal** (más tareas del mismo nivel) o **vertical** (más planeación/control; riesgo = ansiedad/resistencia si no se acompaña).

### 3.2. Descripción y Análisis de Cargos — DyAC (Chiavenato)
* **Descripción (intrínseco):** *qué hace, cuándo, cómo y por qué*. **Análisis (extrínseco):** qué exige al ocupante en **4 áreas / 16 factores** (*Intelectuales 5, Físicos 4, Responsabilidades implícitas 5, Condiciones de trabajo 2* — en DVP destaca *información confidencial* de licitaciones/Fondo Vial). **Responsabilidad de línea** (jefes informan) + **función de staff** (RRHH recolecta). En planeación, los factores se eligen por **Universalidad (≥75% de cargos)** y **Discriminación (varían entre cargos)**.

| Método de Recolección DyAC | Cómo funciona en criollo | Cuándo elegirlo (y cuándo NO) | Ejemplo DVP |
|---|---|---|---|
| **1. Observación directa** | El analista mira trabajar al ocupante sin interferir y anota. | Cargos operativos simples/repetitivos. **Nunca** para directivos o intelectuales. | Operador de mesa de entrada o playero `SiCC`. |
| **2. Cuestionario** | El ocupante o jefe llena un formulario estructurado escrito. | Muchos cargos dispersos geográficamente y bajo presupuesto *(es superficial)*. | Relevamiento masivo inicial en 5 delegaciones. |
| **3. Entrevista directa** | Conversación cara a cara analista–ocupante–jefe con guía. | Cargos complejos, técnicos o gerenciales; máxima calidad (exige analista hábil). | Jefes de Dpto. y análisis funcional del `ERP`. |
| **4. Métodos mixtos** | Combina dos técnicas (ej. cuestionario previo + entrevista de cierre). | Cuando buscás velocidad **sin perder profundidad ni validar en línea**. | **Ideal para `Director de TICs`** (cuest. + entrevista) o técnicos (obs. + entrev.). |

### 3.3. Socialización Organizacional y Sistema de Roles (Chiavenato)
* **Socialización:** Inculcar normas, valores y cultura en **3 momentos** (*Inicio* en selección → *Desarrollo* intensivo **1 a 5 días** + tutor → *Finalización* al aceptar normas). Resuelve la tensión **Socialización** (empresa moldea persona) vs. **Personalización** (persona adapta empresa) con un **Plan de Carrera**. Usa **5 métodos**: selección planeada, tarea inicial retadora, gerente como tutor, grupos de trabajo («escuela informal») y programa de integración. *(TP2 lo omitió → proponer programa 1–5 días sobre Ley 4.787 + Administrador como tutor del Director).*
* **Sistema de Roles y 4 Discrepancias:** La empresa es un sistema de roles superpuestos. Pueden fallar 4 eslabones entre lo pedido y lo evaluado:

| Discrepancia de Rol | Qué falla en criollo | Ejemplo concreto en DVP |
|---|---|---|
| **1. De la expectativa** | Lo que el jefe espera ≠ lo que el empleado **interpretó**. | Adm. Gral. espera rol estratégico y Director TICs cree que debe programar (agravado por V2/V3). |
| **2. Con el rol** | Entendió bien, pero **no logra hacerlo** (falta capacidad/medios). | Analista entiende qué es QA pero carece de ambiente de pruebas separado. |
| **3. Retroalimentación de discrepancia** | Lo que el empleado **hizo** ≠ lo que el jefe **vio o midió**. | Soporte resuelve 40 tickets por teléfono sin sistema de registro y figura ocioso. |
| **4. En el desempeño** | Brecha final entre comportamiento controlado y expectativa original. | Cierre de año donde los proyectos entregados no cubren el plan estratégico. |

### 3.4. Equipos Formales y de Proyecto (Chiavenato)
* A diferencia de un *grupo de trabajo* (responsabilidad individual), un **equipo efectivo** logra **sinergia positiva** y responsabilidad mutua (**8 características**: objetivos claros, habilidades técnicas/interpersonales, confianza, compromiso, comunicación, negociación, liderazgo apropiado, apoyo). Pasa por **5 etapas**: **(1) Formación** *(incertidumbre)* → **(2) Tormenta** *(conflictos por poder/jerga — el líder debe acortarla rápido)* → **(3) Normatividad** *(reglas compartidas)* → **(4) Desempeño** *(producción plena)* → **(5) Disolución** *(propia de proyectos)*.
* **Equipos de proyecto «multiculturales»:** Creados por tarea, efímeros y mezclando disciplinas/jergas distintas. *En DVP:* el equipo de `ERP Vial + GeoVial` une ingenieros viales, contadores y programadores; el Director debe acortar la *Tormenta* fijando glosario común y metas claras.

### 3.5. Evaluación del Desempeño (Chiavenato) + Puente Martha Alles (TP2)
* **7 responsables:** Gerente, Autoevaluación, **Empleado + Gerente (APO actual en 6 pasos**: metas por consenso → compromiso → negociación recursos → desempeño → medición → retroalimentación), Equipo, RRHH, Comité y **Evaluación 360°**. Cierra **siempre** con la **Entrevista de devolución**.

| Método Tradicional | Cómo funciona en criollo | Cuándo elegirlo | Sesgo o límite clave |
|---|---|---|---|
| **1. Escalas gráficas** | Grilla con factores y grados (Malo a Óptimo). | Evaluación masiva rápida y fácil de entender. | **Efecto halo** (subjetividad y generalización). |
| **2. Elección forzada** | Bloques de frases descriptivas obligando a elegir + y -. | Cuando querés **neutralizar el efecto halo** del jefe. | Costoso/complejo de diseñar; poca devolución. |
| **3. Investigación de campo** | Especialista staff entrevista al jefe paso a paso sobre cada persona. | Problemas serios de desempeño o áreas clave (**el más completo**). | Lento y muy costoso para toda la nómina. |
| **4. Incidentes críticos** | Registra solo hechos excepcionalmente buenos o muy malos. | Seguimiento continuo de conductas clave de seguridad/soporte. | Ignora el desempeño normal cotidiano. |
| **5. Comparación por pares** | Compara empleados de dos en dos en cada factor. | Equipos chicos cuando el método formal es débil. | Poco útil para feedback individual profundo. |
| **6. Frases descriptivas** | Marca "sí/no" frente a frases prearmadas sin bloques forzados. | Alternativa simple a escalas con menor peso numérico. | Sigue siendo vulnerable a sesgos del evaluador. |

* **Puente con Martha Alles (`TP2 pp. 5–7` + `Diccionario de Competencias.pdf`):** Modelo a largo plazo (**10–20 años**) centrado en **competencias conductuales** (*características de personalidad hechas comportamiento*, distintas del saber técnico), en **3 niveles** (*cardinales, específicas gerenciales, específicas por área*), grados **A–D** (**D = mínimo requerido, NO ausencia**), **Trilogía** (diccionarios competencias/comportamientos/preguntas), entrevista **BEI** y **codesarrollo**. *En TP2:* aplicado solo al `Director de TICs` (9 competencias A/B; alerta: `Liderazgo Ejecutivo` era B en `Nuevo Organigrama` y sube a A en `TP2`); falta definir evaluación periódica para toda el área → proponer **APO + 360°**.

---

## 4. Aplicación de HW y SW: Puigjaner y Molero

### 4.1. Rendimiento vs. Prestaciones, Sistemas, Técnicas y Carga (**Puigjaner**)
* **Rendimiento (mirada interna):** eficiencia con que el SW usa el HW bajo una carga (**7 variables internas** con monitor: *utilización, solapamiento, overhead del SO, factor carga multiprogramación, ganancia multiprogramación, fallos de página, swapping*).
* **Prestaciones (mirada externa):** servicio visible por el usuario/SLA (**3 variables externas**: *productividad/throughput, capacidad, tiempo de respuesta* + **5 de comportamiento**: *fiabilidad, disponibilidad, seguridad, performabilidad, mantenibilidad*).

| Tipo de Sistema | Cómo trabaja en criollo | Métricas clave | Ejemplo real / DVP |
|---|---|---|---|
| **1. Batch (por lotes)** | Procesa colas de trabajos sin usuario esperando en vivo. | *Turnaround time* (envío→fin) + productividad. | Liquidación masiva nocturna de haberes/cierre. |
| **2. Transaccional** | Pedidos breves concretos con respuesta rápida y alta concurrencia. | **T. respuesta = reacción + ejecución + retorno** + productividad. | Registrar vale en `SiCC` o emitir orden en `ERP`. |
| **3. Interactivo** | Diálogo paso a paso humano–sistema en sesión continua. | Suma **Tiempo de reflexión ($Z$)** del usuario + T. respuesta. | Analista explorando capas en `GeoVial` o `BI`. |

| Técnica de Evaluación | Qué hace en criollo | Cuándo elegirla (regla de oro) | Ejemplo DVP |
|---|---|---|---|
| **1. Monitorización** | Mide el sistema **real funcionando** con monitores SW/HW. | Diagnosticar cuellos de botella en producción ya instalada. | Medir CPU/disco del `ERP` el día 28 en ECOM. |
| **2. Modelado** | Representa matemáticamente el sistema sin ejecutar el real. | **OBLIGATORIA si HW o SW aún NO está instalado** o para predecir. | Proyectar capacidad de `GeoVial` antes del despliegue. |
| **3. Benchmarking** | Ejecuta carga de prueba estándar sobre prototipo o equipo candidato. | Comparar hardware/bases de datos antes de comprar/contratar. | Probar 2 arquitecturas de BD espacial antes de licitar. |

* **Carga y sus 4 Niveles:** La carga real no es reproducible; por eso se construyen cargas de test (**Reales**, **Sintéticas** o **Artificiales**). Los 4 niveles responden a *para qué* modelás:
  1. **Físico:** mide consumo real de recursos (CPU, E/S) → sirve para ***tuning*** y capacidad residual.
  2. **Virtual:** modela procesos lógicos/programas → sirve para estudiar **ampliación** del sistema actual.
  3. **Funcional:** describe transacciones de negocio **independientes del sistema físico** → ideal para **selección de equipos y planificación de capacidad** (cuando cambiás de plataforma).
  4. **Comportamiento:** modela conducta estadística de usuarios (tasas de llegada, $Z$).
* **5 Opciones de Mejora en orden racional (antes de gastar plata en fierros):** **(1) Tuning de 8 parámetros del SO** (*quantum, prioridad, multiprogramación, partición memoria, ventana trabajo, máx. fallos página, índice supervivencia, máx. usuarios*) → **(2) Modificar programas** (optimizar código/consultas; cambia la carga) → **(3) Políticas del SO** (planificación CPU/memoria) → **(4) Equilibrar carga** (mover procesos a horarios valle) → **(5) Ampliar/sustituir HW** *(recién al final escalar VMs en ECOM)*.

### 4.2. Planificación de Capacidad, 6 Niveles, UPN y Predicción (**Molero**)
* **Capacidad Adecuada:** Equilibrio entre **(1) SLA / QoS** ($\text{Desviación QoS} = (\text{QoS}_{\text{conseguida}} - \text{QoS}_{\text{deseada}}) / \text{QoS}_{\text{deseada}}$), **(2) Arquitectura** y **(3) Presupuesto / TCO**. Pasos: *instrumentar → monitorizar → caracterizar carga → predecir → seleccionar alternativa*.
* **Los 6 Niveles de madurez (0 a 5):** **N0** Reactivo (apagar incendios) → **N1** Tendencia solo en picos → **N2** Consumo preciso por recurso y carga → **N3** Análisis/predicción automática de carga → **N4** Predice SLA desde capacidad técnica → **N5** Predice SLA directo desde **UPN** *(variables del negocio traducidas en **3 eslabones**: `UPN → Transacciones → CPU/RAM/Disco`)*.

| Técnica Cuantitativa (Molero) | Patrón Histórico (Criterio Cátedra) | Cuándo elegirla y fórmula | Ejemplo concreto en DVP |
|---|---|---|---|
| **1. Suavizado Exponencial** | **Estacional / Cíclico** *(picos por calendario)* | Cuando hay picos repetidos fin de mes/época y querés pesar más lo reciente: $f_{t+1} = f_t + \alpha(y_{t+1}-f_t)$. *(Matiz: p. 78 técnica dice "no estacional", pero pp. 76/80 y Cuestionario asignan cíclicos aquí)*. | `Certificaciones de Obra` del `ERP Vial` los días 25–30. |
| **2. Regresión Lineal** | **Tendencia** *(crecimiento o caída sostenida)* | Cuando una variable crece/baja linealmente en el tiempo o con la UPN: $y = a + b \cdot x$. | Crecimiento anual sostenido de `Mapas / GeoVial` o más delegaciones. |
| **3. Medias Móviles** | **Estacionario** *(plano/estable, sin picos ni tendencia)* | Para alisar ruido aleatorio en serie estable a corto plazo (eligiendo $n$ con menor ECM). **Trampa:** *Estacionario ≠ Estacional*. | Volumen diario estable de trámites administrativos fuera de cierre. |

* **Bajada a TP2 DVP (`pp. 7–11`) y 3 Flancos Críticos:** TP2 define **3 UPN** (`Certificaciones de Obra`, `Mapas/Inventario Espacial`, `Ensayos de Laboratorio`), pero: **(1)** inventa 3 niveles (*Componente, Sistema, Negocio*) en vez de **0–5 de Molero** *(DVP AS-IS = N0–1 → TO-BE = N5)*; **(2)** en **Gráfico A** texto dice pico días *25–30* pero el gráfico cae tras el día 25 *(y Gráfico B dice 14:00 vs 13:00 en Explicación)*; **(3)** omite los **3 eslabones** y la **técnica cuantitativa** para cada UPN.

---

## 5. Batería *"¿Y si...?"* para el Oral

1. **¿Y si las 5 Delegaciones Zonales exigen contratar programadores propios y hacer sus apps locales?**  
   Eso sería ubicación **Delegada** (verdadero opuesto a Centralizada): rompería estándares de datos, crearía islas tecnológicas y multiplicaría costos. En DVP conviene mantener **Centralizada** la estrategia, BD, presupuesto y desarrollo *In-House*, y **Descentralizar** únicamente el soporte operativo local.
2. **¿Y si el `ERP Vial` se vuelve muy lento los días 25–30 al cerrar certificaciones en ECOM?**  
   Primero mido variables **externas** (T. respuesta = reacción + ejecución + retorno) e **internas** (CPU, fallos de página, *swapping*, *overhead*) con **Monitorización**. Luego aplico las **5 opciones de Puigjaner en orden** (*tuning* SO → optimizar SQL → políticas → equilibrar lotes nocturnos) antes de pedir más RAM/CPU al SLA de ECOM.
3. **¿Y si hay que dimensionar `GeoVial` antes de instalarlo en producción?**  
   Uso **Modelado** (Puigjaner: obligatorio cuando HW/SW no está instalado) con carga de nivel **Funcional** (independiente del fierro) y los **3 eslabones UPN** (`Mapas → Transacciones → CPU/RAM/GPU/Disco`) para proyectar **Nivel 5 de Molero**.
4. **¿Y si te piden elegir método para evaluar al equipo In-House de Desarrollo al primer año?**  
   Complemento Alles con **Chiavenato**: propongo **APO en 6 pasos** + **360°** (o **Investigación de campo** si hay fallas serias), evitando **Escalas gráficas** por su *efecto halo* (o neutralizándolo con **Elección forzada**), y cerrando obligatoriamente con la **Entrevista de devolución**.
5. **¿Y si en el proyecto `ERP + GeoVial` chocan ingenieros viales, contadores y programadores?**  
   Es un equipo de proyecto **«multicultural»** y efímero (Chiavenato): hay que acortar la etapa de **Tormenta**, evitar las **4 discrepancias de rol** (fijando expectativas claras y diseño situacional V-A-S-I-R) y pasar rápido a **Normatividad** con glosario común.
6. **¿Y si los `Ensayos de LabVial` pasan de tener un pico horario fijo a crecer linealmente 20% por año al abrir más obras?**  
   Cambia el patrón histórico de la UPN: para el patrón cíclico/horario o estacional de calendario se usa **Suavizado Exponencial**, pero frente a una **tendencia sostenida** de crecimiento anual corresponde cambiar a **Regresión Lineal** ($y = a + b \cdot x$).
