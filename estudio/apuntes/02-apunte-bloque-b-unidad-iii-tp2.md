# Apunte Explicativo — Bloque B: Unidad III (Subsistema de Aplicación) + TPI Parte 2 (Secciones 1 y 2)

> **Trazabilidad:** Basado estrictamente en `docs/specs/apuntes/SPEC.md`, `docs/03-mapa-tpi-teoria.md` (`TP2-01`..`TP2-05`, `Bloque D #3–#4`, `Bloque E`), `material/Unidad-III-Completa/{Unidad III - Temario, Unidad III - Subsistema de Aplicación, Unidad III - Cuestionario de Autoestudio - Resolución}.pdf` y `material/TPI-Parte-2-DVP/{Diccionario de Competencias, Nuevo Organigrama, Trabajo Práctico - Parte 2, Explicación - Trabajo Práctico - Parte 2}.pdf`.  
> **Autores oficiales permitidos (Unidad III):** **Chiavenato** (Subsistema de Aplicación de RRHH), **Robson** (Cap. 9 — Gerenciamiento de recursos de SI: modelo **RUO**), **Puigjaner** (Rendimiento, Prestaciones, Carga y 5 opciones de mejora) y **Molero** (Planificación de la Capacidad, 6 Niveles 0–5, UPN y 3 Técnicas cuantitativas de predicción).  
> **Marco adicional aplicado en TP2:** **Martha Alles** (`Diccionario de Competencias.pdf`, usado exclusivamente para competencias del `Director de TICs` en TP2 Punto 1.B; **aclarar siempre que Alles NO figura en la teoría oficial de Unidad III**, que sigue 100% a Chiavenato).

---

## Mapa de Lectura y Contexto de la DVP

En el **TP1** definimos el Plan de SI/TI de la DVP (`ERP Vial In-House`, `GeoVial`, `DVP-BI`). En el **TP2 (Secciones 1 y 2)** aparece la pregunta inevitable: **¿con qué estructura humana y con qué capacidad tecnológica vamos a operar y sostener esos sistemas?** El diagnóstico inicial mostraba un Dpto. de Informática de baja jerarquía (**Clase XVII**, con Desarrollo subordinado a Servidores) y una gestión reactiva de la infraestructura (**Nivel 0–1 de Molero**, apagando incendios cuando algo se cuelga).

Toda la Unidad III desarrolla el **Subsistema de Aplicación** en dos frentes espejados: **(1)** cómo estructurar el área de sistemas (**RUO de Robson**) y aplicar a las personas (**Chiavenato RRHH** + puente con **Martha Alles** de TP2); y **(2)** cómo medir, predecir y escalar la capacidad de hardware y software (**Puigjaner y Molero**).

---

## 1. El Subsistema de Aplicación: Puente Operativo, Espejo RRHH ↔ SI/TI y Ciclo con Provisión

* **¿Qué es?** Dentro de la Administración de Recursos (**Chiavenato** y cátedra, `Cuestionario U.III` P1.2, P1.9, P2.13), el **Subsistema de Aplicación** es el puente operativo ubicado entre la **Provisión** (reclutar/seleccionar personas o comprar/desarrollar HW y SW) y el **Mantenimiento** (retener, motivar o conservar en condiciones óptimas).
* **¿Por qué existe y para qué se usa?** Porque incorporar talento humano o comprar servidores en ECOM no sirve de nada si luego nadie define quién hace qué, bajo qué normas se opera ni cómo se mide si el desempeño real cumple lo prometido. Aplicación toma los recursos ya adquiridos y los pone a trabajar de forma organizada, regulada y evaluada.
* **¿Cómo funciona? (Paralelismo espejo y bidireccionalidad con Provisión):**
  Tanto en RRHH como en SI/TI el Subsistema de Aplicación cumple exactamente las mismas **3 funciones**, manteniendo además un **ciclo bidireccional continuo con Provisión**:

| Dimensión del Subsistema de Aplicación | Frente RRHH (Chiavenato) | Frente SI/TI (Robson + Puigjaner + Molero) |
|---|---|---|
| **1. Asignación y Estructuración** | Diseño, Descripción y Análisis de Cargos (DyAC) + **RUO** del área SI. | Configuración + Planificación de capacidad / SLA. |
| **2. Puesta en marcha y Normativa** | Socialización organizacional (inducción al cargo, cultura y reglas). | Explotación operativa + Marco normativo (Políticas → Guías). |
| **3. Medición y Control** | Evaluación del desempeño humano (+ entrevista de devolución). | Evaluación de rendimiento/prestaciones + ajuste (*tuning*). |
| **Ciclo ↔ Provisión** | *Provisión → Aplicación:* entrega personas seleccionadas. *Aplicación → Provisión:* DyAC fija los perfiles a buscar y Evaluación detecta faltantes o rotación. | *Provisión → Aplicación:* entrega HW/SW listo para configurar. *Aplicación → Provisión:* Evaluación + UPN detectan cuándo el *tuning* ya no alcanza y disparan nueva compra/desarrollo usando modelo de carga **funcional** para *benchmarking*. |

