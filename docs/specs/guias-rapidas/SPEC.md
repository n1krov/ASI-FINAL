# SPEC — Guías Rápidas de Defensa y Blindaje Crítico (`guias-rapidas`)

> **Tipo:** Especificación SDD (Fase 2)  
> **Carpeta destino:** `estudio/guias-rapidas/`  
> **Trazabilidad:** Basado estrictamente en `GEMINI.md`, `docs/00-contexto-examen.md`, `docs/01-arquitectura-repo.md`, `docs/02-inventario-fuentes.md`, `docs/03-mapa-tpi-teoria.md` (`TP1-01`..`TP1-10`, `TP2-01`..`TP2-09`, `Bloque D` y `Bloque E`), `docs/04-plan-maestro.md` y los 18 archivos inmutables de `material/`.

---

## 1. Objetivo Pedagógico

Proveer **4 hojas ejecutivas de repaso ágil** (1–2 carillas densas y escaneables cada una) para preparar la defensa oral y/o escrita del examen final de **Administración de Sistemas de Información (UTN FRRe — mesa 16/12/2026)**, maximizando el aprovechamiento del tiempo previo a las pautas del 14/12 y sirviendo de hoja de repaso rápido hasta el 16/12.

Objetivos concretos:
1. **Comprensión causal (cero memoria mecánica):** Explicar *por qué* se tomó cada decisión sobre la **DVP Chaco** en TP1 y TP2, qué alternativas existían y bajo qué **autor, modelo, clasificación y fórmula exacta** de la cátedra se sostiene.
2. **Cobertura de brechas evaluables:** Incorporar de forma compacta los temas oficiales de Unidades I, III y VI ausentes o incompletos en los TPs (especialmente **Auditoría de SI/TI**, **Delito Informático**, **Chiavenato RRHH**, **Puigjaner/Molero** y **Tavistock/Racionalidad/Kendall & Kendall**).
3. **Blindaje de defensa:** Resolver explícitamente los **10 flancos débiles / contradicciones** detectados en los TPs entregados y entrenar respuestas rápidas a escenarios *"¿Y si...?"* y trampas clásicas de cátedra.

---

## 2. Inventario de Entregables y Fuentes Exactas Consumidas

| # | Archivo destino (`estudio/guias-rapidas/`) | Secciones consumidas de `docs/03-mapa-tpi-teoria.md` | Fuentes exactas de `material/` |
|---|---|---|---|
| 1 | `01-guia-bloque-a-tp1-unidad-i.md` | `TP1-01` a `TP1-10` + `Bloque D #5` | `material/TPI-Parte-1-Alineamiento/{Escenario, Trabajo Práctico - Parte 1, Explicación - Trabajo Práctico - Parte 1}.pdf` + `material/Unidad-I-Completa/{Temario, Planificación Estratégica de SI-TI, Aclaraciones - Unidad I, Cuestionario de Autoestudio - Resolución}.pdf` |
| 2 | `02-guia-bloque-b-tp2-unidad-iii.md` | `TP2-01` a `TP2-05` + `Bloque D #3–#4` | `material/TPI-Parte-2-DVP/{Diccionario de Competencias, Nuevo Organigrama, Trabajo Práctico - Parte 2, Explicación - Trabajo Práctico - Parte 2}.pdf` + `material/Unidad-III-Completa/{Temario, Subsistema de Aplicación, Cuestionario de Autoestudio - Resolución}.pdf` |
| 3 | `03-guia-bloque-c-tp2-unidad-vi.md` | `TP2-06` a `TP2-09` + `Bloque D #1–#2` | `material/TPI-Parte-2-DVP/{Trabajo Práctico - Parte 2, Explicación - Trabajo Práctico - Parte 2}.pdf` + `material/Unidad-VI-Completa/{Temario, Seguridad y Auditoría, Cuestionario de Autoestudio - Resolución}.pdf` |
| 4 | `04-blindaje-flancos-y-trampas.md` | `Bloque E (Top 10 Flancos)` + alertas transversales | `docs/02-inventario-fuentes.md`, `docs/03-mapa-tpi-teoria.md`, Cuestionarios resueltos U.I/U.III/U.VI, `Aclaraciones - Unidad I.pdf`, `Explicación TP1/TP2` y `material/MAIN-TEORIA_Flashcards.html` (solo contraste de desfases) |

---

## 3. Estructura Obligatoria de los Entregables

