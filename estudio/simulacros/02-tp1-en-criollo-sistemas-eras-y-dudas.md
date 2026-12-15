# TP1 en Criollo — Entender las "E", los Hitos y Qué Hace Cada Sistema

> **Trazabilidad:** Basado estrictamente en `material/TPI-Parte-1-Alineamiento/{Escenario.pdf, Trabajo Práctico - Parte 1.pdf}` (`pp. 10–25`), `docs/03-mapa-tpi-teoria.md` (`TP1-05`..`TP1-10`), `estudio/apuntes/01-apunte-bloque-a-unidad-i-tp1.md` y `estudio/simulacros/01-defensa-oral-beneficios-inversiones-cartera-y-dvp.md`.

---

## 0. Las 4 Bases para Entender Todo (Sin Memorizar Nada)

### ¿Qué es la **"E"** (`E1`, `E2`, `E3`) y por qué se pone en los Beneficios?
La **"E"** viene de **Era de la Información** (autores **Tapscott & Caston / Remenyi**, cruzados con los Beneficios Genéricos de **Silk** en Robson Cap. 7). Cada sistema aporta un tipo distinto de beneficio según *qué transforma*:
- **E1 = Era 1 (Automatizar) → Beneficio: Eficiencia.** Hace *más rápido o más barato* algo que la DVP ya hace (reemplaza papel o horas manuales). **Mira hacia adentro** y se justifica con números duros (pesos/dólares u horas ahorradas).
- **E2 = Era 2 (Informar) → Beneficio: Efectividad.** Da información a jefes y directores para **decidir mejor**, coordinar áreas distintas o sacarle más jugo a los activos (**RoA = Rendimiento sobre los Activos**, ej. tener máquinas viales más horas andando en ruta y menos tiempo paradas en taller). **Mira hacia adentro** y su justificación es *blanda* (calidad de decisión).
- **E3 = Era 3 (Transformar) → Beneficio: Avance Estratégico / Competitividad.** Cambia cómo la DVP se relaciona **hacia afuera** (con ciudadanos, conductores y empresas contratistas). Como en un ente público no hay ganancia comercial, el beneficio es impacto social/institucional a largo plazo (se justifica como *"acto de fe"*).

### ¿Qué es la **"Regla 1 a 1"**?
Robson explica que en la realidad las 3 Eras y los 3 niveles forman una matriz 3×3 (un sistema puede dar un poquito de todo). Pero **para resolver casos de examen la cátedra aplica una correspondencia directa 1 a 1**:
- **Operacional** $\leftrightarrow$ **Eficiencia** $\leftrightarrow$ **E1**
- **Táctico** $\leftrightarrow$ **Efectividad** $\leftrightarrow$ **E2**
- **Estratégico** $\leftrightarrow$ **Avance Estratégico** $\leftrightarrow$ **E3**
*(Por eso después verás "tensiones" cuando `DVP-BI` o `Legajo` están en un cuadrante de cartera pero con otra `E` de beneficio: la Regla 1 a 1 es una guía simplificada, no una cárcel).*

### ¿Qué son los **"Hitos"** y dónde están en TP1?
En **Fase 4 (`TP1` pp. 24–25)**, como no podés construir los 8 proyectos el día 1 con 1 Analista + 1 Programador, el Plan divide el arranque en **4 entregas concretas con fechas (Hitos)**:
- **Hito 1 (Mes 1 al 4):** lanzar el mapa base `GeoVial`.
- **Hito 2 (Mes 5 al 10):** lanzar el módulo de Obras y Certificaciones del `ERP Vial`.
- **Hito 3 (Mes 11 al 12):** conectar el `ERP Vial` con `GeoVial` y prender los tableros de `DVP-BI`.
- **Hito 4 (Mes 13 al 18):** sumar el módulo de **Consorcios Camineros** (reemplazando al viejo `Consorcio` sin código fuente) y capacitar a las **5 Delegaciones Zonales**.
*(Los otros 5 proyectos —`SiCC Móvil`, APIs logísticas, `Legajo Digital`, `LabVial` y `LexDoctor`— quedaron fuera de este cronograma inicial de Año 1).*