* **Cómo fundamenta la DVP:** Explica por qué TP2 une en un mismo documento la reorganización del área TIC, el perfil del Director y la capacidad de servidores en ECOM: sin **Aplicación** ordenada, la **Provisión** del ERP Vial se desperdiciaría.

---

## 2. Gerenciamiento de Recursos de SI/TI: Modelo RUO de Robson

### 2.1. ¿Qué es RUO, por qué existe y para qué se usa?
* **¿Qué es?** **RUO** es la sigla de **Rol, Ubicación y Organización del área de SI/TI**, desarrollada por **Robson (Cap. 9)** en `Unidad III` (pp. 40–60). Define cómo estructurar, distribuir la autoridad y agrupar los recursos humanos y organizativos dedicados a los sistemas de información.
* **¿Por qué existe y para qué se usa?** Porque cuando el Plan Estratégico de SI/TI (Unidad I) define qué sistemas necesita el negocio, el viejo departamento de sistemas suele quedar chico, desautorizado o mal organizado. Organizar el área busca lograr un **efecto sinérgico** (que el conjunto rinda más que la suma de sus partes), adecuándose a 4 condicionantes (objetivos/delegación de autoridad, actividades del área, distribución de recursos y red de comunicaciones) y resolviendo **6 elementos clave de diseño organizativo**: *Especialización del trabajo*, *Departamentalización*, *Cadena de mando*, *Tramo de control*, *Centralización/Descentralización* y *Formalización*.
* **Trampa clave de examen (`Cuestionario U.III` P1.10–P1.11):** **RUO refiere al ÁREA de sistemas y sus RR.HH. —es una decisión organizativa, NO tecnológica—.** No significa "dónde están las aplicaciones" ni "en qué datacenter están los servidores físicos".

### 2.2. R — Rol (¿Qué hará el área de SI/TI?)
* **¿Qué es y cómo funciona?** El **Rol** define la naturaleza de la relación entre el área de sistemas y el resto de la organización: si impone reglas como un taller cerrado o actúa como socio del negocio. Robson describe tres ejes para entender el Rol:
  1. **5 etapas evolutivas de relación con los usuarios:** *(1) Hacerles algo a ellos* (SI impone reglas, enfoque tradicional) → *(2) Hacer algo para ellos* (servicio a medida guiado por BD) → *(3) Hacer algo con ellos* (puentes y participación en proyectos) → *(4) Ayudarlos a que lo hagan por sí mismos* (centros de información / BI) → *(5) Mantener un depósito de información* (puente con datos internos y externos).
  2. **5 Modelos de estructura frente al negocio:**
     * **Modelo de Servicio:** el usuario pide y SI entrega por obligación de soporte.
     * **Modelo de Participación:** SI y usuarios diseñan soluciones codo a codo, pero manteniendo separación (SI sigue siendo área de soporte).
     * **Modelo de Vendedor:** SI comercializa y cobra sus servicios compitiendo con proveedores externos (ej. caso *Agunsa*).
     * **Modelo de Expansión:** SI custodia una arquitectura común y flexible (datos maestros, estándares, APIs) para que las áreas configuren sus soluciones.
     * **Modelo de Ventaja Estratégica:** unión total; SI y el negocio forman **un solo equipo** que cocrea productos y ventajas competitivas *(diferencia clave frente a Participación: en Participación sigue siendo soporte; aquí es socio estratégico integrado)*.
  3. **Los 3 roles lógicos diferenciados (actividades, no necesariamente 3 dptos.):** (a) **Provisión de Infraestructura** (operación diaria estable de redes, BD y servicios), (b) **Investigación y Desarrollo (I+D) a largo plazo** (separada de las urgencias cotidianas), y (c) **Facilitar la informática a nivel de usuario final** (función asesora/consultora para dar autonomía).

