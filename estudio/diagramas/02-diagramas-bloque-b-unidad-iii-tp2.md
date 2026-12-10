# Diagramas Visuales — Bloque B: Unidad III (Subsistema de Aplicación) + TP2 Sec. 1–2 (DVP Chaco)

> **Trazabilidad:** Basado estrictamente en `docs/specs/diagramas/SPEC.md`, `docs/03-mapa-tpi-teoria.md` (`TP2-01`..`TP2-05`, `Bloque D #3–#4`, `Bloque E`), `material/Unidad-III-Completa/*` y `material/TPI-Parte-2-DVP/*`.  
> **Autores oficiales:** **Chiavenato** (RRHH), **Robson** (Cap. 9 — RUO), **Puigjaner** (Rendimiento, Prestaciones y Carga), **Molero** (Capacidad 0–5, UPN y Predicción) + **Martha Alles** (solo para TP2 Punto 1.B).

---

## 1. Mapa Espejo del Subsistema de Aplicación (RRHH ↔ SI/TI) y Ciclo con Provisión

*Cómo leerlo:* Muestra por qué **Aplicación** es el puente entre **Provisión** y **Mantenimiento** y cómo ambos frentes (RRHH y HW/SW) funcionan exactamente en espejo y retroalimentan nuevas provisiones.

```mermaid
flowchart LR
    PROV(["Subsistema de Provisión · Reclutar/Seleccionar RRHH · Comprar/Desarrollar HW-SW"])

    subgraph RRHH["Frente RRHH (Chiavenato)"]
        R1["1. Asignación · Diseño, DyAC y RUO del área SI"]
        R2["2. Puesta en Marcha · Socialización (1-5 días + tutor)"]
        R3["3. Medición · Evaluación Desempeño + Entrevista"]
        R1 --> R2 --> R3
    end

    subgraph SITI["Frente SI/TI (Robson + Puigjaner + Molero)"]
        S1["1. Asignación · Configuración + Planificación Capacidad/SLA"]
        S2["2. Puesta en Marcha · Explotación + Marco Normativo"]
        S3["3. Medición · Evaluación Rendimiento/Prestaciones + Tuning"]
        S1 --> S2 --> S3
    end

    MANT(["Subsistema de Mantenimiento · Retener/Motivar · Conservar infraestructura"])

    PROV -- "Entrega personas seleccionadas" --> R1
    PROV -- "Entrega HW/SW listo" --> S1
    R3 -- "DyAC fija perfiles · Eval. detecta faltantes/rotación" --> PROV
    S3 -- "Tuning agotado → UPN + Carga Funcional para Benchmarking" --> PROV
    R3 --> MANT
    S3 --> MANT
```

---

## 2. Modelo RUO de Robson + Organigrama V3 Válido de la DVP (vs. Trampa V2)

*Cómo leerlo:* Recordá la **trampa #1 de Unidad III**: RUO refiere al **ÁREA de SI y sus RR.HH.** (decisión organizativa, NO servidores). A la derecha se muestra la estructura **V3 válida (`TP2` p. 3)** y cómo reconciliarla frente a las referencias viejas de V2 (`pp. 5–35`).

