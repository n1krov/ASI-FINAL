# Guía Rápida 05 — Provisión (RRHH + SI/TI) y Seguimiento (RRHH + SW/HW)

> **Trazabilidad:** Basado estrictamente en `docs/specs/simulacros/SPEC.md`, `docs/00-contexto-examen.md` (pautas 14/12), `docs/02-inventario-fuentes.md` (`#18`, `#19`), `Apunte - Provisión, Seguimiento y Auditoría.html` (Partes 1 y 2), `material/MAIN-TEORIA_Flashcards.html` (U2 y U5) y `material/TPI-Parte-1-Alineamiento/Escenario.pdf` + `Trabajo Práctico - Parte 2.pdf`.  
> **Nota de nomenclatura:** En el apunte HTML aparece invertida la numeración (`U4`=Provisión, `U2`=Seguimiento) respecto a las flashcards tradicionales (`U2`=Provisión, `U5`=Seguimiento). En el oral referirse siempre por **nombre funcional**: *Provisión* y *Seguimiento*.

---

## 1. Subsistema de Provisión de RRHH (Puerta de Entrada)

- **Concepto y gobierno:** Conjunto de procesos (Reclutamiento y Selección) y técnicas para incorporar las personas necesarias. **Insumo principal:** Planificación Estratégica de SI/TI + **DyAC**. **Responsabilidad de línea** del jefe del área (decide) + **función de staff** de RRHH (define medios, evalúa y recomienda). Busca pasar de un enfoque tradicional (reactivo, corto plazo, cubrir puestos) a uno **estratégico** (proactivo, largo plazo, talento alineado).
- **Mercado Laboral (ML = empleos ofrecidos) vs. Mercado de RRHH (MRH = personas aptas):** Espejos inversos (*si hay muchos empleos, hay pocos candidatos disponibles*). En MRH: *aplicado* (trabajando) vs. *disponible* (desempleados); *candidatos reales* (buscan) vs. *potenciales* (no buscan).
  - **ML Oferta > Demanda** *(muchos empleos, pocos candidatos, típico en TIC senior)*: beneficia al candidato; la empresa invierte más en reclutamiento, flexibiliza selección, sube salarios/beneficios y capacita más.
  - **ML Oferta < Demanda** *(pocos empleos, muchos candidatos)*: beneficia a la empresa; selección más rigurosa, menores salarios y menor rotación.
- **Rotación y Ausentismo:** La rotación es un **efecto** (no causa) de factores internos/externos; se diagnostica con **entrevistas de retiro** y genera costos **Primarios** (directos: reclutamiento/selección/egreso), **Secundarios** (indirectos: pérdida productividad/horas extra) y **Terciarios** (mediano plazo: pérdida de *know-how*, imagen). El ausentismo exige diagnosticar causas antes de ajustar supervisión/políticas.
- **6 Etapas del proceso:** `1. DyAC` → `2. Investigación interna y externa` → `3. Reclutamiento` → `4. Selección` → `5. Evaluación de ingreso` → `6. Admisión e integración` *(inducción + socialización)*.
- **Reclutamiento (atracción y embudo):** `MRH → Candidatos → Filtro de requisitos → Selección`.
  - **Regla de oro:** si faltan candidatos, ampliar fuentes/medios, **NUNCA eliminar requisitos excluyentes**. En el DyAC se evitan tecnologías concretas (por obsolescencia), pero en el **anuncio SÍ pueden ir como excluyentes**, junto con cargo, tareas, requisitos excluyentes/preferentes y fecha límite.
  - **No confundir Fuente vs. Medio:** **Fuente** = *Interna* (ascenso vertical, traslado horizontal, diagonal; riesgo = **Principio de Peter**; política: a igualdad de condiciones priorizar interno), *Externa* (directa/indirecta; aporta ideas, más cara/lenta; mayor urgencia = mayor costo) o *Mixta* (Interno→Externo, Externo→Interno, o simultánea). **Medio** = canal concreto (archivos, recomendaciones, universidades, agencias, avisos).
