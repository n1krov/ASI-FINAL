# Diagramas Visuales — Bloque A: Unidad I (Planificación Estratégica de SI/TI) + TP1 (DVP Chaco)

> **Trazabilidad:** Basado estrictamente en `docs/specs/diagramas/SPEC.md`, `docs/03-mapa-tpi-teoria.md` (`TP1-01`..`TP1-10`, `Bloque D #5`, `Bloque E`), `material/Unidad-I-Completa/*` y `material/TPI-Parte-1-Alineamiento/*`.  
> **Autores oficiales:** **Chiavenato**, **Andreu, Ricart y Valor**, **Edwards, Ward y Bytheway** (**McFarlan**, **Parsons**, **Parker**), **Robson** (**Parker & Benson**, **Keen**, **Hochstrasser & Griffiths**, **Clarke McKee**, **Silk**, **Tapscott & Caston**, **Remenyi**), **Palom Izquierdo** y **Kendall & Kendall**.

---

## 1. Mapa Conceptual Integrador de la Unidad I

*Cómo leerlo:* Recorre de arriba hacia abajo toda la lógica causal de la Unidad I: desde cómo funciona la organización (Chiavenato) y qué lugar ocupa el SI en la Cadena de Valor (Andreu), hasta cómo se formula el Plan (Edwards/Andreu), se evalúa económicamente (Robson) y se implanta (Kendall & Kendall).

```mermaid
flowchart TD
    ORG["Organización Sociotécnica · Chiavenato"] --> TAV["Tavistock · 3 Subsistemas: Técnico (Ef. Potencial) + Social (Ef. Real) + Gerencial"]
    ORG --> REC["5 Recursos · Físicos · Financieros · Humanos (transversal) · Mercadológicos · Administrativos"]
    ORG --> RAC["5 Racionalidades en tensión · Económica · Legal · Social · Política · Técnica"]
    ORG --> NIV["3 Niveles · Institucional (Eficacia/Abierto) · Intermedio · Operacional (Eficiencia/Cerrado)"]

    TAV --> SI["SI y Cadena de Valor · Andreu / Porter / Hax y Majluf"]
    RAC --> SI
    SI --> BAS["SI Básico (transversal: ERP Vial, DVP-BI, Ordenes, RRHH) vs. Circunscriptos (LabVial, SiCC, LexDoctor)"]
    SI --> TI["TI NO es neutral · 4 aportes: BD, DSS, Aprendizaje, Reingeniería"]

    BAS --> ALIN["Planificación Estratégica · Palom Izquierdo (4 etapas) + Edwards (SI QUÉ vs. TI CÓMO)"]
    TI --> ALIN
    ALIN --> GN["Gibson & Nolan · DVP en Fase II (11 silos) hacia Fase III (Derribar el muro)"]
    GN --> AND["Procedimiento Andreu · 3 Grupos × 4 Fases + 5 Reglas de Oro"]

    AND --> EVAL["Evaluación Económica · Robson (Umbral/Infraestr. + Operac./Estrat.)"]
    EVAL --> KEEN["Costos Ocultos · Regla de Keen ($1M → $4M en 5 años) + 10 rubros Hochstrasser"]
    EVAL --> EINFO["Economía de la Info · Parker & Benson (Dom. Empresarial + Dom. Tecnológico)"]
    EVAL --> BEN["Beneficios · Silk 3 Eras (E1/E2/E3) + Clarke McKee (≥30% intangibles) + Parker"]

    AND --> CART["Cartera McFarlan (BCG) + 6 Estrategias Parsons + Priorización 3 Etapas (Edwards)"]
    CART --> CONV["Conversión Técnica · Kendall & Kendall (Enfoque de contingencia) + IA en Alto Potencial"]
```

---

## 2. Procedimiento de Alineamiento de Andreu (3 Grupos × 4 Fases + 5 Reglas en DVP)

*Cómo leerlo:* Muestra quién trabaja, qué entra, qué se hace y qué sale en cada fase de Andreu sobre la DVP, marcando en cajas aparte las **5 Reglas de Oro** y los flancos críticos detectados en TP1.