```mermaid
flowchart TD
    TRAMPA["TRAMPA RUO (Cuestionario P1.10) · RUO refiere al ÁREA de SI y sus RRHH · NO a dónde están las aplicaciones ni los servidores físicos"]

    subgraph RUO["Modelo RUO de Robson (Cap. 9)"]
        ROL["R · Rol (¿Qué hacen?) · 5 etapas: De 'a ellos' a 'depósito info' · 5 modelos: Servicio → Participación → Vendedor → Expansión → Ventaja Estratégica · 3 roles lógicos: Infra, I+D, Facilitar usuario"]
        UBI["U · Ubicación (¿Dónde deciden?) · Centralizada (estrategia, fondos, BD, In-House) · Descentralizada (réplicas operativas, sin dev) · Delegada (VERDADERO OPUESTO: autonomía total local)"]
        ORG["O · Organización (¿Cómo se disponen?) · 3 niveles: Info (CIO) / Uso (Subger.) / Tecnología (1.ª línea) · 5 enfoques coexistentes: Tradicional, BBDD, Proyectos, Centro Info, Externas/SLA"]
    end

    subgraph DVP["Organigrama V3 VÁLIDO DVP (TP2 p. 3) · Ubicación Centralizada + IaaS ECOM"]
        AG["Administrador General DVP"] --> DTIC["Dirección de TICs (Clase XIX) · Nivel CIO"]
        DTIC --> D1["Dpto. Gestión de Datos y Analítica (Core, XVIII) · SIG + BI · Enfoque BBDD + Centro Info"]
        DTIC --> D2["Dpto. Desarrollo de Soluciones (XVIII) · Arq/Prog + Anál. Funcional (Dev vs QA) · Enfoque Proyectos"]
        DTIC --> D3["Dpto. Operaciones y Servicios (XVIII) · Infra/Ciberseg + Mesa Ayuda · Enfoque Externa/SLA"]
        D3 --> ECOM["IaaS ECOM Chaco · SLA 99,5% 07-14h · Escalab. <24h · RPO 12h · RTO 4h"]
    end

    TRAMPA --> RUO
    RUO --> DVP
    RECON["Reconciliación V2 → V3 + Alertas TP2 · V2 (pp. 5-35) omitía Datos y Analítica · Mapear GeoVial a D1, ERP a D2, ECOM/Soporte a D3 · Error SLA p. 5: certificaciones corren en ERP Vial, no GeoVial"]
    DVP -.-> RECON
```

---

## 3. Mapa Conceptual de RRHH (Chiavenato) + 4 Discrepancias + Puente Alles

*Cómo leerlo:* Integra todo el bloque de RRHH oficial que faltó en TP2, detallando la cadena de **4 discrepancias de rol** y cómo enlazar el perfil por competencias de **Martha Alles** del `Director de TICs` con el diseño situacional y evaluación periódica de **Chiavenato**.

```mermaid
flowchart TD
    SOC["Socialización (Chiavenato) · 3 momentos · Tensión Socialización vs Personalización → Plan de Carrera · 5 métodos (selección, tarea retadora, tutor, grupos, programa 1-5 días)"] --> ROLES["Sistema de Roles Superpuestos · 4 Discrepancias en cascada"]

    subgraph DISC["Las 4 Discrepancias de Rol"]
        E1["Expectativa del Rol (Jefe)"] -- "1. Disc. Expectativa" --> E2["Rol Percibido (Empleado)"]
        E2 -- "2. Disc. con el Rol (capacitación)" --> E3["Comportamiento Real"]
        E3 -- "3. Retroalimentación de la Disc." --> E4["Comportamiento Controlado (Jefe evalúa)"]
        E4 -- "4. Disc. en el Desempeño" --> E1
    end

    ROLES --> DISC
    DISC --> DIS["Diseño Situacional de Cargos · Estructura + Tarea + Persona · 3 Estados Psicológicos · 5 Dimensiones V-A-S-I-R · Enriquecimiento Horizontal y Vertical"]
    DIS --> DYAC["DyAC (Línea + Staff) · Intrínseco + Extrínseco (4 áreas / 16 factores) · Criterios: Universalidad ≥75% y Discriminación · Dir. TICs: Entrevista/Mixto · Técnicos: Observación+Entrevista"]
    DYAC --> EQ["Equipos de Proyecto «Multiculturales» · 5 etapas (acortar Tormenta) · 8 características de equipo efectivo (ERP + GeoVial DVP)"]
    EQ --> EV["Evaluación Desempeño (Brecha TP2) · 7 responsables (APO 6 pasos, 360°) · 6 métodos (evitar efecto halo en Escalas Gráficas; Elección Forzada; Invest. Campo) · Cierre: Entrevista Devolución"]

    ALLES["Puente Martha Alles (TP2 pp. 5-7) · Solo Dir. TICs · Conductas 10-20 años · 3 niveles · Escala A-D (D = mínimo requerido, NO ausencia) · Trilogía · BEI + Codesarrollo"]
    ALLES -.-> DYAC
    ALLES -.-> EV
```

---

## 4. Árbol de Decisión de Evaluación y Mejora de Prestaciones (Puigjaner)

*Cómo leerlo:* Seguí este árbol ante cualquier problema de rendimiento en ECOM (por ejemplo, lentitud en el `ERP Vial` durante el cierre de certificaciones) o cuando debas dimensionar un sistema nuevo como `GeoVial` antes de instalarlo.

