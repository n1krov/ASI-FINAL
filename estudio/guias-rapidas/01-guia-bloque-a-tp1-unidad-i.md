# Guía Rápida — Bloque A: TPI Parte 1 ↔ Unidad I (Planificación Estratégica de SI/TI)

> **Trazabilidad:** Basado en `docs/specs/guias-rapidas/SPEC.md`, `docs/03-mapa-tpi-teoria.md` (`TP1-01`..`TP1-10`, `Bloque D #5`), `material/TPI-Parte-1-Alineamiento/{Escenario, Trabajo Práctico - Parte 1, Explicación - Trabajo Práctico - Parte 1}.pdf` y `material/Unidad-I-Completa/{Temario, Planificación Estratégica de SI-TI, Aclaraciones - Unidad I, Cuestionario de Autoestudio - Resolución}.pdf`.  
> **Autores oficiales permitidos:** **Chiavenato** (Tavistock, Recursos, Racionalidad, Reddin), **Andreu, Ricart y Valor** (SI, Cadena de Valor/Porter, Rol TI, Gibson & Nolan, Alineamiento 4 Fases), **Edwards, Ward y Bytheway** (SI vs. TI, Inputs, **McFarlan/BCG**, **Parsons**, Prioridades, Parker), **Robson** (Inversiones, Valor Esperado, **Hochstrasser & Griffiths**, **Keen**, **Clarke McKee**, **Silk + 3 Eras**, **Parker & Benson**), **Palom Izquierdo** (4 etapas PE) y **Kendall & Kendall** (Conversión en `Aclaraciones`).

---

## 1. Hilo Conductor Causal (Caso DVP Chaco)

La **DVP** (ente público regido por **Ley 4.787** y mandatos de **4 años** del Poder Ejecutivo) busca garantizar una red vial óptima y usar eficientemente el **Fondo Provincial de Vialidad**. Sin embargo, su diagnóstico inicial revela **11 sistemas aislados en silos**, procesos críticos en papel (`SiCC`), dependencia externa sin código fuente (`Consorcio`) y cero analítica gerencial (**Fase II de Gibson & Nolan: expansión anárquica**). Para pasar a una coordinación formal (**Fase III: derribar el muro** con la alta dirección), el grupo aplica el **Procedimiento de Alineamiento de Andreu en 4 Fases**: conforma 3 órganos de gobierno (**Comité**, **Grupo Base** y **Equipo de Trabajo**), diagnostica el punto de partida (FODA + 10 Direcciones + 11 sistemas), cruza directrices estratégicas con procesos para derivar **8 ejes SI (Qué) / TI (Cómo)**, clasifica beneficios (**3 Eras**), portafolio (**McFarlan + Parsons**) e inversiones (**Robson**), y baja al 1.er año de presupuesto con **ERP Vial In-House + GeoVial + DVP-BI**.

---

## 2. Matriz Sintética: Los 8 Ejes de TP1 + `GesTaller`

