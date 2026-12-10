# SPEC — Apuntes Explicativos de Teoría + TPI (`apuntes`)

> **Tipo:** Especificación SDD (Fase 3)  
> **Carpeta destino:** `estudio/apuntes/`  
> **Trazabilidad:** Basado estrictamente en `GEMINI.md`, `docs/00-contexto-examen.md`, `docs/01-arquitectura-repo.md`, `docs/02-inventario-fuentes.md`, `docs/03-mapa-tpi-teoria.md` (`TP1-01`..`TP1-10`, `TP2-01`..`TP2-09`, `Bloque D` y `Bloque E`), `docs/04-plan-maestro.md` y los 18 archivos inmutables de `material/`.

---

## 1. Objetivo Pedagógico (Diferencia frente a `guias-rapidas/`)

Mientras las hojas de `estudio/guias-rapidas/` (Fase 2) son resúmenes ejecutivos densos para repasar rápido *cuando ya se domina la materia*, los archivos de `estudio/apuntes/` (Fase 3) son **apuntes explicativos autocontenidos en prosa clara** pensados para **aprender y entender desde cero** cada concepto teórico oficial y ver con nitidez cómo fundamenta, completa o corrige las decisiones tomadas en **TP1** y **TP2** sobre la **Dirección de Vialidad Provincial del Chaco (DVP)**.

Objetivos concretos:
1. **Entender la teoría antes de aplicarla:** Nunca asumir que el lector ya recuerda qué significa una sigla o modelo (por ejemplo, explicar primero qué es **RUO**, qué problema resuelve, para qué sirve y cómo funciona antes de bajarlo al organigrama de la DVP).
2. **Fundamentación causal del TPI:** Mostrar explícitamente el puente entre cada modelo/autor de cátedra y las decisiones reales de TP1 y TP2, explicando qué alternativas existían y por qué se eligió (o debió elegirse) cada camino.
3. **Cobertura integral de brechas y blindaje:** Incorporar en profundidad los bloques teóricos evaluables ausentes o parciales en los TPs (**Auditoría de SI/TI**, **Delito Informático**, **Chiavenato RRHH**, **Puigjaner/Molero**, **Tavistock**, **Racionalidades**, **Economía de la Información**, **Regla de Keen**, **Kendall & Kendall**), señalando sin rodeos las inconsistencias internas de los entregables para saber defenderlas en mesa examinadora.

---

## 2. Inventario de Entregables y Fuentes Exactas Consumidas

| # | Archivo destino (`estudio/apuntes/`) | Secciones consumidas de `docs/03-mapa-tpi-teoria.md` | Fuentes exactas de `material/` |
|---:|---|---|---|
| 1 | `01-apunte-bloque-a-unidad-i-tp1.md` | `TP1-01`..`TP1-10` + `Bloque D #5` + flancos TP1 de `Bloque E` | `material/Unidad-I-Completa/{Unidad I - Temario, Unidad I - Planificación Estratégica de SI-TI, Aclaraciones - Unidad I, Unidad I - Cuestionario de Autoestudio - Resolución}.pdf` + `material/TPI-Parte-1-Alineamiento/{Escenario, Trabajo Práctico - Parte 1, Explicación - Trabajo Práctico - Parte 1}.pdf` |
| 2 | `02-apunte-bloque-b-unidad-iii-tp2.md` | `TP2-01`..`TP2-05` + `Bloque D #3–#4` + flancos TP2 Sec. 1–2 de `Bloque E` | `material/Unidad-III-Completa/{Unidad III - Temario, Unidad III - Subsistema de Aplicación, Unidad III - Cuestionario de Autoestudio - Resolución}.pdf` + `material/TPI-Parte-2-DVP/{Diccionario de Competencias, Nuevo Organigrama, Trabajo Práctico - Parte 2, Explicación - Trabajo Práctico - Parte 2}.pdf` |
| 3 | `03-apunte-bloque-c-unidad-vi-tp2.md` | `TP2-06`..`TP2-09` + `Bloque D #1–#2` + flancos TP2 Sec. 3 y Auditoría de `Bloque E` | `material/Unidad-VI-Completa/{Unidad VI - Temario, Unidad VI - Seguridad y Auditoría, Unidad VI - Cuestionario de Autoestudio - Resolución}.pdf` + `material/TPI-Parte-2-DVP/{Trabajo Práctico - Parte 2, Explicación - Trabajo Práctico - Parte 2}.pdf` |

