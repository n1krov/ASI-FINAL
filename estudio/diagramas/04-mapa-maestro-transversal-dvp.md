# Mapa Maestro Transversal — Toda la Materia Integrada sobre la DVP Chaco

> **Trazabilidad:** Síntesis visual transversal basada en `docs/specs/diagramas/SPEC.md`, `docs/03-mapa-tpi-teoria.md` (Bloques A, B, C, D y E) y los 18 archivos inmutables de `material/`.

---

## 1. Historia Completa de la DVP: De la Problemática Inicial a los 3 Bloques del Final

*Cómo leerlo:* Conecta en una sola vista la situación inicial del `Escenario.pdf`, lo que decidió el equipo en **TP1** y **TP2**, las brechas teóricas obligatorias y la defensa integral del examen.

```mermaid
flowchart TD
    ESC["Escenario DVP Chaco · Ley 4.787 · Mandatos 4 años · 10 Direcciones + 5 Delegaciones · 11 silos (Fase II Gibson & Nolan) · Papel en SiCC · Lock-in en Consorcio"] --> BA

    subgraph BA["Bloque A · TP1 + Unidad I (Planificación Estratégica)"]
        A1["Tavistock + 5 Racionalidades (Chiavenato) + Cadena Valor (Porter/Andreu)"] --> A2["Alineamiento Andreu (3 Grupos × 4 Fases + 5 Reglas) + SI QUÉ vs TI CÓMO (Edwards)"]
        A2 --> A3["Portafolio McFarlan + 6 Estrategias Parsons + Robson/Keen/Silk + Kendall & Kendall"]
        A3 --> A4["Proyectos Core Año 1 · ERP Vial In-House + GeoVial + DVP-BI"]
    end

    BA --> BB

    subgraph BB["Bloque B · TP2 Sec. 1-2 + Unidad III (Subsistema de Aplicación)"]
        B1["RUO Robson · Dirección TICs V3 (Clase XIX) · 3 Dptos (Datos/Analítica, Desarrollo, Operaciones) · Centralizada + IaaS ECOM"] --> B2["RRHH · Martha Alles (Dir. TICs) + Chiavenato completo (Socialización, 4 Disc., V-A-S-I-R, DyAC, Equipos, APO/360°)"]
        B2 --> B3["HW/SW · Puigjaner (Rendimiento vs Prestaciones, 5 Opciones) + Molero (N0-1 → N5, 3 UPN, 3 Técnicas Predicción)"]
    end

    BB --> BC

    subgraph BC["Bloque C · TP2 Sec. 3 + Unidad VI (Seguridad y Auditoría)"]
        C1["Riesgos Robson/Lardent/ISACA · Orden A-V-A → ALE ($26,765M) → Portfolio/3 Líneas → Warm Site ECOM + Resistencia"] --> C2["Políticas (Soria) · Prohibitiva vs Permisiva · Pirámide 5 niveles (corrige 'obligatorias')"]
        C2 --> C3["Brecha Crítica · Delito Informático (Insiders, Data Diddling, Salame, Trap Doors) + Auditoría Completa (CII/Int/Ext, ISACA, Lardent vs Piattini)"]
    end
```

---

## 2. Mapa Anti-Confusión de Autores Oficiales ↔ Temas de Examen

*Cómo leerlo:* Usalo antes de entrar a rendir para no atribuir nunca un modelo al autor equivocado (especialmente la trampa de McFarlan/Parsons vs. Andreu y Alles vs. Chiavenato).

