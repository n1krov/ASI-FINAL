# 04 — Plan Maestro de Construcción (SDD) y Cronograma de Estudio (09/12 al 16/12/2026)

> **Propósito:** Definir una hoja de ruta realista, crítica y de máximo retorno para construir los materiales de `estudio/` bajo Spec-Driven Development (SDD) y estudiar de forma profunda (sin memoria mecánica) en los **6 días efectivos** disponibles antes de la mesa del **miércoles 16/12/2026**, separando claramente la etapa **pre-pautas** y la etapa **post-pautas del lunes 14/12 al mediodía**.
> **Trazabilidad:** `GEMINI.md`, `docs/00-contexto-examen.md`, `docs/02-inventario-fuentes.md` y `docs/03-mapa-tpi-teoria.md`.

---

## 1. Principios de Eficiencia (Qué SÍ y Qué NO Hacer en 6 Días)

Con solo 6 días efectivos antes del final, **el peor error sería construir herramientas lentas o extensas que no lleguen a estudiarse**. Criterios de priorización:

1. **Atacar primero el mayor riesgo de examen:** Dominar el cruce TPI ↔ Teoría oficial, blindar los **10 flancos críticos** detectados en `docs/03-mapa-tpi-teoria.md` y cubrir los **bloques teóricos ausentes en los TPs** (especialmente **Auditoría de SI/TI**, **Chiavenato RRHH** y **Molero/Puigjaner**).
2. **Entregables livianos, visuales y orientados a defensa:** Preferir guías rápidas de 1–2 hojas, apuntes concretos por bloque de decisión, diagramas de decisión (árboles *"¿Y si...?"*) y simulacros con preguntas trampa antes que textos enciclopédicos.
3. **Evolucionar `flashcards` solo sobre el núcleo evaluable (U1, U3, U6 + DVP + ¿Y si...?):** No perder tiempo rehaciendo tarjetas de U2/U4/U5 a menos que las pautas del 14/12 lo pidan explícitamente.
4. **Reserva de flexibilidad para el 14/12 al mediodía:** Todo lo construido del 10/12 al 14/12 a la mañana debe quedar **sólido y modular** para poder reenfocarse en minutos cuando lleguen las pautas oficiales.

---

## 2. Plan de Construcción por Fases (SDD)