---

## 3. Plantilla Didáctica Obligatoria por Tema (Patrón de 5 Pasos)

Cada gran bloque o tema dentro de un apunte debe redactarse en **prosa explicativa clara** siguiendo de forma explícita o integrada esta secuencia de 5 pasos:

1. **¿Qué es? (Definición y autor exacto):** Qué significa el concepto, modelo o herramienta, quién es el autor según el programa oficial y en qué nivel/unidad se ubica.
2. **¿Por qué existe y para qué se usa?:** Qué problema organizacional o de SI/TI viene a resolver y qué pasa en la organización si se ignora o se hace mal.
3. **¿Cómo funciona?:** Explicación paso a paso de sus componentes, etapas, clasificaciones, criterios, variables o fórmulas. *(Las tablas comparativas y listas sirven como síntesis visual **después** de la explicación en prosa, nunca como reemplazo de ella).*
4. **Cómo fundamenta, completa o corrige el TP de la DVP:** Bajar el concepto a sistemas, áreas, cargos, métricas y páginas concretas de **TP1** / **TP2**, separando con claridad:
   - **Qué fundamenta del TP:** Decisiones válidas del caso DVP y por qué se sostienen bajo la teoría oficial.
   - **Brecha / Corrección de defensa:** Aspectos omitidos por el TP, errores de autoría, contradicciones internas o terminología distinta a la de cátedra.
5. **Para defender en examen (*"¿Y si...?"* / Trampa clave):** 1–2 casos cortos de cambio de escenario o advertencias sobre trampas típicas de la cátedra para saber responder con criterio en oral o escrito.

---

## 4. Reglas de Calidad, Extensión y Exclusiones

- **Extensión objetivo:** Entre **350 y 550 líneas** por bloque (extensión suficiente para explicar cada concepto con claridad real y ejemplos de la DVP, pero acotada para poder leerse en 30–45 minutos por bloque).
- **Claridad pedagógica (cero memoria mecánica):** Prosa directa, conectada causalmente, sin copiar párrafos crudos de los PDFs ni resumir con siglas sueltas sin explicarlas.
- **Trazabilidad obligatoria:** Cada archivo debe abrir con una cabecera indicando los documentos exactos de `material/` y `docs/03-mapa-tpi-teoria.md` que consume, más la lista de autores oficiales permitidos en la unidad.
- **Cero fuentes externas:** Prohibido introducir autores, normas o marcos ajenos a `material/` (en particular, **NO** usar ni citar como marco de cátedra a Luftman, Henderson & Venkatraman, Earl, COBIT, NIST, ITIL, COSO ni TOGAF).
- **Separación explícita TP vs. Teoría Oficial:** Siempre que TP1 o TP2 presenten desvíos (autoría atribuida a Andreu en vez de McFarlan/Parsons, doble organigrama V2 vs. V3, niveles 3 vs. 0–5 de Molero, políticas *"obligatorias"*, etc.), dejar explícito qué dice el TP y qué exige la teoría oficial.
- **Inmutabilidad de `material/`:** Ninguna tarea modifica, renombra ni borra archivos dentro de `material/`.

---

## 5. Criterios de Verificación (*Definition of Done*)

Cada entregable de Fase 3 se considera verificado cuando cumple todos los puntos:
1. El archivo existe en `estudio/apuntes/` con cabecera de trazabilidad y desarrolla todos los temas del bloque siguiendo el patrón didáctico de 5 pasos en prosa explicativa clara (extensión ~350–550 líneas).
2. Todos los autores, clasificaciones, etapas, fórmulas y nombres de sistemas/áreas/páginas de la DVP coinciden exactamente con `docs/02-inventario-fuentes.md`, `docs/03-mapa-tpi-teoria.md` y los PDFs oficiales de `material/`.
3. `git diff --name-only material/` no devuelve ningún cambio.
4. La búsqueda de términos externos prohibidos (`Luftman|Venkatraman|COBIT|NIST|ITIL|COSO|TOGAF`) en `docs/specs/apuntes/` y `estudio/apuntes/` devuelve 0 coincidencias.
5. `docs/STATUS.md` y `docs/04-plan-maestro.md` reflejan el estado actualizado antes de cada commit en `master` (sin `git push`).