### 2.3. U — Ubicación (¿Dónde se gestionan y deciden los SI/TI?)
* **¿Qué es y cómo funciona?** La **Ubicación** define la perspectiva empresarial de dónde residen físicamente los recursos y, sobre todo, **dónde se toman las decisiones** (involucra **Localización**, **Control** y **Estructura**). Según Robson, las decisiones estratégicas (*manejo de fondos, objetivos, presupuestos, designación del gerente de SI, salarios*) tienden a **centralizarse**, mientras que las operativas y de *producción/desarrollo interno* pueden descentralizarse según el caso. Existen **3 esquemas de ubicación**:
  1. **Centralizada:** un único acceso y gerencia central retiene todas las decisiones. *Ventajas:* máximo control, seguridad, integridad de BD, estándares unificados, economías de escala y facilidad para contratar especialistas. *Desventajas:* lejanía del terreno diario, lentitud ante nichos, altos costos WAN y riesgo de incentivos perversos si hay cobro interno. *Ideal cuando:* la integración es vital, los recursos son costosos y el objetivo es la **eficiencia** (ej. contabilidad pública).
  2. **Descentralizada:** múltiples minidepartamentos locales que son **réplicas de la centralización**; delegan operación cotidiana pero **NO hay desarrollo autónomo** (ej. *Sysacad* en cada regional UTN replicando al Rectorado). Mejora cercanía, pero duplica costos y aísla técnicos.
  3. **Delegada:** **VERDADERO OPUESTO a la centralización** (`Cuestionario` P1.12). Dispersión geográfica y de *management* donde el usuario local decide sobre procesamiento y desarrollo (ej. expedientes propios). *Ventajas:* captura del dato en el lugar del evento, autonomía y velocidad (foco en **efectividad**). *Desventajas:* fragmentación de estándares/datos, "islas de tecnología", menor pericia técnica local y obligación de **automatizar al máximo seguridad y gestión de red** porque nadie local se hace cargo.

### 2.4. O — Organización (¿Cómo se disponen internamente los profesionales de SI?)
* **¿Qué es y cómo funciona?** Define la departamentalización, jerarquías y líneas de mando dentro del área de SI. Abarca **3 niveles gerenciales**: **(1) Administración de la Información** (*Estratégico / CIO*: alinea SI con negocio), **(2) Administración del Uso** (*Táctico / Subgerencias medias* de Desarrollo o Seguridad: qué sistemas se usan y políticas) y **(3) Administración de la Tecnología** (*Operativo / 1.ª línea / CTO* y jefes de BD/redes: qué versión instalar y cómo configurarla).
* **5 Enfoques estructurales (que pueden coexistir en una misma organización):**
  1. **Estructura Tradicional (Centro de Datos):** separa rígidamente Operación (turnos) y Desarrollo/Mantenimiento (analistas aparte de programadores). Genera burocracia, retrasos y sistemas *proscriptos* aislados del usuario.
  2. **Estructura de Bases de Datos:** separa los datos de las aplicaciones bajo un **DBA**, garantizando consistencia e integración común.
  3. **Grupos de Proyectos Funcionales (matricial):** agrupa analistas y programadores por área usuaria; logra sistemas relevantes, pero corre el riesgo de crear **«murallas chinas»** (silos que no comparten info) y cargas desparejas.
  4. **Centro de Información y Apoyo a Decisiones:** unidad asesora para computación de usuario final y BI.
  5. **Estructuras Externas:** hacia clientes internos mediante **Acuerdos de Nivel de Servicio (SLA)** o hacia afuera vía **outsourcing**.

### 2.5. Cómo Fundamenta y Corrige el TP2 de la DVP (`TP2` pp. 3–5)
* **Qué fundamenta:**
  * Elevar el viejo Dpto. de Informática (Clase XVII) a **Dirección de TICs (Clase XIX)** bajo el Administrador General consolida el nivel **CIO**, separa los **3 niveles gerenciales** y cubre los **3 roles lógicos**.
  * El organigrama **V3 (`TP2` p. 3)** crea **3 Departamentos (Clase XVIII) y 6 Divisiones** combinando **4 enfoques de Robson**: *(1) Dpto. Gestión de Datos y Analítica* (`Div. SIG y Datos Espaciales` + `Div. Inteligencia de Negocios` = enfoque **Bases de Datos + Centro de Información**); *(2) Dpto. Desarrollo de Soluciones* (`Div. Arquitectura y Prog.` + `Div. Análisis Funcional` = enfoque **Proyectos** con segregación Dev/QA); y *(3) Dpto. Operaciones y Servicios [Internos]* (`Div. Infraestructura y Ciberseg.` + `Div. Mesa de Ayuda y Soporte` = enfoque **Estructura Externa / SLA**).
  * El **Rol** evoluciona de *Servicio* (centro de reparaciones) a *Participación / Expansión* (arquitectura API/PostGIS) hacia *Ventaja Estratégica*. La **Ubicación** es **Centralizada** en decisiones estratégicas, presupuesto, estándares, BD y desarrollo *In-House* del `ERP Vial`, tercerizando solo la infraestructura física (IaaS) en **ECOM Chaco** bajo **SLA** (99,5% de 07–14h; escalabilidad <24h; RPO 12h; RTO 4h).
