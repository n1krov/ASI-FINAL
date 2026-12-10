# Diagramas Visuales — Bloque C: Unidad VI (Seguridad y Auditoría) + TP2 Sec. 3 (DVP Chaco)

> **Trazabilidad:** Basado estrictamente en `docs/specs/diagramas/SPEC.md`, `docs/03-mapa-tpi-teoria.md` (`TP2-06`..`TP2-09`, `Bloque D #1–#2`, `Bloque E`), `material/Unidad-VI-Completa/*` y `material/TPI-Parte-2-DVP/{Trabajo Práctico - Parte 2, Explicación - Trabajo Práctico - Parte 2}.pdf`.  
> **Autores oficiales:** **Robson** (Cap. 13), **Alberto R. Lardent** (Caps. 20–26), **Mario Piattini & Emilio del Peso** (Cap. 22), **Prof. Soria Ojeda** e **ISACA**.

---

## 1. Flujo Completo de Administración de Riesgos (4 Etapas), 3 Líneas y DRP

*Cómo leerlo:* Resume de principio a fin la mitad de **Seguridad** de Unidad VI, respetando el **orden estricto A-V-A**, la distinción **Controles (antes) vs. Contramedidas (después)** y el blindaje de los errores numéricos/estructurales de TP2.

```mermaid
flowchart TD
    AMB["Control del Ambiente Informático (incl. papel) · Management Seguro (Robson): Org./Técnico + Social/Ético + Judicial/Legal · Pérdida: Integridad (peor: incertidumbre), Disponibilidad, Confidencialidad"] --> E1

    subgraph E1["Etapa 1 · Identificación (ORDEN ESTRICTO A-V-A · Interno + Consultor Externo)"]
        A1["1.º Activos (Datos e info = el más crítico) → 2.º Vulnerabilidades → 3.º Amenazas (Física/Lógica × Accidental/Deliberada)"]
    end

    subgraph E2["Etapa 2 · Análisis Cuantitativo y Cualitativo"]
        A2["Frecuencia = P(agresión) × P(éxito) · ALE = Pérdida potencial × Frecuencia · Pérdida Total = Primarias + Secundarias (mayores a largo plazo)"]
    end

    subgraph E3["Etapa 3 · Manejo del Riesgo (Portfolio + Equilibrio Óptimo)"]
        A3["4 Estrategias: Prevenir · Asumir · Reducir · Transferir (alto costo/baja prob.)"] --> A3B["Controles (ANTES): 1.ª Prevención + 2.ª Detección · Contramedidas (DESPUÉS): 3.ª Recuperación · Alcance: General/Aplicación · Naturaleza: Lógico/Físico (más caro/rechazado)"]
    end

    subgraph E4["Etapa 4 · Recuperación ante Desastres / DRP (Gerencia Superior)"]
        A4["4 Tolerancias: Críticos, Vitales, Sensibles, No críticos · 3 Situaciones Lardent: No desastre (≤1d = N1-2) / Desastre (>1d = N3-4) / Catástrofe (total = N5)"] --> A4B["Warm Site (2.º DC ECOM + Resistencia) vs Hot/Cold · Rutas alternativas + diversificadas + Energía (Soria) · 10 Pasos Lardent + 8 Tareas Auditor"]
    end

    E1 --> E2 --> E3 --> E4
    BLIND["Blindaje TP2 ($26,765M → $9,5M inv + $9,99M res = $7,275M neto) · Red VPN -$140k OK por RTO/secundarias · Instalaciones $900k falta en Fase II · Comité p. 30 usa V2 → mapear Datos a V3 · Unificar VPN >4h"]
    E3 -.-> BLIND
    E4 -.-> BLIND
```

---

## 2. Pirámide Normativa de 5 Niveles, Políticas y Ciclo de Vida (Prof. Soria)

*Cómo leerlo:* Evita la trampa semántica de **Prohibitiva vs. Permisiva** y ubica correctamente en la pirámide las reglas operativas que TP2 llamó erróneamente *"políticas obligatorias"*.

