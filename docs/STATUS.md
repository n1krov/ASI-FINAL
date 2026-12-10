# STATUS — Bitácora del Proyecto ASI-FINAL

> **Regla obligatoria (`GEMINI.md`):** Este archivo se lee al inicio de cada sesión y se actualiza **siempre** antes de cada commit en `master`.

---

## Estado Actual

- **Fecha de última actualización:** 2026-12-09 (noche)
- **Rama activa:** `master`
- **Fase actual:** **Fase 1 — Fuente de la Verdad (`docs/`) COMPLETADA**
- **Pautas oficiales del 14/12:** `PENDIENTE` (se recibirán el lunes 14/12/2026 al mediodía; bloque reservado en `docs/00-contexto-examen.md`).
- **Directorio `estudio/`:** Aún sin generar (siguiendo SDD: no se genera nada en `estudio/` sin spec previa aprobada en `docs/specs/`).

---

## Completado en Fase 1 (09/12/2026)

1. **Inspección inicial del repositorio:** Verificada rama `master` (sin commits previos), `.gitignore`, `GEMINI.md` y existencia intacta de los **18 archivos** en `material/` (17 PDFs + `MAIN-TEORIA_Flashcards.html`, 32 MB en total; ruta real en disco en minúsculas `material/`).
2. **Auditoría exhaustiva de todas las fuentes (`material/`):**
   - Extracción de texto completa de los 17 PDFs en directorio temporal fuera del repo + inspección visual de gráficos/matrices embebidas en `Escenario.pdf`, `Trabajo Práctico - Parte 1.pdf`, `Nuevo Organigrama.pdf` y `Trabajo Práctico - Parte 2.pdf`.
   - Auditoría técnica y de contenido de `material/MAIN-TEORIA_Flashcards.html` (72 tarjetas U1–U6; detectados desfases en U6 y ausencia total de DVP/TPI y Auditoría).
3. **Creación de la Fuente de la Verdad completa en `docs/`:**
   - `docs/00-contexto-examen.md` — contexto oficial, correo textual de la cátedra, bloques temáticos y sección reservada para pautas del 14/12.
   - `docs/01-arquitectura-repo.md` — estructura real del repo, jerarquía de autoridad, flujo SDD y protocolo Git.
   - `docs/02-inventario-fuentes.md` — catálogo trazable de los 18 archivos de `material/` con aportes y alertas detectadas.
   - `docs/03-mapa-tpi-teoria.md` — matriz central TP1/TP2 ↔ Teoría oficial (U.I, U.III, U.VI + Alles) ↔ Autores ↔ Casos *"¿Y si...?"* ↔ Flancos débiles + Bloque D de brechas teóricas ausentes en TPs + Top 10 de flancos críticos con guion de defensa.
   - `docs/04-plan-maestro.md` — plan SDD por fases y cronograma realista diario (09/12 al 16/12, pre y post-pautas del 14/12).
   - `docs/STATUS.md` — esta bitácora.

---

## Hallazgos Críticos Clave Registrados (Resumen Ejecutivo)

- **TP1 vs. Unidad I:** Error de autoría (atribuye Cartera y Estilos a Andreu en vez de McFarlan/Parsons en Edwards); Cartera "actual" contaminada con proyectos futuros; FODA con internos/externos cruzados; tensiones internas en `GeoVial` y `DVP-BI`; cifras de ahorro sin fuente en `Escenario.pdf`; demandas del Escenario omitidas (balanza, Vialidad Urbana, tickets, IA); omisión de Regla de Keen y 3–4 escenarios de Fase III.7.
- **TP2 vs. Unidad III:** Doble organigrama contradictorio (V3 en p. 3 vs. V2 en pp. 5–35, dejando afuera al *"área core"* `Gestión de Datos y Analítica` del Comité de Crisis); TP2 usa solo Martha Alles para 1 cargo sin cubrir Chiavenato (diseño situacional, DyAC extrínseco, socialización, equipos, evaluación de desempeño); contradicción de niveles de Molero (3 en TP2 vs. 0–5 en Unidad III oficial); error en SLA (`GeoVial` vs. certificaciones) y Gráfico A (pico día 25 vs. texto 25–30).
- **TP2 vs. Unidad VI:** **Auditoría de SI/TI y Delito Informático prácticamente ausentes en TP2** (mitad del temario de U.VI); políticas "obligatorias" inexistentes en cátedra y confusión con estándares/procedimientos; desconexión numérica en ALE y 7º activo (`Instalaciones`) sin Fase II; taxonomía de controles mezclada y disparador VPN inconsistente (>8h vs. >4h).

---

## Próximos Pasos Inmediatos

1. Esperar validación del usuario sobre el diagnóstico crítico de Fase 1 y la propuesta de primera especificación.
2. **Siguiente paso recomendado (Fase 2):** Crear la primera spec en `docs/specs/guias-rapidas/` para generar las **Guías Rápidas de Defensa y Blindaje Crítico** (`estudio/guias-rapidas/`) que permitan empezar a estudiar con máximo retorno desde el jueves 10/12.
3. Continuar incrementalmente con Fase 3 (`apuntes` de brechas teóricas + Auditoría/Chiavenato/Molero), Fase 4 (`diagramas`), Fase 5 (`flashcards`) y Fase 6 (`simulacros` adaptados a pautas del 14/12).

---

## Historial de Commits

| Fecha | Rama | Commit | Resumen |
|---|---|---|---|
| 2026-12-09 | `master` | *(este commit)* | Inicialización de repositorio y Fase 1 completa: Fuente de la Verdad en `docs/` (`00` a `04` y `STATUS.md`). |