* **3 Flancos críticos a blindar en examen:**
  1. **INCOHERENCIA MÁXIMA — Doble organigrama V3 vs. V2 en TP2:** en `TP2` p. 3 figura la estructura **V3**, pero desde p. 5 hasta p. 35 (atribuciones del Director, controles de seguridad, **Comité de Crisis p. 30**) el documento arrastra nombres viejos de **V2** (`Sistemas y Desarrollo`, `Infraestructura y Telecomunicaciones`, `Soporte y Atención al Usuario`), **dejando afuera al área core `Gestión de Datos y Analítica`**. En oral reconocerlo sin negarlo: **la válida es V3 (`p. 3`)** porque refleja el foco en Datos/SIG/BI del TP1, y mapear al Comité de Crisis a los 3 Dptos. de V3 *(Datos/Analítica = dueño funcional de GeoVial/PostGIS; Desarrollo = ERP; Operaciones = ECOM/Ciberseguridad/Soporte)*. *(Detalle menor p. 3: jefes de División Clase XIV al mismo nivel que subordinados Clase XIV, y Chofer baja de Clase VIII a VII).*
  2. **Trampa RUO en `TP2` p. 4:** TP2 mezcla ubicación organizativa con alojamiento físico de servidores (*"Supercentros"*) y no nombra a Robson ni distingue *Descentralizada* vs. *Delegada*. En oral aclarar que RUO define dónde se **decide y gestiona el área SI**, no dónde está el rack de ECOM.
  3. **Error en cláusula de penalización SLA (`TP2` p. 5):** afirma *"si cae GeoVial impidiendo certificar obras"*, pero las certificaciones corren en el **ERP Vial** (y en p. 31 afirman que GeoVial no compromete plazos legales).
* **Para defender (*"¿Y si...?"*):** *¿Y si las 5 Delegaciones Zonales exigen contratar sus propios programadores y hacer apps locales?* Eso sería ubicación **Delegada** (verdadero opuesto a centralizada): fragmentaría las BD y dispararía costos por duplicación; en DVP debe mantenerse **Centralizada** la estrategia, el desarrollo, los estándares y la seguridad, descentralizando únicamente soporte operativo territorial.

---

## 3. Aplicación de RRHH: Chiavenato (Unidad III Oficial) + Puente con Martha Alles (TP2)

> ⚠️ **Alerta crítica de examen:** `TP2` (`pp. 5–7`) aplicó la metodología de **Martha Alles** (`Diccionario de Competencias.pdf`) **solo** para el cargo de `Director de TICs`, omitiendo a **Chiavenato** (que es la bibliografía oficial completa de Unidad III). Para defender bien TP2 hay que dominar los 6 bloques de **Chiavenato** y saber tender el puente con **Alles**.

### 3.1. Socialización Organizacional (Chiavenato)
* **¿Qué es, por qué y cómo funciona?** Es el proceso continuo de inculcar en los empleados las actitudes, normas, valores y patrones de conducta esperados por la organización, evitando una integración traumática y dando estabilidad. Tiene **3 momentos**: *Inicio* (ya en las entrevistas de selección), *Desarrollo* (inducción inicial intensiva de **1 a 5 días** + seguimiento de tutor) y *Finalización* (cuando el miembro acepta las normas y se siente a gusto). Enfrenta la tensión **Socialización** (la empresa adapta a la persona) vs. **Personalización** (la persona intenta adaptar la empresa a sus metas), resuelta mediante un **Plan de Carrera** formal. Se promueve con **5 métodos**: *(1) planeación del proceso selectivo, (2) contenido inicial retador de la tarea, (3) gerente como tutor, (4) grupos de trabajo («escuela informal») y (5) programa de integración*.
* **Brecha DVP:** TP2 no dice cómo integrar a los nuevos programadores o al Director de TICs. En defensa: aplicar un programa de integración de 1–5 días sobre la Ley 4.787 y normas del Fondo Vial, asignar al Administrador General como tutor del Director de TICs (y al Director como tutor de los jefes), y dar tareas iniciales retadoras con plan de carrera.

### 3.2. La Empresa como Sistema de Roles y las 4 Discrepancias (Chiavenato)
* **¿Qué es, por qué y cómo funciona?** Un **rol** es el conjunto de actividades y comportamientos subjetivos esperados de quien ocupa una posición. Como cada persona interactúa simultáneamente en varios grupos (subordinado, jefe, par), la organización es un **«sistema de roles superpuestos»**. En la comunicación entre lo que el jefe pide y lo que se evalúa pueden ocurrir **4 discrepancias**:
  1. **Discrepancia de la expectativa:** diferencia entre lo que el jefe espera/explica (*expectativa del rol*) y lo que el subordinado interpreta (*rol percibido*).
  2. **Discrepancia con el rol:** diferencia entre lo que el empleado entendió (*rol percibido*) y lo que logra hacer en la práctica (*comportamiento del rol*, por falta de capacitación o problemas personales).
  3. **Retroalimentación de la discrepancia:** diferencia entre lo que el empleado realmente hizo (*comportamiento del rol*) y lo que el jefe alcanza a ver/evaluar (*comportamiento controlado*).
  4. **Discrepancia en el desempeño:** brecha final entre el *comportamiento controlado* y la *expectativa original*.