```mermaid
flowchart TD
    POL["1. Política · Obligatoria, pocas, largo plazo · Excepción aprobada"] --> EST["2. Estándar / Norma · Regla técnica obligatoria (ej. cifrado IPsec, RTO 24h en TP2)"]
    EST --> MP["3. Mejor Práctica · Configuración óptima aceptada en industria"]
    MP --> PROC["4. Procedimiento · Paso a paso operativo (ej. prueba mensual backup en TP2)"]
    PROC --> GUIA["5. Guía · Recomendación no obligatoria"]

    POL --> CLASF{"Clasificación Oficial de Políticas (6 elementos: Disp., Util., Integ., Autent., Confid., Posesión)"}
    CLASF -- "Por restricción" --> PROH["Prohibitiva (Whitelist) · 'Solo se permite...' · MÁS SEGURA"]
    CLASF -- "Por restricción" --> PERM["Permisiva (Blacklist) · 'Está prohibido...' · MENOS segura"]
    CLASF -- "Por amplitud" --> AMP["Generales (toda DVP) vs. Específicas (por activo/perfil)"]
    CLASF -.-> ERR["CORRECCIÓN TP2 · NO existen políticas 'obligatorias' en cátedra (pp. 15-25)"]

    CICLO["Ciclo de Vida (4 fases) · 1. Desarrollo → 2. Implementación → 3. Mantenimiento (contingente) → 4. Eliminación"]
    POL -.-> CICLO
```

---

## 3. Mapa del Delito Informático Aplicado a la DVP (Brecha TP2)

*Cómo leerlo:* Cubre la brecha completa de **Delito Informático** (ausente en TP2), conectando quién ataca, cómo afecta el flujo de información y qué técnicas concretas amenazan al `SiCC`, al `Fondo Vial` y al `ERP Vial`.

```mermaid
flowchart LR
    ART["7 Artífices (Piattini / Lardent) · 1. Insiders (RIESGO #1 DVP) · 2. Hackers · 3. Crackers · 4. Phreakers · 5. Piratas · 6. Lamers · 7. Espías/Ciberterroristas"] --> MOD{"Modalidades de Ataque"}

    MOD -- "Pasivos (escucha sin alterar)" --> CIF["Prevenir con Cifrado · Intercepción (Confidencialidad)"]
    MOD -- "Activos (alteran o crean flujo)" --> ACT["Suplantación · Reactuación · Modificación · Degradación · Interrupción (Disp.) / Modificación (Integ.) / Fabricación (Autent.)"]

    subgraph FRAUDE["9 Técnicas de Fraude (Lardent) → Ataques Críticos en DVP"]
        T1["Data Diddling (#1 frecuente) → Adulterar vales combustible en SiCC papel"]
        T2["Técnica del Salame / Redondeo → Desvío de centavos en Fondo Vial"]
        T3["Trap Doors / Caballo Troya / Superzapping → Riesgo en ERP Vial In-House"]
        T4["Piggy-backing · Virus/Gusanos/Bombas · Asincrónico · Scavenging"]
    end

    ACT --> FRAUDE
    FRAUDE --> MIT["Mitigación DVP · SiCC Móvil (captura origen) · Segregación Dev ≠ QA ≠ Prod · Control cambios · Pistas de auditoría"]
```

---

## 4. Árbol de Decisión de Auditoría de SI/TI (Roles, ISACA, Pruebas, Riesgos e Informes)

*Cómo leerlo:* Permite responder cualquier pregunta práctica de Auditoría sobre la DVP: quién debe auditar, qué etapa corresponde, qué tipo de prueba elegir según la fuerza del control interno, qué riesgo asume el auditor y qué informe emitir.