- **Selección (comparación `DyAC ↔ Candidato`, nunca entre candidatos):** Staff aplica técnicas y recomienda; el **jefe de línea decide**.
  - **3 Modelos:** *Colocación* (1 cand. → 1 vacante, debe ser admitido) | *Selección* (varios → 1 vacante) | *Clasificación* (varios → varias vacantes, si se rechaza se reubica).
  - **5 Bases (arman la ficha profesiográfica):** DyAC, Incidentes críticos, Requerimiento de personal, Análisis en mercado, Hipótesis de trabajo.
  - **5 Técnicas (de menor a mayor costo):** (1) *Entrevista* (estandarizada total, en preguntas, dirigida, no dirigida; errores *previos*: no definir criterios o ignorar política; errores *durante*: primera impresión, inducir); (2) *Conocimiento/capacidad* (**diagnóstico actual**); (3) *Psicométricas* (aptitud = **pronóstico potencial futuro**); (4) *Personalidad* (carácter/temperamento); (5) *Simulación* (*role-playing*).
  - **Cociente de selección:** $\frac{\text{Candidatos admitidos}}{\text{Candidatos examinados}} \times 100$ *(menor % = proceso más selectivo y riguroso)*.

---

## 2. Subsistema de Provisión de SI/TI (SW, HW y Servicios)

- **Carácter sociotécnico y actores:** No es neutral; afecta diseño de cargos y rutinas. **Flujo:** `Provisión (define/opera) → Compras (cotiza/licita) → Proveedores (entregan) → Áreas usuarias (utilizan)`.
- **Pautas clave de selección:** **(1)** No elegir solo por precio inicial → mirar **TCO**; **(2)** **El SW guía la selección del HW** (el SW dura más que el HW, y **los datos duran más que ambos**); **(3)** Priorizar arquitectura, compatibilidad y flexibilidad; **(4)** **Enfoques de conversión (Abrupto, Paralelo, Por fases, Piloto)** se deciden **ANTES** de adquirir la fuente porque condicionan riesgo/costo de transición; **(5)** En sector público argentino aplica **Normas ETAP (ONTI)** (neutralidad tecnológica, transparencia y libre concurrencia en pliegos; excelente argumento para la **DVP**).
- **Provisión de SW — Continuo de 5 escalones (`1a`–`5`):** **Desarrollo** (`1a` interno TI, `1b` usuario interno, `2` contratado/freelancer, `3a/3b/3c` sistema fabricante adaptado por internos/terceros/fabricante) vs. **Adquisición** (`4` solución a medida ya lista, `5` paquete estándar masivo).
  - *Regla:* Cuanto más cerca del **núcleo estratégico** del negocio, más sentido tiene **desarrollar**; cuanto más alejado/estándar, más conviene **paquete**.
  - **Plano de Discrepancias (paquete estándar):** (1) Adaptar el paquete *(riesgo licencias/soporte; exige código fuente)*, (2) Modificar el proceso empresarial, (3) Tolerar el desajuste si es menor, (4) Agregar módulos complementarios.
  - **Políticas — Grados de libertad (Descentralizada → Centralizada):** *Libertad total* (autonomía total → silos) | *Intercambio de datos* (elige el área pero exige interoperabilidad) | *Lista* (catálogo permitido) | *Normas fijas* (paquete único obligatorio).
- **Técnica del Canal de Obtención vs. Criterios/Parámetros:**
  - **7 Criterios del canal (de la organización, NO de la solución):** Costo, Disponibilidad, Mantenimiento, Especificidad, Modificaciones, Documentación, Utilización de recursos internos. Primero descartar fuentes **posibles pero no factibles** (ej. desarrollo interno sin equipo de sistemas); luego `Peso × Puntaje`; si empata, análisis de **probabilidad × impacto de riesgo**.
  - **Trampa de examen:** *Criterio* es lo que debe cumplir la fuente/selección (*obligatorio/imprescindible*, *deseable/recomendable*, *conveniente*); *Parámetro* es un atributo medible de la solución (**cuantitativo** como TPS/GB o **cualitativo** como estética/tecnología).