### Mini-glosario rápido de términos del caso DVP
- **Fondo Provincial de Vialidad:** es la caja/presupuesto principal que administra la DVP (por Ley 4.787) para pagar obras, rutas, maquinaria y consorcios. **"Transparentar el Fondo Vial"** significa que los directores y los órganos de control (Contaduría, Tribunal de Cuentas, ciudadanía) puedan ver en tiempo real cuánta plata entró, en qué obra se gastó y si el avance físico coincide con lo pagado.
- **Certificado de obra:** es la "factura técnica aprobada" que emite cada mes la DVP verificando cuántos km o metros de ruta construyó una empresa contratista, para autorizar que Tesorería le pague.
- **Intereses por mora:** si la DVP tarda 45 días en revisar papeles y aprobar ese certificado de obra, se vence el plazo legal de pago y la DVP tiene que pagarle **multas/intereses** extra al contratista por pagar tarde.
- **Paquete estándar:** un software ya hecho que se vende en el mercado (como comprar Excel o LexDoctor), en vez de programarlo desde cero.
- **SI Básico vs. Circunscripto (Cadena de Valor):** **SI Básico** = columna vertebral que usa toda la DVP; **Circunscripto** = sistema específico de un área puntual.

---

## 1. Los 9 Sistemas Explicados Uno por Uno (Tus Preguntas Respondidas)

### 1. `DVP-BI` *(DW + Tableros)*
- **¿Qué es DW y Tableros?** **DW (Data Warehouse)** es un gran almacén central que junta y ordena datos históricos de todos los sistemas; los **Tableros (Dashboards)** son las pantallas con gráficos/indicadores (plata gastada, avance de obras, alertas) que miran los directores sin pedirle listados a nadie.
- **¿Por qué es E2 (Efectividad) y Estratégico a la vez?** Como herramienta es un **DSS (Sistema de Apoyo a la Decisión)** para mandos medios/directores: no ahorra papeles directamente (no es E1), sino que hace que **decidan mejor y corrijan desvíos del Fondo Vial a tiempo** → **E2 (Efectividad)**. En Cartera (McFarlan) y en Inversión (Robson) se lo puso como **Estratégico** porque sin él el Directorio sigue ciego para cumplir su FCE de transparencia del Fondo Vial. *(En el oral decís eso: que es Estratégico por el FCE, aunque como DSS dé beneficio E2, recordando que Robson aclara que en la práctica es una matriz 3×3 y no 1 a 1 rígida).*

### 2. `GeoVial` *(SIG DVP)*
- **¿Qué hace y qué es Hito 1?** Es un Sistema de Información Geográfica (mapa interactivo de todas las rutas y puentes del Chaco cruzado con accidentes e inventario vial). Arranca en el **Hito 1 (Mes 1–4)** con una primera versión acotada del mapa base (por eso es **Alto Potencial / Hilo Conductor**: prototipo controlado de I+D para probar si funciona antes de escalar).
- **¿Por qué E3 mira "hacia afuera"?** Porque cambia cómo la DVP impacta en la sociedad: deja de tapar baches por intuición/presión y planifica rutas según **dónde ocurren más siniestros viales**, salvando vidas y conectando localidades.
- **¿Qué es eso de "faltó sumar denuncias ciudadanas en TI"?** En `Escenario.pdf` (p. 1), el Ing. Viola pidió que el mapa permita a cualquier **ciudadano sacar foto/video y denunciar un bache o puente roto**. TP1 anotó la idea en la necesidad del área, pero cuando escribió la columna *Estrategia de TI (el CÓMO)* de `GeoVial` (p. 16), **se olvidó de incluir el portal/app de denuncias ciudadanas**. *(Si te lo preguntan: lo reconocés y decís que se suma como módulo web/móvil en una segunda iteración).*