```mermaid
flowchart TD
    ROL{"¿Qué rol y dependencia jerárquica actúa en DVP?"}
    ROL -- "Día a día interno TI" --> CII["Control Interno Informático (CII) · Reporta al Dir. TICs · Controla versiones, SLA, operación"]
    ROL -- "Periódico staff interno" --> AI["Auditoría Interna · Reporta al Adm. General (sin autoridad de línea) · Mejora continua · Sin fe pública"]
    ROL -- "Puntual sin vínculo laboral" --> AE["Auditoría Externa (ej. Tribunal Cuentas) · Da FE PÚBLICA · Verifica 3 aspectos Mgmt Seguro"]

    CII --> PROC
    AI --> PROC
    AE --> PROC

    subgraph PROC["Proceso ISACA (3 Etapas ↔ 6 Pasos)"]
        P1["1. Planeación (Pasos 1-2) · Alcance/Objetivos + Estudio inicial (baja Riesgo Inherente) + Programa Revisión por área"] --> P2["2. Trabajo de Campo (Paso 3) · Recoger Evidencia (Relevante, Fiable, Suficiente, Adecuada)"]
        P2 --> P3["3. Reporte y Seguimiento (Pasos 4-6) · Cierre + Informe Final + Seguimiento recomendaciones"]
    end

    P2 --> PRU{"¿Cómo está el Control Interno del área auditada (ej. Fondo Vial)?"}
    PRU -- "Fuerte / Confiable" --> PC["Priorizar Pruebas de Cumplimiento · Detalles (documental) + Observación/Indagación"]
    PRU -- "Débil / Sin segregación" --> PS["Priorizar Pruebas Sustantivas (Validación) · Procesamiento paralelo, cruce Contaduría, inventario backups"]

    PC --> RIES["3 Riesgos del Auditor · Inherente (actividad) · Control (falla CII = hallazgo) · Detección (falla prueba = culpa del auditor)"]
    PS --> RIES
    RIES --> INF["4 Tipos Informe (Lardent) · Sin salvedades · Con salvedades · Opinión adversa · Sin opinión · (Lardent: Opinión al final / Soria: Opinión PRIMERO)"]
```

---

## 5. Auditoría del Desarrollo del `ERP Vial In-House`: Lardent vs. Piattini & Del Peso

*Cómo leerlo:* Esquematiza los **6 criterios obligatorios** (`Cuestionario U.VI` P2.5 y Pregunta Trampa #4 de `Explicación TP2`) para auditar el desarrollo propio del `ERP Vial` respetando el **Principio de Independencia**.

```mermaid
flowchart LR
    ERP(["Auditoría del Desarrollo del ERP Vial In-House (DVP)"]) --> LARD
    ERP --> PIAT

    subgraph LARD["Enfoque Alberto R. Lardent (Caps. 23, 25, 26)"]
        L1["Objetivo: Adecuación a requerimientos del negocio (costo-beneficio)"] --> L2["Flexible y general (clásico o ágil) · Mirada institucional/Plan Maestro/Factibilidad"]
        L2 --> L3["4 Niveles: Ciclo vida (hasta posinstalación) · Documentación · Adquisición SW · Modificaciones"]
        L3 --> L4["Metodología: Puntos de control + Módulos/Pistas de auditoría · Rol ASESOR en desarrollo"]
        L4 --> L5["PRINCIPIO DE INDEPENDENCIA · En producción debe auditar OTRA persona"]
    end

    subgraph PIAT["Enfoque Mario Piattini & Emilio del Peso (Cap. 22)"]
        P1["Objetivo: Controles internos de Ing. SW (Métrica v3 / ISACA)"] --> P2["Muy estructurado y prescriptivo · Doble foco (técnico + gestión)"]
        P2 --> P3["Alcance acotado (análisis a implantación; excluye operación/retiro): 1. Org. Área (8 obj. A-G) + 2. Proyectos"]
        P3 --> P4["Metodología ISACA: N Objetivos Control → N Técnicas → Pruebas Cumplimiento"]
        P4 --> P5["Rol: Evaluador INDEPENDIENTE objetivo con muestreo y evidencias"]
    end
```