- **Método de Evaluación Manual (MEM — 7 elementos):** `1. Lista de requerimientos` (**SW en Facilidades** vs. **HW en Elementos**: `Componente → Facilidad/Elemento → Característica → Sub-característica`) → `2. Tabla de ponderación` (pesos en último nivel) → `3. Cuestionario` (`O/AD/D` o `I/R/C`) → `4. Planilla comparativa` (descarta si incumple obligatorios) → `5. Planilla de evaluación` (`Calif × Valor ponderado`) → `6. Planilla de resultados` → `7. Informe final` (`Orden de Mérito` + nivel de corte). *(En **HW** el MEM se usa **siempre**; en **SW** solo si las ofertas son parejas).*
- **Provisión de HW:** 6 canales (*Fabricante, VAR, Minoristas, Supermercados, Compra por correo, Ensamble interno*). **Downsizing** (migrar a plataformas más chicas/distribuidas; ojo costos ocultos) vs. **Rightsizing** (elegir arquitectura adecuada: al alza, a la baja o híbrida centralizando datos críticos).
- **Outsourcing (D'Alessio):** Apto para actividades **no estratégicas, operativas, previsibles y estandarizadas** *(es propiedad de la **actividad**, no de la app)*. **3 tipos:** *Tiempo compartido* (alquiler capacidad/IaaS, ej. **ECOM Chaco** para DVP), *Agencia de servicios* (función completa: soporte/liquidación haberes), *Management completo (FM)*. Evaluar **5 factores** (*capacidad management, capacidad personal, posición a largo plazo, costos, generalidad requerimientos*), cuidar **riesgos RRHH** (temor, pérdida *know-how*, dependencia) y seguir **5 etapas** (`1. Factibilidad Go/No-Go → 2. Planeamiento/RFP → 3. Ejecución/shortlist → 4. Gestión SLA → 5. Evaluación/ajustes`).

| Pago de Adquisición | Duración | Propiedad | Desembolso | Costo total | Obsolescencia / Uso ideal |
|---|---|---|---|---|---|
| **Compra definitiva** | Permanente | Comprador | Alto | Menor a LP | Asume comprador / uso permanente estable |
| **Leasing simple (operativo)** | 3–5 años | Proveedor | Bajo | Medio | Proveedor / uso prolongado con recambio HW |
| **Leasing con derecho a compra** | 3–5 años | Comprador *(valor residual)* | Bajo/medio | Medio/alto | Compartida / quedarse con el equipo al final |
| **Alquiler** | Corta (meses) | Proveedor | Muy bajo | Alto | Proveedor / picos temporales o pruebas piloto |

- **RDP (Requerimiento de Propuestas — 12 secciones):** Base contractual formal previa a ofertas competitivas: `1. Resumen Ejecutivo` *(va 1.º pero se redacta al final)*, `2. Propósito`, `3. Intro/Req. Generales`, `4. Organizaciones incluidas`, `5. Descripción aplicación`, `6. Req. información`, `7. Restricciones diseño` (`O/AD/D`), `8. Régimen de trabajo` (incl. código fuente/capacitación), `9. Info requerida del oferente`, `10. Criterios de selección` (**Evaluación técnica [MEM] + financiera** con pesos relativos), `11. Info administrativa/contractual`, `12. Apéndice` (resúmenes por alternativa financiera).

---

## 3. Subsistema de Seguimiento de RRHH

- **ARH moderna y Principio Línea–Staff:** Personas como **socios proactivos**; carácter múltiple y contingencial; 5 subsistemas interdependientes (*Provisión, Aplicación, Mantenimiento, Desarrollo, Seguimiento*). Es **responsabilidad de línea** de cada jefe (el **Director de TICs / CIO tiene plena responsabilidad de línea sobre su área**) y **función de staff** de RRHH (nunca impone órdenes fuera de su dpto.).
- **Administración por Excepción (Pareto 80/20):** El gerente no pierde tiempo controlando lo que está dentro de tolerancia normal (80%); concentra su atención solo en **desvíos significativos** (20%, tanto muy positivos como muy negativos).
- **Proceso de Control (4 Etapas + 5 Criterios):** Criterios: *actividades apropiadas, oportuno, costo/beneficio favorable, objetivo/claro, aceptado por las personas*.
  1. **Establecer estándares deseados:** Patrón de rendimiento normal. **5 tipos:** *Cantidad* (5 HU/sprint), *Calidad* (90% criterios aceptación), *Tiempo* (entrega en 3 meses), *Costo* (25% presupuesto), *Productividad* (**Cantidad + Tiempo**, ej. 2 proyectos/cuatrimestre).
  2. **Seguimiento / Monitoreo:** Medir desempeño real (**APO** sin priorizar objetivos + rúbrica `100–80 Muy bueno | 80–60 Bueno | 60–40 Regular | <40 Malo`, atacando primero el peor; observación personal; reportes).
  3. **Comparación con estándares:** Define **Tolerancia** (desviación normal aceptable). **Estándar de Desempeño** = rango esperado (`Metas = Desempeño`, ej. **60% aprobar**) vs. **Umbral de Desempeño** = límite superior excepcional con recompensa (`Metas < Desempeño`, ej. **75% promocionar**).
  4. **Acción correctiva:** Actuar solo sobre desvíos significativos (*y recalibrar estándares/umbrales si se cumplen siempre o nunca*).
- **Auditoría de RRHH (función educativa, NO punitiva):** Evalúa (1) órgano central RRHH, (2) cumplimiento de jefes de línea y (3) satisfacción/moral. **5 niveles de profundidad:** `Resultados → Programas → Políticas → Filosofía → Teoría`. **Técnicas:** entrevistas directas *(incl. retiro)*, encuestas de clima y análisis documental/registros.

---

## 4. Subsistema de Seguimiento de SW y HW

- **Conceptos base:** **Carga** (demandas de usuarios en un intervalo), **Prestaciones** (funcionalidades/SLA hacia afuera), **Rendimiento** (*Puigjaner*: eficacia/eficiencia con que un SW usa el HW bajo una carga; inverso al tiempo de ejecución), **Performabilidad** (probabilidad de mantener prestaciones sobre umbral ante fallos) y **Mantenibilidad** (rapidez de recuperación tras avería).
- **Sistemas y Fases de Carga (*Puigjaner*):** *Batch* (`Turnaround` + productividad), *Transaccional* (**Tiempo Respuesta = Reacción + Ejecución + Retorno**), *Interactivo* (ciclo orden–respuesta + tiempo de reflexión). Implantación en 5 fases: `Objetivos → Caracterización carga → Instrumentación → Experimento → Validación`.
- **Magnitudes vs. Variables:**
  - *Magnitudes:* **Consumo de tiempo**, **Utilización de recursos**, **Trabajo realizado**, **Cualitativa**.
  - *Variables Externas (usuario):* Productividad, Capacidad, Tiempo de respuesta, Tiempo de reflexión. *Internas (admin):* Utilización, Solapamiento, Overhead, Factor carga/ganancia multiprogramación, Fallos de página, Swapping. *De comportamiento:* **Fiabilidad** *(⚠️ trampa de final: es magnitud de **Consumo de tiempo**, por MTBF)*, Disponibilidad, Seguridad, Performabilidad, Mantenibilidad.
- **Carga de Prueba:** 6 cualidades (*reproductibilidad, compacidad, compatibilidad, representatividad, flexibilidad, independencia del sistema*). **Real** (representativa/barata, **no reproducible**) | **Sintética** (programas reales/híbrida) | **Artificial** (*ejecutable*: kernels, mixes, benchmarks; *no ejecutable*: distribuciones estadísticas/trazas).
- **Cuellos de Botella → Tuning vs. Upgrading:** Si la demanda supera la capacidad de un componente, frena al resto (eliminar uno puede destapar otro oculto → bucle iterativo). **Orden racional:**
  1. **Tuning (Terapia de sintonización):** ajustar parámetros de SO/SW existentes (*buffers, colas, consultas*); **prioritaria y económica** *(no es una técnica de evaluación sino acción correctiva)*.
  2. **Upgrading (Terapia de reposición):** ampliar/reemplazar HW; **costosa**, exige justificarse con **Modelado (Ley de Amdahl)**.
- **3 Técnicas de Evaluación del Rendimiento:**
  1. **Monitorización (sistema real):** Monitores de **SW** (ej. `top` en Linux: *SW, por muestreo, tiempo real*; lee variables lógicas, genera *overhead*), **HW** (sondas, sin *overhead*, caros) o **Híbridos**; por **Eventos** (preciso, alto *overhead*) vs. **Muestreo**; **Tiempo real** vs. **Batch**. Cualidades: *overhead, repetibilidad, precisión, resolución*. Sirve también en Aplicación y Provisión.
  2. **Modelado — Técnicas Analíticas:** **Obligatoria cuando el HW/SW aún NO está instalado** (usa carga artificial *no ejecutable*, teoría de colas).
     - **Ley de Little** *(flujo equilibrado)*: $N_i = \lambda_i \cdot R_i = X_i \cdot R_i$ *(trabajos en estación = tasa llegada/productividad × tiempo respuesta)*.
     - **Ley de Amdahl** *(justifica upgrading)*: $A = \frac{T_{\text{orig}}}{T_{\text{mej}}} = \frac{1}{(1 - f) + \frac{f}{k}}$ donde $f$ = fracción de uso del componente y $k$ = factor de mejora local. Si $f=0 \Rightarrow A=1$; si $k \to \infty \Rightarrow A_{\text{máx}} = \frac{1}{1-f}$ (*rendimiento decreciente*: conviene optimizar solo componentes con **$f > 50\%$**).
  3. **Benchmarking:** Técnica comparativa ejecutando programas (**Benchmark** = herramienta; carga artificial *ejecutable* o sintética de aplicación; *Micro* vs. *Macro*) sobre una **Línea Base** (rendimiento actual vs. mínimo requerido). **4 pasos:** Objetivos/hipótesis → Métricas/herramienta → Pruebas controladas → Interpretar causas. **4 errores:** comparar entornos no equivalentes, distintas condiciones iniciales, datos sin contexto, ignorar caché.

---

## 5. Mini-Batería *"¿Y si...?"* (Provisión y Seguimiento sobre DVP Chaco)

1. **¿Y si deciden comprar un ERP estándar en lugar de desarrollar `ERP Vial` In-House?**  
   Aplico el **Continuo de SW** y **Canal de Obtención** (7 criterios + *MEM* si hay empate), evalúo el **Plano de Discrepancias** (adaptar paquete exigiendo código fuente vs. adaptar circuitos de Ley 4.787), redacto un **RDP** bajo **Normas ETAP (ONTI)** y fijo grado de libertad **Normas Fijas / Lista** para evitar nuevos silos.
2. **¿Y si en el llamado externo para el `Director de TICs` se presentan muy pocos candidatos?**  
   Por **ML (Oferta > Demanda)** y el **Embudo de Reclutamiento**, amplío fuentes/medios (universidades, recomendaciones, reclutamiento **Mixto**) pero **NUNCA bajo los requisitos excluyentes** del perfil; luego aplico **Selección en múltiples etapas** (entrevista + simulación/BEI) donde RRHH recomienda y el Administrador General decide.
3. **¿Y si el `ERP Vial` tarda el doble los días 25–30 y un jefe pide comprar ya más RAM y CPU en ECOM?**  
   Primero mido con **Monitorización** (variables internas/externas) para ubicar el **cuello de botella**, aplico **Tuning** (consultas/parámetros) por ser económico; si persiste y exige **Upgrading**, lo justifico matemáticamente con **Ley de Amdahl** (ej. si la BD usa $f=0{,}80$ del tiempo y la duplico $k=2$, $A = \frac{1}{0{,}2 + 0{,}4} = 1{,}67\times$, evaluando costo/beneficio en el SLA de ECOM).
4. **¿Y si te piden medir el desempeño futuro de la infraestructura del `ERP Vial` antes de instalarlo?**  
   Por definición de cátedra, al haber elementos **aún no instalados**, la técnica obligatoria es **Modelado (Técnicas Analíticas)** con carga artificial *no ejecutable* y **Ley de Little** ($N_i = X_i \cdot R_i$) sobre estaciones de servicio (servidor web / BD).
5. **¿Y si en el área de Desarrollo In-House todos alcanzan el Umbral de Desempeño o nadie lo alcanza?**  
   Por la **Etapa 4 del Control** y diferencia **Estándar vs. Umbral**, el problema está en la calibración de metas: hay que reajustar ambos límites para que el estándar refleje lo normal aceptable y el umbral premie realmente lo excepcional, aplicando **Administración por Excepción** (80/20).
6. **¿Y si el Director de TICs se desentiende del desempeño de su equipo diciendo «eso es tema de RRHH»?**  
   Incorrecto por **Línea vs. Staff**: el Director de TICs/CIO tiene **responsabilidad de línea** directa sobre los objetivos, disciplina y evaluación de su gente; RRHH actúa solo como **staff asesor** metodológico.