* **Bajada DVP:** Si el Administrador General espera que el `Director de TICs` negocie prioridades de obra con los directores (estratega) pero este entiende que debe programar todo el día, hay **discrepancia de la expectativa** (agravada si las atribuciones de p. 5 citan al organigrama V2 en vez de V3).

### 3.3. Cargo, Diseño de Cargos y Modelo Situacional (Chiavenato)
* **¿Qué es y cómo funciona?** Conviene distinguir: *Tarea* (actividad simple rutinaria), *Atribución* (actividad diferenciada con decisión), *Función* (conjunto reiterado de tareas/atribuciones), *Cargo* (conjunto de funciones con posición en el organigrama + rol) y *Puesto* (instancia u ocupante de un cargo). **Diseñar un cargo** fija **4 condiciones**: *(1) contenido (qué hace), (2) métodos/procesos (cómo), (3) responsabilidad (a quién reporta) y (4) autoridad (a quién supervisa)*.
* **3 Modelos de diseño de cargos:**
  1. **Clásico / Tradicional:** tareas simples, rígidas y repetitivas (*hombre económico*); generó rotación, ausentismo y apatía.
  2. **Humanista (Relaciones Humanas):** conserva la tarea rígida pero suma grupos y participación (*hombre social*).
  3. **Situacional / Contingencial (el vigente):** integra **estructura, tarea y persona** asumiendo autodirección y autocontrol. Para motivar exige generar **3 estados psicológicos** (*trabajo significativo, responsabilidad por resultados, conocimiento de resultados*) mediante **5 dimensiones esenciales (V-A-S-I-R)**: **Variedad** de habilidades, **Autonomía**, **Significado** de la tarea, **Identidad** con la obra completa y **Retroalimentación**. Se evoluciona mediante **enriquecimiento horizontal** (más tareas del mismo nivel) o **enriquecimiento vertical** (más planeación y control; riesgo: resistencia/ansiedad si se impone mal).
* **Bajada DVP:** El `Director de TICs`, los 3 Jefes de Dpto. y los desarrolladores del `ERP Vial` deben diseñarse bajo el **Modelo Situacional (V-A-S-I-R)**, dándoles autonomía técnica e identidad con productos reales (módulos de Certificaciones o GeoVial), jamás bajo diseño rígido clásico.

### 3.4. Descripción y Análisis de Cargos — DyAC (Chiavenato)
* **¿Qué es y cómo funciona?** La **Descripción** aborda los **aspectos intrínsecos** del cargo (*qué hace, cuándo, cómo y por qué*); el **Análisis** aborda los **aspectos extrínsecos** (qué exige al ocupante) en **4 áreas y 16 factores de especificación**: *(1) Requisitos intelectuales (5)*: instrucción básica, experiencia básica, adaptabilidad, iniciativa, aptitudes; *(2) Requisitos físicos (4)*: esfuerzo físico, capacidad visual, destreza, constitución; *(3) Responsabilidades implícitas (5)*: supervisión, material/equipos, dinero/títulos/documentos, contactos, información confidencial; *(4) Condiciones de trabajo (2)*: ambiente y riesgos. Es **responsabilidad de línea** (los jefes dan los datos) y **función de staff** (RRHH/analista recolecta).
* **4 Métodos de recolección:** *Observación directa* (ideal para cargos simples y repetitivos, nunca para directivos), *Cuestionario* (económico, amplio, pero superficial), *Entrevista directa* (mayor calidad y flexibilidad; requiere preparación) y *Métodos mixtos* (combinan dos, ej. cuestionario + entrevista).
* **3 Etapas del análisis:** *(1) Planeación* (elegir cargos, organigrama, cronograma, métodos y seleccionar factores por **Criterio de Universalidad [presentes en ≥75% de los cargos]** y **Criterio de Discriminación [varían entre cargos]**, dimensionarlos y graduarlos), *(2) Preparación* (entrenar analistas y formularios) y *(3) Ejecución* (recolectar, redactar borrador, ratificar con supervisor y aprobar).
* **Bajada DVP (qué faltó en TP2):** TP2 no incluyó las 4 áreas extrínsecas de Chiavenato (clave en DVP: *responsabilidad por información confidencial* del Fondo Vial y datos de licitaciones) ni especificó método de recolección. En examen: para el `Director de TICs` usar **Entrevista directa o Método Mixto** (cuestionario + entrevista con Administrador General); para `Técnicos de Soporte` en delegaciones, **Observación directa + Entrevista**.