| Sistema / Eje (`TP1` pp. 16–24) | Cadena de Valor (Porter/Andreu) | Cartera Futura (McFarlan/BCG) | Estrategia Genérica (Parsons) | Beneficio y Era (Silk / Regla 1 a 1) | Inversión (Robson) | Estado Fase IV (Mes 1–18) y Alertas |
|---|---|---|---|---|---|---|
| **1. `DVP-BI` (DW + Tableros)** | SI Básico | **Estratégico** *(Estrella)* | Planificación Centralizada *(Demanda)* | **E2 — Efectividad** *(Táctico / RoA / DSS)* | Valor Estratégico | **Hito 3 (Mes 11–12)**. ⚠️ *Tensión:* Estratégico en cartera pero E2 Táctico en beneficio. |
| **2. `GeoVial` (GIS DVP)** | Circunscripto *(Nicho)* | **Alto Potencial** *(Niño prob.)* | **Hilo Conductor** *(I+D / TI)* | **E3 — Avance Estratégico** *(FCE)* | Valor Estratégico | **Hito 1 (Mes 1–4)**. ⚠️ *Tensión:* Alto Potencial pero Hito 1 + E3; faltan denuncias ciudadanas en TI. |
| **3. `ERP Vial` (In-House)** | **SI Básico** | **Estratégico** *(Estrella)* | Planificación Centralizada *(Demanda)* | **E1** (mora $35k, 45→12d) + **E3** (contratistas) | Valor Estratégico | **Hito 2 (Mes 5–10)** y **Hito 4 (Consorcios Mes 13–18)**. Core del plan. |
| **4. `SiCC Móvil`** | Circunscripto | Clave para Operaciones *(Vaca)* | **Monopolio** *(Oferta / estándar)* | **E1 — Eficiencia** ($18k papel, -45% t) | Valor Operacional | ❌ **Fuera de Fase IV** (pese a prometer ROI rápido). |
| **5. APIs Logísticas** (`TallerDLM`+`StockDVP`+`OrdenesDVP`) | `OrdenesDVP` en SI Básico *(Stock/Taller omitidos)* | Clave para Operaciones *(Vaca)* | **Monopolio** *(Oferta)* | **E1** (-40% ciclo, $25k stock) + **E2** (RoA flota) | Valor Operacional + **Infraestructura (APIs)** | ❌ **Fuera de Fase IV** (contradice amenaza FODA de demostrar ROI rápido). |
| **6. `Legajo Digital Único`** (`RRHH`+`Calif.`+`Viaticar`+`Ropas`) | `RRHH` Básico; `Viaticar`/`Ropas` Circunscriptos | **De Apoyo** *(Perro)* | **Recurso Escaso** *(Oferta / ROI)* | **E2 — Efectividad** *(mérito/motivación)* | Valor Operacional | ❌ **Fuera de Fase IV**. ⚠️ *Tensión:* Apoyo/Operacional pero beneficio E2. |
| **7. `LabVial`** | Circunscripto | Clave para Operaciones *(Vaca)* | **Monopolio** *(Oferta)* | **E1 — Eficiencia** (-8% bacheo) | Valor Operacional | ❌ **Fuera de Fase IV**. |
| **8. `LexDoctor`** *(Retención)* | Circunscripto | **De Apoyo** *(Perro)* | **Recurso Escaso** | *(Sin detalle en TP1; Eficiencia/legal)* | **Umbral** | ❌ **Fuera de Fase IV** (renovación licencia). |
| **9. `GesTaller`** *(Existente)* | Circunscripto | Clave *(en Fase 2 estaba en Estratégica)* | **Monopolio** | *(Sin clasificar en TP1)* | *(Sin clasificar)* | ⚠️ Baja de Estratégica (p. 14) a Clave (p. 22) sin estrategia SI/TI ni Fase IV. |

> **Regla de Oro de Trazabilidad (`TP1` pp. 21–23):** El TP atribuye Cartera y Estilos a Andreu, pero en la teoría oficial son de **McFarlan (1984)** y **Parsons (1983)** en **Edwards, Ward y Bytheway (Cap. 6)**.

---

## 3. Cuadros Comparativos y Fórmulas Clave de Unidad I