```mermaid
flowchart LR
    subgraph G["3 Grupos de Trabajo (TP1 p. 7)"]
        COM["Comité TI/SI · Adm. Gral. + Directores + Dir. SI · Aprueba"]
        GB["Grupo Base · Subdir. + Dir. SI + DOP + ECOM (solo metodológico)"]
        EQ["Equipo Trabajo · Dir. SI (formal) + DOP (diario) + Usuarios + TI"]
    end

    subgraph F1["Fase I · Compromiso"]
        F1A["Entradas: Estrategia DVP + Decisión Alta Dir."] --> F1B["Puntos: Formar 3 Grupos + Áreas + Anuncio"]
        F1B --> F1C["Salida: Marco y respaldo institucional"]
    end

    subgraph F2["Fase II · Situación Actual"]
        F2A["Entradas: Equipos Fase I + 11 Sistemas DVP"] --> F2B["Puntos: Procesos 2 niveles + Datos + Doble Crítica + Cartera Actual"]
        F2B --> F2C["Salida: Informe validado por Directores"]
    end

    subgraph F3["Fase III · Plan TI/SI (3-5 años)"]
        F3A["Entradas: Informe Fase II + Directrices y FCE"] --> F3B["Puntos: FCE Rockart + Atomizar + Matriz Necesidades + Refinamiento"]
        F3B --> F3C["Validar + 3-4 Escenarios + Filtro al Final + Cartera Futura"]
        F3C --> F3D["Salida: Plan SI/TI aprobado"]
    end

    subgraph F4["Fase IV · Programación Año 1"]
        F4A["Entradas: Plan Fase III + Presupuesto"] --> F4B["Puntos: DOP arma lista proyectos + Calendario 12-18m + Hitos"]
        F4B --> F4C["Salida: Presupuesto + Plan Evaluación"]
    end

    G --> F1
    F1C --> F2A
    F2C --> F3A
    F3D --> F4A

    REGLAS["5 Reglas de Oro (Andreu 5.5) · 1. Propiedad interna · 2. Compromiso activo · 3. Filtro estratégico AL FINAL · 4. Costo-Beneficio DIVORCIADO · 5. Aprendizaje organizativo"]
    ALERTA["Alertas TP1 a defender · Faltan Jurídicos y Vialidad Urbana en p. 7 · DOP cambia p. 7 vs p. 25 · FODA impuro pp. 8-9 · Sin 3-4 escenarios en III.7 · Balanza e IA omitidos"]
    F3 -.-> REGLAS
    F2 -.-> ALERTA
```

---

## 3. Árbol de Decisión de Beneficios (Silk / Regla 1 a 1) y Costos (Keen / Parker & Benson)

*Cómo leerlo:* Usalo cuando te den un caso práctico o un cambio de escenario en la DVP y debas clasificar en segundos si es **E1 (Eficiencia)**, **E2 (Efectividad)** o **E3 (Avance Estratégico)** sin caer en la trampa de *"todo ahorro de tiempo es eficiencia"*.

```mermaid
flowchart TD
    Q1{"¿El beneficio mira HACIA AFUERA (entorno, ciudadanía, contratistas, nuevo servicio público)?"}
    Q1 -- "Sí" --> E3["Era E3: Transformar · Nivel Estratégico · Competitividad / Avance Estratégico · Acto de fe (B3 = B1 × 100) · Ej. DVP: GeoVial hacia territorio + ERP módulo contratistas"]
    Q1 -- "No (mira hacia adentro)" --> Q2{"¿Integra/coordina áreas distintas (Vinculación/Aceleración Parker) o mejora decisiones tácticas (DSS / RoA)?"}

    Q2 -- "Sí" --> E2["Era E2: Informar · Nivel Táctico · Efectividad · Justificación Blanda / Encuestas (B2 = B1 × 10) · Ej. DVP: DVP-BI + Certificaciones 45→12 días (Construcciones + Adm.)"]
    Q2 -- "No (misma tarea operativa aislada)" --> E1["Era E1: Automatizar · Nivel Operacional · Eficiencia · Ahorro tangible / Justificación Dura (B1) · Ej. DVP: SiCC Móvil (-$18k papel), LabVial (-8% bacheo), evitar mora -$35k"]

    COSTO["Control de Costos y Valor · Regla de Keen ($1M inicial → $4M en 5 años: $0,20 op + $0,40 mant/año) · 10 rubros Hochstrasser (Capacitación = más subestimado) · Clarke McKee (≥30% intangibles)"]
    EINFO["Economía de la Info (Parker & Benson) · + Dom. Empresarial (Adec. Estratégica, Ventaja, Mgmt, Reacción) - Riesgo Org. · + Dom. Tecnológico (Arq. Estratégica) - Incertid. Decisión/Técnica/Infra"]
    VE["Valor Esperado = Ganancia CON la info - Ganancia SIN la info (no asumir empresa estática sin sistema)"]

    E3 -.-> EINFO
    E2 -.-> COSTO
    E1 -.-> COSTO
    EINFO -.-> VE
```

---

## 4. Cartera de Aplicaciones (McFarlan), Estrategias de Parsons (DVP) y Migraciones

*Cómo leerlo:* El primer diagrama ubica cada sistema de la DVP en su cuadrante y estrategia genérica correcta (**corrigiendo la autoría de TP1**: McFarlan y Parsons en Edwards Cap. 6, NO Andreu). El segundo diagrama (`stateDiagram-v2`) muestra las migraciones válidas en el tiempo.