```mermaid
flowchart TD
    IN(["Evaluación / Mejora de Sistema · Puigjaner"]) --> Q1{"¿El HW/SW ya está instalado en producción?"}
    Q1 -- "No (ej. ERP/GeoVial antes del despliegue)" --> MOD["Técnica: Modelado · Carga Nivel Funcional (independiente del sistema)"]
    Q1 -- "Sí (comparar prototipo / compra)" --> BENCH["Técnica: Benchmarking · Carga Sintética Natural o Híbrida (prototipo)"]
    Q1 -- "Sí (operando en producción)" --> MON["Técnica: Monitorización · Carga Nivel Físico o Virtual"]

    MON --> MED{"¿Qué medimos?"}
    MED -- "Visión Externa (SLA/Usuario)" --> EXT["Prestaciones · Productividad (Throughput) · Capacidad · Tiempo Respuesta (Reacción + Ejecución + Retorno) · Think Time Z (Interactivo) · 5 de Comportamiento"]
    MED -- "Visión Interna (Monitor SO)" --> INT["Rendimiento · 7 variables: Utilización, Solapamiento, Overhead, Carga/Ganancia Multiprog., Fallos de Página, Swapping"]

    EXT --> OPT["Orden Racional de las 5 Opciones de Mejora (Antes de gastar en HW)"]
    INT --> OPT
    OPT --> O1["1. Tuning 8 parámetros del SO (quantum, prioridad, multiprog., memoria, ventana, fallos, supervivencia, máx. usuarios)"]
    O1 --> O2["2. Modificar programas (mejorar localidad, reduce carga)"]
    O2 --> O3["3. Modificar políticas del SO"]
    O3 --> O4["4. Equilibrar distribución de carga (horarios valle)"]
    O4 --> O5["5. Ampliar HW (más CPU/RAM/VMs en SLA ECOM)"]
```

---

## 5. Árbol de Predicción de Capacidad (Molero), 3 Eslabones UPN y Escalera 0–5

*Cómo leerlo:* Permite elegir sin dudar la técnica cuantitativa de Molero para cada UPN de la DVP, completar los **3 eslabones obligatorios** y corregir los niveles de madurez y gráficos de TP2.

```mermaid
flowchart TD
    CAD["3 Eslabones Obligatorios UPN · 1. UPN Negocio (Obras/Mapas/Ensayos) → 2. Transacciones por UPN → 3. Recursos Físicos (CPU, RAM, Disco)"] --> QPAT{"¿Qué patrón tienen los datos históricos de la UPN?"}

    QPAT -- "Tendencia lineal sostenida (ej. crecimiento anual de Mapas/obras)" --> REG["Regresión Lineal · y = a + b·x (mínimos cuadrados) · Mediano/largo plazo"]
    QPAT -- "Estacionario / plano sin picos (ej. trámites diarios estables)" --> MM["Medias Móviles · f(t+1) = promedio últimas n obs. (minimiza ECM) · Corto plazo"]
    QPAT -- "Cíclico o Estacional con picos repetidos (ej. Certificaciones fin de mes)" --> SUAV["Suavizado Exponencial · f(t+1) = f(t) + α(y(t+1) - f(t)) · Criterio cátedra (matiz p. 78 vs pp. 76/80)"]

    subgraph ESC["Escalera Oficial de Molero (6 Niveles 0 a 5) · Corrige los 3 niveles sin número de TP2 pp. 7-8"]
        N0["N0 Reactivo (DVP AS-IS)"] --> N1["N1 Tendencia en picos (DVP AS-IS)"]
        N1 --> N2["N2 Uso por recurso/carga"]
        N2 --> N3["N3 Análisis automático"]
        N3 --> N4["N4 Predice SLA desde capacidad"]
        N4 --> N5["N5 Predice SLA desde UPN (DVP TO-BE)"]
    end

    CAD -.-> N5
    ALTP2["Alertas TP2 · Gráfico A dice pico días 25-30 pero curva cae tras día 25 · Gráfico B cae a 0% a las 14:00 (13:00 en Explicación)"]
    SUAV -.-> ALTP2
```