### 3. `ERP Vial` *(In-House)*
- **¿Qué hace y dónde están sus hitos?** Es el sistema central programado internamente (*In-House*, sin depender de terceros) que maneja el corazón de Vialidad: **Obras, Certificaciones (Hito 2, Mes 5–10)**, conexión con mapa/BI **(Hito 3, Mes 11–12)** y **Consorcios Camineros + 5 Delegaciones (Hito 4, Mes 13–18)**. Es **Estratégico** porque sostiene la misión central (Ley 4.787) y nos da soberanía sobre el código (el viejo `Consorcio` era tercerizado y no entregaba código fuente).
- **¿Por qué aparece con E1 + E2 + E3?** Porque toca los 3 niveles:
  - **E1 ($35k mora):** al automatizar el control evita errores de liquidación y evita pagar **USD 35.000/año** estimados en **intereses por mora** *(cifra ilustrativa de TP1 p. 20)*.
  - **E2 (45→12 días):** baja el trámite de certificación de **45 a 12 días** conectando a 3 direcciones distintas (Construcciones + Contaduría + Tesorería). **Ojo — trampa de cátedra:** TP1 lo puso en E1, pero en teoría (*Unidad I* 6.2.3) coordinar áreas para obtener antes el resultado es **vinculación/aceleración del valor (Parker) → E2 (Efectividad)**, no simple eficiencia de una tarea aislada.
  - **E3 (transparenta contratistas):** al tener datos científicos propios de avance, costos y ensayos, la DVP **rompe la asimetría de información con las empresas contratistas privadas** (antes la empresa sabía más del costo/avance que Vialidad; ahora el Estado controla y audita hacia afuera).

### 4. `SiCC Móvil` *(Sistema de Control de Combustible)*
- **¿Qué hace y qué tiene que ver el combustible?** Hoy en los campamentos y Sede Central cargan gasoil/nafta a las máquinas anotando vales en **planillas de papel** (lento, errores, riesgo de robo/fugas de combustible que es uno de los mayores gastos de Vialidad). `SiCC Móvil` pasa esa carga a una app/tablet en el lugar, validando vehículo y chofer en el acto.
- **¿Por qué E1 y qué significa `$18k papel, -45% t`?** Porque reemplaza papel y digitación manual en una tarea que ya existe (**E1 — Eficiencia**). En `TP1` p. 20 estimaron ahorrar **USD 18.000/año** en papelería/impresión y **reducir un 45% el tiempo** de carga/procesamiento (liberando **120 horas-mes** del personal). *(Aclaración clave de defensa: esos montos no estaban en `Escenario.pdf`, son supuestos ilustrativos).*

### 5. `APIs Logísticas` *(`TallerDLM`, `StockDVP`, `OrdenesDVP`)*
- **¿Qué es cada uno de los 3 sistemas?** Son **3 sistemas viejos aislados** que ya existen en la DVP (`TP1` p. 10): **`TallerDLM`** anota qué arreglos piden los mecánicos; **`StockDVP`** anota qué repuestos/cubiertas/aceites entran y salen del depósito; **`OrdenesDVP`** hace órdenes de compra contra el presupuesto. Como no se hablan entre sí, hoy nadie sabe rápido cuánto cuesta mantener cada máquina ni si hay repuestos de sobra. Las **APIs** son los "enchufes" de software que los conectan (**Inversión de Infraestructura**: no dan plata solas, habilitan que otros sistemas se comuniquen).
- **¿Qué significa `-40% ciclo`, `$25k stock` y `RoA en flota`?**
  - **E1 (`-40% ciclo`, `$25k stock`):** baja un **40%** el tiempo desde que el taller pide un repuesto hasta que llega del depósito; al saber qué hay en stock, reduce un **15%** el stock quieto al pedo, evitando inmovilizar **USD 25.000/año** *(supuestos de TP1 p. 20)*.
  - **E2 (`RoA en flota`):** al juntar los 3 sistemas, los jefes ven qué máquinas viven rotas y las reparan a tiempo: las máquinas pasan **más horas trabajando en ruta**, subiendo el **Rendimiento sobre los Activos físicos (RoA)** → **E2**.

### 6. `Legajo Digital Único` *(`RRHH` + `Calificaciones` + `Viaticar` + `RopasDVP`)*
- **¿Qué integra?** Junta 4 sistemas actuales de personal: `RRHH` (cargos, faltas, licencias), `Calificaciones` (notas de desempeño para ascensos), `Viaticar` (viáticos) y `RopasDVP` (indumentaria de trabajo) para ver el legajo 360° de cada empleado.
- **¿Por qué es *De Apoyo* y *Recurso Escaso*?** Porque administrar legajos internos ordena la casa administrativa, pero **no es el corazón vial** (no construye rutas ni controla el Fondo Vial). Por eso Parsons le aplica **Recurso Escaso**: invertir lo justo y necesario, priorizando la plata para `ERP Vial` y `GeoVial`.
- **¿Por qué figura en E2 si su inversión es Valor Operacional?** Porque TP1 (p. 20) argumentó que tener evaluaciones y antecedentes integrados ayuda a los jefes a **decidir ascensos por mérito** (mejor decisión táctica = **E2**), aunque técnicamente ordena rutinas operativas de RRHH (**Valor Operacional**). Si la profe lo marca, decís que es una tensión menor aceptable porque los sistemas de apoyo primero ordenan operación (E1/Operacional) pero habilitan información táctica de RRHH (E2).