```mermaid
flowchart TD
    AUTH["CORRECCIÓN CLAVE DE AUTORÍA · Cartera: McFarlan (1984) · 6 Estrategias: Parsons (1983) en Edwards, Ward y Bytheway Cap. 6 (TP1 pp. 21-23 las atribuye erróneamente a Andreu)"]

    subgraph C1["Alto Potencial (Niño Problema) · Hilo Conductor (I+D / TI impulsa)"]
        AP["GeoVial (GIS DVP) · Prototipo Hito 1 (Mes 1-4) · Tensión TP1: figura en E3 y Valor Estratégico · Futuro: Asistentes IA"]
    end

    subgraph C2["Estratégico (Estrella) · Planificación Centralizada (Negocio impulsa)"]
        ES["ERP Vial In-House (Hitos 2 y 4) · DVP-BI (Tensión TP1: beneficio E2 Táctico / DSS por matriz 3×3 Robson)"]
    end

    subgraph C3["Clave para Operaciones (Vaca) · Monopolio (Proveedor único + Capacidad ociosa)"]
        CL["SiCC Móvil · APIs Logísticas (Stock+Taller+Ordenes) · LabVial · GesTaller (bajó sin explicar desde Estratégico p. 14)"]
    end

    subgraph C4["De Apoyo (Perro) · Recurso Escaso (Presupuesto rígido / ROI / Paquetes)"]
        AY["Legajo Digital Único (Tensión: beneficio E2) · LexDoctor (Umbral / renovación licencia)"]
    end

    CRIT["Cartera Actual p. 14 contaminada · En Fase II Estratégicas y Alto Potencial debían estar VACÍOS · Fórmula Prioridades Edwards: (Beneficios ajustados por riesgo) / (Consumo recursos limitados)"]
    AUTH --> C1
    AUTH --> C2
    AUTH --> C3
    AUTH --> C4
    C1 -.-> CRIT
```

```mermaid
stateDiagram-v2
    [*] --> AltoPotencial: Idea I+D o nueva tecnología (Hilo Conductor / Mercado Libre)
    AltoPotencial --> Estrategica: Valida valor en prototipo (ej. GeoVial tras Hito 1) -> Planificación Centralizada
    AltoPotencial --> Apoyo: No logra impacto estratégico, solo mejora local -> Recurso Escaso
    Estrategica --> ClaveOperaciones: Competidores imitan o pasa a estándar diario -> Monopolio (exige estabilidad)
    ClaveOperaciones --> Apoyo: Pierde criticidad por evolución del negocio -> Recurso Escaso
    Apoyo --> Eliminacion: Obsolescencia técnica o funcional
    Eliminacion --> [*]
```

---

## 5. Árbol de Decisión de Conversión Técnica (Kendall & Kendall) e IA en el Plan

*Cómo leerlo:* Permite elegir al instante la estrategia de transición física del sistema viejo (`Consorcio` / papel) al `ERP Vial` bajo el **enfoque de contingencia**, distinguir **Gradual vs. Prototipo Modular** y encuadrar propuestas de **IA**.

```mermaid
flowchart TD
    START(["Elegir Conversión Técnica · Enfoque de Contingencia (Kendall & Kendall)"]) --> Q1{"¿Mandato legal urgente, sistema simple y pruebas exhaustivas previas?"}
    Q1 -- "Sí" --> DIR["Directa · Apaga viejo y prende nuevo · Rápida pero riesgo máximo"]
    Q1 -- "No" --> Q2{"¿Reemplaza papel o un error tiene alto riesgo legal/financiero (ej. cierre Certificaciones Ley 4.787)?"}

    Q2 -- "Sí" --> PAR["Paralela · Corren ambos a la vez · Máxima seguridad, doble costo y carga"]
    Q2 -- "No / Parcial" --> Q3{"¿Hay múltiples sedes/delegaciones físicas (5 Delegaciones Zonales DVP)?"}

    Q3 -- "Sí (piloto por sede)" --> DIST["Distribuida · Piloto completo en Resistencia y réplica secuencial · Ojo con particularidades locales"]
    Q3 -- "No / Combinada" --> Q4{"¿Qué introducís poco a poco?"}

    Q4 -- "Volumen de transacciones" --> GRAD["Gradual (por fases) · SW completo pero sube % de operaciones (ej. 10% → 50% → 100%)"]
    Q4 -- "Partes funcionales del SW" --> MOD["Prototipo Modular · Módulo por módulo (ej. Construcciones Hito 2 → Consorcios Hito 4) · Cuidar interfaces"]

    DVP_CONV["Recomendación DVP para ERP Vial · Prototipo Modular + Paralela acotada al primer cierre legal + Distribuida por delegaciones"]
    PAR --> DVP_CONV
    MOD --> DVP_CONV
    DIST --> DVP_CONV

    IA["Encuadre Oficial de IA (Aclaraciones U.I) · 1. Era E3 (Transformar) · 2. Entra en Alto Potencial (I+D) · 3. Dispara Incertidumbre Técnica (Parker & Benson) · 4. Nunca por moda tecnológica (Andreu)"]
```