### 3.5. Equipos Formales y de Proyecto (Chiavenato)
* **¿Qué es y cómo funciona?** A diferencia de un *grupo de trabajo* (responsabilidad individual y líder único), un **equipo efectivo** es un grupo formal pequeño con habilidades complementarias, propósito común, responsabilidad individual y mutua, liderazgo compartido y **sinergia positiva**. Atraviesa **5 etapas**: *(1) Formación → (2) Tormenta (conflictos; el líder debe acortarla rápido) → (3) Normatividad → (4) Desempeño → (5) Disolución* (propia de **equipos de proyecto**, que son creados a partir de la tarea, subordinados al objetivo, efímeros y **«multiculturales»** porque mezclan jergas y profesiones distintas). Requiere **8 características** (*objetivos claros, habilidades técnicas/interpersonales, confianza mutua, unidad de compromiso, buena comunicación, negociación, liderazgo apropiado y apoyo interno/externo*).
* **Bajada DVP:** El equipo que implementa `ERP Vial + GeoVial` (ingenieros viales, contadores, legales, analistas y programadores) es exactamente un **equipo de proyecto «multicultural»**. El Director de TICs debe acortar su etapa de *Tormenta* fijando objetivos claros y glosario común desde el inicio.

### 3.6. Evaluación del Desempeño Humano (Chiavenato)
* **¿Qué es y cómo funciona?** Apreciación sistemática del comportamiento de rol en el cargo y del potencial de desarrollo (sirve para detectar problemas de supervisión, capacitación, promociones e integrar las prácticas de ARH). Depende del esfuerzo individual, capacidades y percepción del rol. Es **responsabilidad de línea y función de staff**, pudiendo ejecutarse mediante **7 responsables**: *Gerente*, *Autoevaluación*, *Empleado + Gerente (**APO actual en 6 pasos**: objetivos por consenso → compromiso → negociación de recursos → desempeño → medición → retroalimentación)*, *Equipo*, *RRHH*, *Comité* o ***Evaluación 360°***.
* **6 Métodos tradicionales:** *(1) Escalas gráficas* (simple pero sufre **efecto halo**/subjetividad), *(2) Elección forzada* (bloques de frases; neutraliza subjetividad pero es difícil de armar), *(3) Investigación de campo* (gerente + especialista staff; el más completo pero costoso/lento), *(4) Incidentes críticos* (solo extremos muy buenos o malos), *(5) Comparación por pares* y *(6) Frases descriptivas*. Todo proceso **cierra obligatoriamente con la Entrevista de Evaluación** para dar devolución y acordar mejoras.
* **Brecha crítica DVP:** TP2 solo evalúa *brechas de selección* vía entrevista BEI para el Director, pero **no define ningún sistema periódico de evaluación de desempeño**. En oral proponer **APO + 360°** (o *Investigación de campo* si hay problemas profundos), evitando el *efecto halo* de escalas gráficas y cerrando con entrevista de devolución.

### 3.7. Puente Crítico: Martha Alles (`TP2` pp. 5–7) vs. Chiavenato
* **Qué es el marco de Martha Alles (`Diccionario de Competencias.pdf`):** Modelo estratégico orientado al futuro (**10–20 años**) centrado en **competencias conductuales** (*características de personalidad devenidas en comportamientos que generan desempeño exitoso*, distintas de conocimientos técnicos o certificaciones OIT). Clasifica competencias en **3 niveles** (*cardinales*, *específicas gerenciales*, *específicas por área*), las gradúa de **A a D** (**donde D = nivel mínimo requerido, NO ausencia**), las operacionaliza con la **Trilogía** (diccionarios de *competencias*, *comportamientos* y *preguntas*) sobre **3 pilares** (*selección, desempeño, desarrollo*) y exige compromiso del número 1.
* **Qué hizo TP2 y cómo defenderlo:** TP2 aplicó Alles **únicamente** al `Director de TICs` (9 competencias en grados A y B; *alerta menor:* `Liderazgo Ejecutivo` era grado B en `Nuevo Organigrama` y sube a A en `TP2` p. 6), usando entrevista **BEI** (eventos conductuales) y **codesarrollo** para cerrar brechas. En el examen hay que reconocer que Alles no reemplaza a Chiavenato: **lo complementa en competencias conductuales** mientras **Chiavenato** aporta diseño situacional (V-A-S-I-R), requisitos extrínsecos de DyAC, socialización, equipos y evaluación periódica (APO/360°) para toda la Dirección de TICs.

---

## 4. Aplicación de HW y SW: Puigjaner, Molero y Marco Normativo

### 4.1. Rendimiento vs. Prestaciones, Variables, Sistemas y Técnicas (Puigjaner)
* **¿Qué es?** Es la ingeniería de evaluación del proceso de aplicación de HW y SW (**Puigjaner**, en `Unidad III` pp. 62–73). Parte de una distinción fundamental:
  * **Rendimiento (visión interna):** eficacia y eficiencia con que el software aprovecha los recursos internos de hardware (CPU, memoria, disco) bajo una carga dada.
  * **Prestaciones (visión externa):** resultados operativos y calidad de servicio observable por el usuario final (cumplimiento de **SLA**).