| Eje de Comparación | Opción A | Opción B | Clave de Examen / Caso DVP |
|---|---|---|---|
| **Gobierno del Plan (`Aclaraciones`)** | **Director de SI/TI:** Estratega, miembro del Comité de TI/SI, dirige *formalmente* el Equipo de Trabajo, enfoque de negocio. | **DOP (Dir. Operativo de Proyecto):** Conducción diaria del Equipo, vela por homogeneidad y plazos; **responsable natural de Fase IV**. | Ambos integran el **Grupo Base**. En DVP: DOP en p. 7 son *Jefe Sistemas + Jefe Servidores*; en p. 25 figura *1 Analista Funcional*. |
| **Demanda vs. Oferta (Edwards Cap. 4)** | **Estrategia de SI (QUÉ):** Qué información/aplicaciones precisa el negocio; responsabilidad de dirección. | **Estrategia de TI (CÓMO):** Arquitectura, desarrollo, HW/SW y RRHH para satisfacer esa demanda. | La **tecnología NO es neutral** (Andreu Cap. 3): primero definir el QUÉ (SI) y luego el CÓMO (TI). |
| **Planificación Centralizada vs. Hilo Conductor (Parsons)** | **Planificación Centralizada** *(Estratégicas)*: el **negocio** dice a TI qué hacer (impulsada por demanda). | **Hilo Conductor** *(Alto Potencial)*: la **tecnología** muestra al negocio qué podría hacer (I+D controlada, estado del arte). | Las otras 4 estrategias: **Monopolio** *(Clave; requiere capacidad ociosa)*, **Recurso Escaso** *(Apoyo)*, **Mercado Libre** *(Apoyo/Alto Pot.)* y **Mal Necesario**. |
| **Conversión Gradual vs. Prototipo Modular (`Kendall & Kendall`)** | **Gradual (por fases):** sistema completo pero sube el **volumen de transacciones** por etapas (ej. Zona 1 → 5 delegaciones). | **Prototipo Modular:** implementa **partes funcionales del software** módulo por módulo para toda la DVP (ej. Construcciones → Consorcios). | Las otras 3: **Directa**, **Paralela** (segura pero doble costo), **Distribuida** (piloto en un sitio). **No hay única mejor: enfoque de contingencia.** |
| **Eficiencia vs. Eficacia (Reddin / Chiavenato)** | **Eficiencia ($E = P/R$):** énfasis en **medios**, hacer bien las cosas, reducir costos, Nivel **Operacional** (sistema cerrado). | **Eficacia:** énfasis en **resultados/fines**, hacer las cosas correctas, agregar valor, Nivel **Institucional** (sistema abierto). | **Nivel Intermedio** articula ambos. Explotar una sola de las **5 racionalidades** (Económica, Legal, Social, Política, Técnica) daña a las otras. |

### Fórmulas, Reglas Numéricas y 5 Reglas de Oro
- **Valor esperado de información (Robson):** $\text{Ganancia posible CON la info} - \text{Ganancia posible SIN la info}$ *(no olvidar calcular el escenario SIN info)*.
- **Prioridad global (Edwards pp. 120–123):** $\text{Prioridad} = \frac{\text{Beneficios a obtener (ajustados por riesgo)}}{\text{Consumo de recursos limitados}}$ *(tras 3 etapas: evaluar B/R/R → priorizar dentro de cada segmento → comparar entre segmentos)*.
- **Regla de Keen (costos ocultos):** USD 1M inicial en desarrollo compromete **USD 4M adicionales en 5 años** ($0,20/año operación + $0,40/año mantenimiento no discrecionales). Sumar **10 rubros de Hochstrasser & Griffiths** (capacitación = más subestimado).
- **Regla de Clarke McKee:** En >80% de empresas, los beneficios **intangibles** son **≥ 30%** del valor total.
- **Trampa Beneficios (Regla 1 a 1 de cátedra):** *Eficiencia (E1)* y *Efectividad (E2)* miran **hacia adentro**; *Competitividad/Avance (E3)* mira **hacia afuera**. **Ojo:** bajar tiempos integrando áreas distintas (*aceleración/vinculación del valor*, ej. certificaciones 45→12 días entre Construcciones y Administración) es **Efectividad (E2)**, no simple eficiencia operativa.
- **5 Reglas de Oro de Andreu (5.5):** (1) Propiedad interna; (2) Compromiso activo de Alta Dirección; (3) **Filtro estratégico al final** de Fase III (no al inicio); (4) **Costo-beneficio divorciado** (TI responde por costo; negocio por materializar el beneficio); (5) Aprendizaje organizativo.

---

## 4. Brechas Teóricas Oficiales Aterrizadas a DVP (Lo que TP1 no escribió)