```mermaid
flowchart LR
    subgraph U1["Unidad I · Planificación Estratégica"]
        CH1["Chiavenato"] --> CH1T["Tavistock · 5 Recursos · 5 Racionalidades · Eficiencia/Eficacia (Reddin) · 3 Niveles"]
        AN["Andreu, Ricart y Valor"] --> ANT["Def. SI · Cadena Valor (SI Básico/Circunscriptos/Vínculos) · Rol no neutral TI · Gibson & Nolan · 4 Fases Alineamiento + 3 Grupos + 5 Reglas"]
        ED["Edwards, Ward y Bytheway"] --> EDT["SI (Qué) vs TI (Cómo) · 4 Inputs · 7 Consecuencias · Cartera McFarlan (BCG) · 6 Estrategias Parsons · Migraciones · Prioridades 3 Etapas · Parker"]
        RO1["Robson Cap. 7"] --> RO1T["Inversiones (Op./Est. + Umbral/Infra) · Valor Esperado · Parker & Benson (Economía Info) · Keen (1→4) · Hochstrasser (10 rubros) · Clarke McKee (30%) · Silk (E1/E2/E3)"]
        OT1["Palom Izquierdo / Kendall & Kendall"] --> OT1T["4 Etapas PE (Palom) · 5 Estrategias Conversión + Contingencia (Kendall en Aclaraciones)"]
    end

    subgraph U3["Unidad III · Subsistema de Aplicación"]
        CH3["Chiavenato (Oficial U.III)"] --> CH3T["Socialización · Roles y 4 Discrepancias · Diseño Situacional (V-A-S-I-R) · DyAC (16 factores) · Equipos · Evaluación (APO/360°/Métodos)"]
        AL["Martha Alles (Solo TP2)"] --> ALT["Diccionario Competencias DVP · 3 niveles · Escala A-D (D=mínimo) · Trilogía · BEI (NO está en U.III oficial)"]
        RO3["Robson Cap. 9"] --> RO3T["Modelo RUO (área SI y RRHH): Rol (5 etapas/5 modelos/3 roles) · Ubicación (Cent./Desc./Delegada) · Organización (3 niveles/5 enfoques)"]
        PM["Puigjaner y Molero"] --> PMT["Puigjaner: Rendimiento vs Prestaciones, 5 opciones mejora, 4 cargas · Molero: 6 niveles (0-5), 3 UPN, Regresión/Medias Móviles/Suavizado"]
    end

    subgraph U6["Unidad VI · Seguridad y Auditoría"]
        RO6["Robson Cap. 13"] --> RO6T["Management Seguro (3 aspectos) · Pérdida (Integridad/Disp./Confid.) · 4 Etapas Riesgos (A-V-A, ALE, Primarias+Secundarias)"]
        LA["Alberto R. Lardent (Caps. 20-26)"] --> LAT["3 Situaciones DRP + 10 Pasos · 9 Técnicas Fraude · 5 Propiedades Auditoría · 5 Áreas · 4 Tipos Informe · Auditoría Desarrollo (asesor + independencia)"]
        PI["Piattini & Del Peso (Cap. 22)"] --> PIT["Delito Informático + 7 Artífices · CII vs Auditor · Auditoría Desarrollo (doble foco, 8 obj. A-G, Métrica v3 / ISACA)"]
        SO["Prof. Soria Ojeda / ISACA"] --> SOT["Políticas (Prohibitiva/Permisiva, Pirámide 5 niveles, Ciclo 4 fases) · Energía en DRP · Opinión primero en Informe · 3 Etapas ISACA"]
    end
```

---

## 3. Secuencia Cross-Bloque: Crisis en el Cierre de Certificaciones (Día 28)

*Cómo leerlo:* Integra en un escenario realista cómo actúan coordinadamente **Unidad III** (RUO V3, SLA, tuning/prestaciones), **Unidad VI** (rutas diversificadas, DRP Warm Site, delito *Insider*, auditoría) y **Unidad I** (valor público / Ley 4.787).

```mermaid
sequenceDiagram
    autonumber
    participant CON as "Dir. Construcciones"
    participant TIC as "Dir. TICs V3 (Desarrollo + Datos)"
    participant OPE as "Operaciones + IaaS ECOM"
    participant AUD as "Auditoría Interna / Externa"

    Note over CON,OPE: "Pico cíclico UPN Certificaciones (Suavizado Exponencial · Molero)"
    CON->>TIC: "Reporta lentitud extrema en ERP Vial (Tiempo respuesta = Reacción + Ejecución + Retorno)"
    TIC->>OPE: "Mide variables externas/internas y aplica 5 opciones Puigjaner (Tuning SO antes de ampliar VMs)"
    OPE-->>CON: "Escala VMs en ECOM (<24h según SLA) · Estabiliza ERP"

    Note over OPE,AUD: "Corte de fibra óptica (>4h en ≥2 delegaciones) + Intento Data Diddling"
    OPE->>OPE: "Conmuta a ruta alternativa y diversificada (4G/5G + VHF) + UPS/Grupo 8h"
    OPE->>TIC: "Activa DRP Nivel 3 (Comité de Crisis V3 incl. Datos y Analítica) y Warm Site 2.º DC ECOM (RTO 4h)"
    CON->>OPE: "Opera con planillas manuales aprobadas por Contaduría (ambiente informático incluye papel)"
    OPE->>AUD: "Alerta de intento de alteración en carga (Insider / Data Diddling) bloqueado por logs y segregación"

    Note over CON,AUD: "Post-incidente: Conciliación y Auditoría Independiente (Lardent / Piattini)"
    AUD->>TIC: "Revisa fusión de datos de emergencia (8 funciones DRP) y pistas de auditoría (otro auditor por Independencia)"
    AUD->>CON: "Control interno débil detectado → ejecuta Pruebas Sustantivas (cruce paralelo Contaduría)"
    AUD-->>CON: "Auditoría Externa (Tribunal de Cuentas) emite informe dando Fe Pública (Ley 4.787)"
```