| Fase | Entregables (Spec → Construcción) | Objetivo pedagógico principal | Estado |
|---|---|---|---|
| **Fase 1 — Fuente de la Verdad** | `docs/00` a `docs/04` + `docs/STATUS.md` | Consolidar inventario, auditoría crítica de TP1/TP2 vs. Teoría oficial (U.I, U.III, U.VI) y plan maestro. | **COMPLETADA (09/12)** |
| **Fase 2 — Guías Rápidas de Defensa y Blindaje Crítico** *(1.ª Spec)* | `docs/specs/guias-rapidas/SPEC.md` → `estudio/guias-rapidas/01..04` (3 hojas ágiles: Bloque A U.I/TP1, Bloque B U.III/TP2, Bloque C U.VI/TP2 + Hoja de Blindaje de los 10 Flancos Débiles y 14 Trampas de Cátedra) | Dar un mapa mental claro de **1–2 páginas por bloque** con decisiones, autores exactos, fórmulas, trampas de cátedra y guiones para defender los errores de los TPs. Máximo retorno inmediato para empezar a estudiar desde el día 1. | **COMPLETADA (10/12)** |
| **Fase 3 — Apuntes Focalizados de Brechas Teóricas + TPI** | `docs/specs/apuntes/SPEC.md` → `estudio/apuntes/` (3 apuntes explicativos en prosa: (1) U.I + TP1 con Tavistock/Racionalidad/Kendall & Kendall; (2) U.III + TP2 integrando Chiavenato + Alles + RUO + Molero/Puigjaner; (3) U.VI + TP2 cubriendo Seguridad + **Auditoría completa** + Delito Informático) | Cerrar con claridad los vacíos que NO están en los TPs y explicar la teoría desde cero antes de fundamentar/corregir el caso DVP. | **COMPLETADA (10/12)** |
| **Fase 4 — Diagramas Visuales de Decisión (*"¿Y si...?"*)** | `docs/specs/diagramas/SPEC.md` → `estudio/diagramas/` (4 sets / 19 diagramas Mermaid: Mapas U.I/U.III/U.VI + DVP, Andreu 4 Fases, Árbol Beneficios/Costos, Cartera/Migraciones, Kendall & Kendall, Espejo Aplicación, RUO V3, RRHH Chiavenato+Alles, Puigjaner/Molero, Riesgos/DRP, Pirámide Políticas, Delito Informático, Auditoría Lardent vs. Piattini y Mapa Maestro Transversal) | Fijar relaciones causa-efecto y permitir resolver cambios de escenario en segundos sin memorizar listas. | **COMPLETADA (10/12)** |
| **Fase 5 — Flashcards Interactivas Evolucionadas (DVP + U.I/III/VI + ¿Y si...?)** | `docs/specs/flashcards/SPEC.md` → `estudio/flashcards/` (`flashcards-data.json` con 120 tarjetas exclusivas de U1/U3/U6 + TPI DVP, `template.html`, `build.py` y `ASI-FINAL_Flashcards.html` offline con filtros por Unidad, Tipo Teoría/TPI, Nivel, Solo repasar y Export/Import JSON) | Entrenamiento activo rápido (desktop y móvil) para autoevaluarse y detectar en minutos qué conceptos todavía flaquean. | **COMPLETADA (10/12)** |
| **Fase 6 — Simulacros de Defensa y Adaptación a Pautas del 14/12** | Actualización de `docs/00` + `docs/specs/simulacros/` → `estudio/simulacros/` (batería de preguntas orales/escritas, casos *"¿Y si...?"* sobre DVP y respuesta exacta a las pautas del 14/12) | Practicar la defensa en condiciones reales de examen y alinear 100% la estrategia final a las pautas oficiales de la cátedra. | Pendiente (Post-14/12) |

---

## 3. Cronograma Realista de Estudio y Construcción (09/12 al 16/12/2026)

### ETAPA 1 — Pre-Pautas (Construcción sólida + Dominio del núcleo TPI ↔ Teoría)