1. **Enfoque de Tavistock (Chiavenato):** Sistema técnico (`SiCC Móvil`, `ERP Vial`) fija la **eficiencia potencial**; el sistema social (cultura de campamentos/delegaciones, resistencia a dejar el papel) determina la **eficiencia real**. El subsistema gerencial optimiza ambos.
2. **Economía de la Información (Parker & Benson, Robson Fig. 7.33):** Extiende el RoI para evaluar `ERP`/`GeoVial` sumando 5 factores positivos (*adecuación estratégica, ventaja competitiva, apoyo a management, reacción competitiva, arquitectura estratégica SI*) y restando 4 negativos (*riesgo organizacional, incertidumbre de decisión, incertidumbre técnica, riesgo de infraestructura*).
3. **Rol de la IA en un Plan de SI/TI (`Aclaraciones` U.I):** Si se suman asistentes de IA en DVP: (1) motor de transformación (**E3**), (2) entra como **Alto Potencial** (I+D), (3) dispara la **Incertidumbre técnica** (Parker & Benson → justificar por innovación), (4) **nunca por moda tecnológica** (solo ante necesidad estratégica real).
4. **Matiz software en Andreu 5.4 (`Cuestionario P4` vs. Apunte):** P4 menciona *"herramientas tipo CASE"*, pero Andreu 5.4 **desaconseja CASE** (para programar) y recomienda **diccionarios de datos, catálogos y matrices**.

---

## 5. Mini-Batería *"¿Y si...?"*

1. **¿Y si cambia el gobernador/Directorio a los 4 años y prioriza obras urbanas (`Vialidad Urbana`, omitida en TP1)?**  
   Se reejecuta el filtro estratégico de Fase III sobre la Matriz de Necesidades incorporando la Dirección faltante: **racionalidad política** redefine prioridades del negocio (Estrategia SI), pero la arquitectura de datos común (SI Básico) resiste sin rehacerse de cero.
2. **¿Y si recortan el presupuesto TI de la DVP en un 30% durante el 1.er año?**  
   Aplico la fórmula de prioridades de **Edwards** ($\text{Beneficios ajustados por riesgo} / \text{Recursos limitados}$): como el presupuesto del Estado exige mostrar retorno rápido (amenaza FODA), priorizo *quick-wins* de **Valor Operacional / E1** (`SiCC Móvil` y APIs logísticas) y escalo el `ERP Vial` por **Prototipo Modular**, evitando que `GeoVial` absorba todo el presupuesto sin datos operativos integrados.
3. **¿Y si `GeoVial` demuestra valor en el Hito 1 y todas las direcciones pasan a usarlo diariamente para decidir obras?**  
   **Migra** en la cartera de **McFarlan/Edwards** de *Alto Potencial* → *Estratégico* (y luego a *Clave para Operaciones*), obligando a cambiar la estrategia genérica de **Hilo Conductor** a **Planificación Centralizada** (y luego **Monopolio** con SLA rígido y capacidad ociosa).
4. **¿Y si tenés que elegir la estrategia de conversión técnica para migrar de `Consorcio` y planillas al `ERP Vial`?**  
   Por **enfoque de contingencia (Kendall & Kendall)**, aplico **Prototipo Modular** (primero Construcciones, luego Consorcios) combinado con **Conversión Paralela** acotada al primer cierre de certificaciones (por riesgo legal/financiero bajo Ley 4.787), descartando conversión directa.
5. **¿Y si la cátedra pregunta quién responde si el `ERP Vial` se construye en plazo pero nadie lo usa en Construcciones?**  
   Por el **análisis costo-beneficio divorciado (Andreu Regla #4)**, Informática cumplió con el **coste/plazo técnico**, pero la responsabilidad de explotarlo y materializar el **beneficio** recae en el **directivo de negocio** (Construcciones/Comité) y en gestionar la **eficiencia real** del sistema social (Tavistock).