* **¿Por qué existe y para qué se usa?** Para comprobar si se cumplen los SLA, detectar cuellos de botella y predecir comportamiento ante cargas futuras en **5 momentos**: diseñar HW, diseñar SW/arquitectura, seleccionar/configurar sistema, planificar capacidad y sintonizar (*tuning*) un sistema existente.
* **¿Cómo funciona? (Variables, 3 Sistemas y 3 Técnicas):**
  * **3 Variables Externas (percibidas por usuario):** *Productividad (Throughput)*, *Capacidad* (máximo trabajo útil/tiempo) y *Tiempo de respuesta*.
  * **7 Variables Internas (requieren monitor):** *Factor de utilización*, *Solapamiento* de componentes, *Overhead* (tiempo gastado en tareas propias del SO), *Factor de carga de multiprogramación*, *Factor de ganancia de multiprogramación*, *Frecuencia de fallo de página* y *Frecuencia de swapping*.
  * **5 Variables de Comportamiento:** *Fiabilidad, Disponibilidad, Seguridad, Performabilidad y Mantenibilidad*.
  * **Índices en 3 tipos de sistemas:** *Batch* (*Turnaround time* + productividad); *Transaccional* (**Tiempo de respuesta = Tiempo de reacción + Tiempo de ejecución + Tiempo de retorno** + productividad); *Interactivo o por demanda* (suma el **Tiempo de reflexión / Think time $Z$** del usuario).
  * **3 Técnicas de evaluación:** **Monitorización** (mide un sistema real existente), **Modelado** (indispensable cuando el HW o SW **aún no está instalado**, ej. proyectar `ERP Vial` o `GeoVial` antes de desplegar) y **Benchmarking** (prueba un prototipo frente a carga representativa para comparar/seleccionar).

### 4.2. Caracterización de la Carga y 5 Opciones de Mejora (Puigjaner)
* **¿Qué es la carga y cuál es su problema?** La carga son todas las demandas de los usuarios en un intervalo. La carga real fluctúa, depende del entorno y **no es reproducible**. Por eso se caracteriza para construir un **modelo de carga (carga de prueba o test)** en **3 magnitudes** (por componente, conjunto de carga, cargas interactivas), eligiendo entre **4 niveles de representatividad**: **Físico** (para *tuning* o capacidad residual), **Virtual** (para ampliación), **Funcional** (**independiente del sistema** → ideal para **selección y planificación de capacidad**) y **Comportamiento**; e implementándola mediante cargas **Reales**, **Sintéticas** (*naturales* o *híbridas*) o **Artificiales** (*ejecutables* o *no ejecutables*) en 3 fases (*Formulación, Construcción, Validación*).
* **Las 5 opciones de mejora en orden racional (antes de gastar en más hardware):**
  1. **Ajuste de parámetros del SO (*Tuning*):** calibrar los **8 parámetros** (*quantum, prioridad inicial, factor multiprogramación, tamaño partición memoria, ventana de memoria virtual, máx. fallos de página, índice supervivencia, máx. usuarios*).
  2. **Modificación de programas:** recodificar rutinas críticas o mejorar localidad de referencias (modifica la carga).
  3. **Modificación de políticas del SO:** cambiar algoritmos de planificación de CPU o gestión de memoria.
  4. **Equilibrado de carga:** redistribuir procesos pesados a horarios valle o entre servidores.
  5. **Sustitución o ampliación de HW:** recién al final, ampliar RAM/CPU/discos (en DVP, escalar VMs en ECOM).

### 4.3. Planificación de la Capacidad, 6 Niveles, UPN y 3 Técnicas de Predicción (Molero)
* **¿Qué es y cómo funciona?** La **Planificación de Capacidad** (**Molero**, `Unidad III` pp. 74–82) dimensiona los recursos futuros (CPU, RAM, disco, red) para sostener los SLA sin saturaciones de emergencia, buscando la **Capacidad Adecuada**: equilibrio entre **(1) SLA / QoS** ($\text{Desviación QoS} = \frac{\text{QoS conseguida} - \text{QoS deseada}}{\text{QoS deseada}}$), **(2) Arquitectura** y **(3) Presupuesto / TCO**. Sigue **5 pasos**: instrumentar → monitorizar → caracterizar carga → predecir rendimiento → seleccionar alternativa.
* **Los 6 Niveles de madurez (Nivel 0 al 5):**
  * **N0:** Reactivo, sin programa (apagar incendios).
  * **N1:** Medidas de tendencia y predicción solo en períodos pico.
  * **N2:** Se conoce con precisión el consumo de cada recurso por carga significativa.
  * **N3:** Sistema automático de análisis y predicción de carga.
  * **N4:** Predicción automática de SLA desde predicciones de capacidad técnica.
  * **N5:** Predicción directa de SLA desde **variables de negocio (UPN)** mediante un modelo.