| Día | Foco de Construcción (Agente + Usuario) | Foco de Estudio del Estudiante (Cero memoria) | Meta verificable del día |
|---|---|---|---|
| **Mié 09/12 (noche)** | **Fase 1 cerrada:** Fuente de verdad (`docs/00`–`04`, `STATUS.md`) y diagnóstico crítico de ambos TPs. | Leer el diagnóstico crítico y confirmar la primera spec a atacar. | Repositorio y mapa TPI–Teoría 100% verificados. |
| **Jue 10/12** | **Fase 2 (Guías Rápidas de Defensa)** + inicio **Fase 3 (Apunte Bloque A: U.I + TP1)**. | **Bloque A (TP1 + Unidad I):** Andreu (4 fases, 3 grupos, 5 reglas de oro, Cadena de Valor), Edwards (SI/TI, Cartera McFarlan, 6 Estrategias Parsons, Prioridades), Robson (Inversiones, Keen, Beneficios 1 a 1, Economía Info), Chiavenato (Tavistock, Recursos, Racionalidad), Kendall & Kendall. | Poder explicar todo TP1 citando autores correctos y defender los flancos de `GeoVial`, `DVP-BI`, Cartera actual y Fase IV. |
| **Vie 11/12** | **Fase 3 (Apunte Bloque B: U.III + TP2 RRHH/HW-SW)** + **Fase 4 (Diagramas Bloques A y B)**. | **Bloque B (TP2 Sec. 1–2 + Unidad III):** Chiavenato (Socialización, Roles/4 discrepancias, Diseño Situacional V-A-S-I-R, DyAC, Equipos, Evaluación Desempeño) + Alles (TP2); Robson (RUO); Puigjaner (Rendimiento vs. Prestaciones, variables, carga) y Molero (Niveles 0–5, UPN 3 eslabones, 3 técnicas cuantitativas). | Poder explicar el organigrama V3 sin caer en la trampa V2, responder Chiavenato aunque TP2 usó Alles, y elegir técnica de Molero para cada UPN. |
| **Sáb 12/12** | **Fase 3 (Apunte Bloque C: U.VI + TP2 Seguridad + Auditoría completa)** + **Fase 4 (Diagramas Bloque C)**. | **Bloque C (TP2 Sec. 3 + Unidad VI completa):** Seguridad (Management seguro, A-V-A, ALE, primarias/secundarias, 4 estrategias, controles vs. contramedidas, 3 líneas, políticas + pirámide 5 niveles, DRP 3 situaciones Lardent + 10 pasos) + **Delito Informático** (7 artífices, 9 técnicas) + **Auditoría de SI completa** (CII/Interna/Externa, pruebas/evidencia, 3 riesgos, informes, 5 áreas, **Lardent vs. Piattini**). | Dominar 100% Seguridad de TP2 (blindando VPN -$140k, políticas y niveles) y responder cualquier pregunta de **Auditoría aplicada al ERP Vial / Fondo Vial**. |
| **Dom 13/12** | **Fase 5 (Flashcards interactivas evolucionadas U1/U3/U6 + DVP + ¿Y si...?)**. | **Repaso activo integrado + Primera ronda de casos *"¿Y si...?"*** cruzando los 3 bloques con las flashcards y diagramas. | Identificar y cerrar todos los puntos marcados como *"Para repasar"*; explicar de corrido los 10 flancos débiles sin titubear. |
| **Lun 14/12 (mañana)** | Revisión ligera / repaso de flashcards difíciles. | Repaso ágil con Guías Rápidas de 1–2 hojas (Bloques A, B y C) antes del mediodía. | Base teórica + TPI cerrada antes de recibir las pautas. |

### ETAPA 2 — Post-Pautas (Alineación quirúrgica al examen real)

| Día | Foco de Construcción (Agente + Usuario) | Foco de Estudio del Estudiante | Meta verificable del día |
|---|---|---|---|
| **Lun 14/12 (mediodía y tarde)** | **Ingesta de pautas oficiales** en `docs/00-contexto-examen.md`, reajuste de `docs/04-plan-maestro.md` y creación de **Fase 6 (`docs/specs/simulacros/` → `estudio/simulacros/`)**. | Analizar qué pide exactamente la cátedra (modalidad, foco, eventual entregable o cambio de escenario sobre DVP) y trabajar directo sobre la consigna. | Plan táctico 48 hs 100% alineado a las pautas oficiales. |
| **Mar 15/12** | **Simulacros completos** (preguntas enlazadas, preguntas trampa, ensayo oral/escrito cronometrado y hoja final de repaso de 1 carilla). | 2 simulacros completos (mañana y tarde) con corrección crítica inmediata + repaso liviano de tarjetas falladas. Descanso adecuado a la noche. | Respuestas claras, concisas, trazables a autores exactos y sin bloqueos ante preguntas trampa. |
| **Mié 16/12** | — | Lectura tranquila de las Guías Rápidas (30–45 min máx.) y **EXAMEN FINAL**. | Aprobación sólida defendiendo decisiones con criterio de ingeniero. |

---

## 4. Criterios de Re-planificación el Lunes 14/12

Cuando lleguen las pautas oficiales:
- Si exigen **defensa oral sobre TP1/TP2 + teoría** → priorizar simulacros orales con preguntas trampa y casos *"¿Y si...?"*.
- Si exigen **modificación o ampliación del caso DVP** (entregable previo) → activar inmediatamente un bloque de diseño en `estudio/simulacros/` fundamentado en `docs/03-mapa-tpi-teoria.md`.
- Si incorporan algún tema de **Unidades II, IV o V** → notificar al usuario para incorporar el material oficial correspondiente a `material/` antes de redactar cualquier contenido (cumpliendo la regla de cero fuentes externas).