### 7. `LabVial` *(Suelos y Materiales)*
- **¿Qué hace y por qué es circunscripto?** Registra los ensayos físicos, químicos y de laboratorio que se hacen sobre asfalto, hormigón y suelos de cada obra (hoy sueltos en cuadernos o PDFs). Es **circunscripto** porque su detalle técnico lo usa únicamente la Dirección de Tecnología Vial, aunque tiene un **vínculo** vital con `ERP Vial`: si el laboratorio dice que el asfalto no dio la resistencia, el ERP frena el certificado de obra.
- **¿Qué significa `-8% bacheo` y qué tiene que ver con los certificados de obra?** Cuando una ruta nueva se rompe al año, si la DVP tiene guardado el ensayo auditable de `LabVial`, **obliga a la empresa contratista a hacerse cargo por garantía** en vez de pagar Vialidad el bacheo de su bolsillo. TP1 p. 20 estima evitar así un **8%** del presupuesto de bacheo prematuro (**E1 — evitación de costos**).

### 8. `LexDoctor` *(Asuntos Jurídicos)*
- **¿Qué hace y qué significa "paquete estándar" y "retenerlo"?** Es un **software comercial muy conocido en Argentina** que ya usan los abogados de Vialidad para controlar expedientes judiciales, expropiaciones, amparos y vencimientos legales. **"Retener el paquete estándar"** significa: *no perdamos programadores haciendo un sistema legal propio*; simplemente **renovamos la licencia de lo que ya funciona**, gastando el mínimo (**Recurso Escaso / De Apoyo**) porque perder un juicio por un plazo vencido sería catastrófico (**Inversión Umbral**).
- **Si TP1 no detalló su beneficio, ¿sería E1?** **Sí, E1 (Eficiencia)** por automatizar escritos/cálculos de intereses y evitar pérdidas legales por errores/plazos (más su rol protector **Umbral**).

### 9. `GesTaller` *(Mantenimiento del Parque Automotor)*
- **¿Qué hace y sigue estando?** Registra los arreglos y controles mecánicos de los vehículos de la DVP y de **otros ministerios/reparticiones de la provincia**. **Sí, sigue estando** en la Cartera Futura (**Clave para las Operaciones / Monopolio**, `TP1` p. 22), porque la DVP no puede parar el mantenimiento de sus camiones y máquinas.
- **¿Qué pasó en TP1 y cómo lo clasificás en el oral?** Es un flanco del TP1: en Fase 2 (p. 14) lo pusieron como *Estratégica* (por tener alcance a otros ministerios) y luego en Fase 3 (p. 22) lo bajaron a *Clave para las Operaciones*, **olvidándose de definirle Estrategia SI/TI, Beneficio y Tipo de Inversión (Robson)**. En el oral lo completás vos sin dudar: **Cartera = Clave (Monopolio)** | **Inversión = Valor Operacional** | **Beneficio = E1 (Eficiencia operativa de flota)** *(con potencial E2 si entrega reportes estadísticos interministeriales de disponibilidad de flota)*.

---

## 2. Regla Mental de 10 Segundos para No Dudar Nunca en el Oral

Cuando la profe te nombre cualquier sistema (conocido o inventado en el momento) y te pregunte *"¿Qué beneficio es?"*, hacete estas 3 preguntas en orden:
1. **¿Ahorra tiempo operativo, papel o plata en una tarea que ya hacemos?** → **E1 (Eficiencia)**.
2. **¿Da tableros/reportes para que un jefe decida mejor, coordina áreas distintas o hace rendir más un activo (RoA)?** → **E2 (Efectividad)**.
3. **¿Cambia cómo nos ve la ciudadanía o cómo negociamos/controlamos hacia afuera (contratistas, seguridad vial)?** → **E3 (Avance Estratégico)**.