* **UPN (Unidades de Predicción Natural / NFU) en 3 eslabones:** variables del negocio (obras, mapas, ensayos) que la gerencia sí sabe proyectar y que se traducen mediante **3 eslabones obligatorios**: `(1) UPN de negocio → (2) Cantidad de Transacciones por UPN → (3) Recursos físicos consumidos (CPU, RAM, E/S disco)`.
* **Las 3 Técnicas Cuantitativas de Predicción de Molero (elegidas según patrón histórico):**

| Técnica cuantitativa y fórmula | Patrón histórico (Criterio de Cátedra) | Para qué sirve y regla clave |
|---|---|---|
| **Regresión Lineal** $y = a + b \cdot x$ *(mínimos cuadrados)* | **Tendencia** *(crecimiento o caída lineal sostenida, sin estacionalidad)* | Proyectar a mediano/largo plazo cómo crece CPU/disco al crecer una variable $x$ (tiempo o UPN). |
| **Medias Móviles** $f_{t+1} = \frac{y_t + \dots + y_{t-n+1}}{n}$ *(elige $n$ que minimiza ECM)* | **Estacionario** *(estable alrededor de un promedio constante, sin picos ni tendencia)* | Alisar ruido y predecir corto plazo. *(Trampa: **Estacionario** = plano/estable ≠ Estacional).* |
| **Suavizado Exponencial** $f_{t+1} = (1-\alpha)f_t + \alpha y_{t+1} = f_t + \alpha(y_{t+1}-f_t)$ *(con $0<\alpha<1$)* | **Cíclico o Estacional** *(picos/caídas repetidos por calendario según criterio de cátedra; nota: p. 78 técnica dice "no estacional", pero pp. 76/80 y Cuestionario asignan cíclicos/estacionales aquí)* | Media ponderada que da más peso a lo reciente (si $\alpha \to 1$ reacciona más rápido). |

### 4.4. Gestión Operativa y Marco Normativo
La explotación operativa diaria se regula mediante una escala normativa jerárquica (`Cuestionario` P2.1): **Políticas** (intenciones directivas) → **Normas / Estándares** → **Mejores Prácticas** → **Procedimientos** → **Guías**. *(Se profundiza en Unidad VI / Bloque C).*

### 4.5. Cómo Fundamenta y Corrige el TP2 de la DVP (`TP2` pp. 7–11)
* **Qué fundamenta:** TP2 identifica **3 UPN reales de la DVP**: **(1) `Certificaciones de Obra`** (`ERP Vial`, carga cíclica mensual que estresa CPU/RAM al cierre e histórico en Disco), **(2) `Mapas / Inventario Espacial`** (`GeoVial`, renderizado en RAM/GPU/CPU y capas en Disco) y **(3) `Ensayos de Laboratorio`** (`LabVial`, carga diaria con pico 10:30–12:30 y caída a 0% a las 14:00). Con ellas justifica pasar a un esquema predictivo conectado al SLA elástico de ECOM.
* **3 Flancos críticos a blindar en examen:**
  1. **Contradicción de niveles de Molero (`TP2` pp. 7–8):** TP2 inventa 3 niveles sin número (*Componente, Sistema, Negocio*). En oral usar siempre la escala oficial **0 a 5**: DVP AS-IS = **Nivel 0–1** (reactivo/picos) → TO-BE con UPN = **Nivel 5**.
  2. **Contradicción visual vs. texto en Gráfico A (`TP2` pp. 9–10):** el texto dice que el pico extremo ocurre los *días 25 al 30*, pero el gráfico dibujado hace pico (~98%) el **día 25** y cae hasta ~6% el día 30 (además su eje Y dice `% Volumen de UPN` en lugar de cantidad). *(Y en Gráfico B, TP2 p. 11 cae a 0% a las 14:00 mientras `Explicación TP2` dice 13:00).*
  3. **Omisiones completadas por la teoría:** TP2 no completa los **3 eslabones** (`UPN → Transacciones → CPU/RAM/Disco`) ni elige técnica de Molero. En defensa asignar: `Certificaciones de Obra` (cíclico mensual) → **Suavizado Exponencial**; crecimiento sostenido anual de `Mapas`/delegaciones → **Regresión Lineal**; volumen administrativo estable sin picos → **Medias Móviles**.
* **Para defender (*"¿Y si...?"*):**
  * *¿Y si el `ERP Vial` se vuelve lento los días 25–30 en ECOM?* Primero mido variables **externas** (tiempo de respuesta = reacción + ejecución + retorno) e **internas** (CPU, fallos de página, *swapping*, *overhead*) y aplico las **5 opciones de Puigjaner en orden** (*tuning* SO → optimizar consultas → políticas → equilibrar carga) **antes** de pedir ampliación de RAM/CPU al SLA de ECOM.
  * *¿Y si hay que dimensionar `GeoVial` antes de instalarlo?* Uso **Modelado** (Puigjaner) con carga a nivel **Funcional** (independiente del hardware) y los **3 eslabones UPN** para proyectar Nivel 5 de Molero.