### 3.1. Plantilla obligatoria para las guías de bloque (`01`, `02`, `03`)
1. **Cabecera de trazabilidad y autores oficiales permitidos:** Lista explícita de archivos fuente y autores válidos del bloque (recordando qué autores NO pertenecen a la cátedra).
2. **Hilo conductor causal DVP (6–10 líneas):** Relato lógico continuo de cómo la problemática de la DVP conduce a las decisiones del bloque bajo la teoría oficial.
3. **Matriz sintética Decisión DVP ↔ Teoría oficial:** Tabla compacta con decisiones reales del TP, autor exacto, clasificación, fórmulas y marcas de alerta donde haya fricción teórica.
4. **Cuadros comparativos y fórmulas clave:** Comparaciones obligatorias de cátedra y ecuaciones exactas listas para responder sin dudar.
5. **Brechas teóricas oficiales aterrizadas a DVP:** Síntesis directa de los temas del programa que el TP omitió o cubrió parcialmente, explicados sobre sistemas/puestos reales de la DVP.
6. **Mini-batería *"¿Y si...?"* (4–5 escenarios):** Pregunta de cambio de escenario o defensa + respuesta causal directa en 2–3 líneas.

### 3.2. Estructura obligatoria para la guía de blindaje (`04`)
1. **Cabecera de trazabilidad.**
2. **Top 10 Flancos Críticos de TP1 y TP2:** Tabla/fichas en 3 partes (*Qué dice el TP y pág.* → *Qué exige la teoría oficial* → *Guion profesional de respuesta en 2–3 frases*).
3. **Reconciliación Organigrama V2 → V3 en TP2:** Mapeo 1 a 1 del Comité de Crisis (p. 30), atribuciones del Director (p. 5) y controles de GeoVial/ISO (pp. 13–26) hacia los 3 departamentos vigentes en V3 (`p. 3`).
4. **Detector Rápido de 14 Trampas Clásicas de Cátedra:** Tabla de 1 línea por trampa (*La trampa* → *Respuesta correcta y autor*).

---

## 4. Reglas de Calidad, Estilo y Exclusiones

- **Concisión real (~120–220 líneas para síntesis ejecutivas, y ~200–320 líneas en guías de bloque `02` y `03`):** Formato escaneable (tablas, viñetas cortas, negrita en términos clave). Cuando la guía requiera explicar criterios de decisión para escenarios *"¿Y si...?"*, aplicar la plantilla **Teoría sencilla en criollo → Todas las alternativas (cuándo elegir cada una + ejemplo) → Bajada a TP2 y flancos**, sin copiar párrafos literales de los PDFs.
- **Cero fuentes externas:** Prohibido citar o introducir autores, normas o modelos ausentes en `material/` (en particular, NO usar ni mencionar como marco de cátedra a Luftman, Henderson & Venkatraman, Earl, COBIT, NIST, ITIL, COSO ni TOGAF).
- **Separación explícita TP vs. Teoría Oficial:** Siempre que un entregable (`TP1` o `TP2`) contenga un error de autoría, contradicción interna o terminología propia distinta a la oficial (ej. 3 niveles vs. 0–5 de Molero; políticas *"obligatorias"* vs. Prohibitivas/Permisivas; Cartera atribuida a Andreu vs. McFarlan/Parsons), señalarlo visualmente distinguiendo **Qué dice el TP** vs. **Qué exige la teoría oficial**.
- **Inmutabilidad de `material/`:** Ninguna acción modifica ni renombra archivos de `material/`.

---

## 5. Criterios de Verificación (*Definition of Done*)

La Fase 2 se considera verificada cuando se cumplen todos los puntos:
1. Los 4 archivos existen en `estudio/guias-rapidas/` siguiendo exactamente la plantilla de la Sección 3 y dentro del rango ágil de extensión (`~120–220 líneas`, o `~200–320 líneas` cuando incluyan desglose completo de alternativas para defensa oral *"¿Y si...?"*).
2. Todos los autores, clasificaciones, fórmulas y nombres de sistemas/puestos de la DVP coinciden exactamente con `docs/02-inventario-fuentes.md` y `docs/03-mapa-tpi-teoria.md`.
3. `git diff --name-only material/` no devuelve ningún cambio.
4. La búsqueda de términos externos prohibidos (`Luftman|Venkatraman|COBIT|NIST|ITIL|COSO|TOGAF`) en `docs/specs/guias-rapidas/` y `estudio/guias-rapidas/` devuelve 0 coincidencias.
5. Los **10 flancos críticos** y las **14 trampas** quedan explícitamente cubiertos y `docs/STATUS.md` + `docs/04-plan-maestro.md` reflejan el estado real antes del commit en `master` (sin `git push`).
