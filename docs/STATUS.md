# STATUS — Bitácora del Proyecto ASI-FINAL

> **Regla obligatoria (`GEMINI.md`):** Este archivo se lee al inicio de cada sesión y se actualiza **siempre** antes de cada commit en `master`.

---

## Estado Actual

- **Fecha de última actualización:** 2026-12-15
- **Rama activa:** `master` (integrados `origin/master` PR #1 + `n1krov/flashcards`)
- **Fase actual:** **Fase 6 — Paquete Quirúrgico de Defensa Oral Post-Pautas 14/12 + Reescritura Pedagógica Guías 02 y 03 COMPLETADO** (examen oral: miércoles 16/12/2026 mañana)
- **Pautas oficiales del 14/12:** `RECIBIDAS (14/12 15:27)` — 100% oral: dominio profundo de TP1/TP2 (foco en **beneficios e inversiones de la cartera de aplicaciones**), situaciones nuevas sobre DVP y unidades restantes (**Provisión**, **Seguimiento**, **Auditoría**); registradas en `docs/00-contexto-examen.md`.
- **Directorio `estudio/`:** Contiene `guias-rapidas/` (`01..05`), `apuntes/` (`01..03`), `diagramas/` (`01..04`), `flashcards/` (mazo clásico 120 tarjetas + `entrenador/` U1) y `simulacros/` (`01-defensa-oral...`, `02-tp1-en-criollo...`).
- **Directorio `build/`:** Ignorado en `.gitignore` y eliminado localmente tras verificar pruebas (0 bytes en disco; la compilación automática se ejecuta en GitHub Actions y publica en Releases `estudio-al-dia`).

---

## Completado en Paquete Quirúrgico Post-Pautas 14/12 — Fase 6 (14/12/2026)

1. **Ingesta de Pautas Oficiales y Fuente Nueva:**
   - Registrado el correo oficial de AdmSI FRReUTN (14/12 15:27) en `docs/00-contexto-examen.md` y reajustado el cronograma de choque hasta el 16/12 en `docs/04-plan-maestro.md`.
   - Catalogado `Apunte - Provisión, Seguimiento y Auditoría.html` (`/home/n1krov/repos/ASI-FINAL/material/`) como fuente `#19` en `docs/02-inventario-fuentes.md` (con alerta de numeración funcional y filtrado de marcos externos).
2. **Especificación SDD Fase 6:** `docs/specs/simulacros/SPEC.md`.
3. **Guía Rápida 05 (Unidades restantes Provisión + Seguimiento):** `estudio/guias-rapidas/05-guia-provision-y-seguimiento-u2-u5.md` — cubre Provisión RH + SI/TI (ML/MRH, embudo, modelos/técnicas selección, cociente, pautas SW/HW, ETAP, continuo `1a`–`5`, discrepancias, grados de libertad, MEM, Downsizing/Rightsizing, Outsourcing D'Alessio, pagos, RDP 12 secciones) y Seguimiento RH + SW/HW (línea/staff, Administración por Excepción, 4 etapas/5 estándares/APO/Umbral vs. Estándar, Auditoría RH 5 niveles, Puigjaner, magnitudes/variables, Tuning vs. Upgrading, Monitorización, Little, Amdahl, Benchmarking) + 6 escenarios *"¿Y si...?"* en DVP.
4. **Simulacro Oral 01:** `estudio/simulacros/01-defensa-oral-beneficios-inversiones-cartera-y-dvp.md` — matriz oral de los 8 ejes + `GesTaller` (**Beneficios × Inversiones × Cartera**), 6 preguntas clave de TP1 (30–60s), 5 pilares de defensa TP2, 10 situaciones nuevas *"¿Y si...?"* sobre DVP y ronda relámpago de 12 preguntas (Provisión, Seguimiento, Auditoría).
   - **Guía complementaria en lenguaje llano:** `estudio/simulacros/02-tp1-en-criollo-sistemas-eras-y-dudas.md` — explica desde cero la **"E"** (E1/E2/E3), Regla 1 a 1, Hitos 1–4, Fondo Vial, certificados de obra, mora, paquete estándar y qué hace en la práctica cada uno de los 9 sistemas del TP1.
5. **Release `estudio-al-dia` actualizado (`.github/workflows/publicar-estudio.yml` + `toolchain/bin/mkrelease` + `docs/specs/toolchain/SPEC.md`):**
   - Compila y publica ambos HTML interactivos (`ASI-FINAL_Entrenador.html` + `ASI-FINAL_Flashcards.html`) en `Flashcards-Interactivas.zip` y descarga directa.
   - Agrega el apartado **`## 🧭 Plan de Estudio Paso a Paso`** al inicio de las notas del Release con enlaces directos Paso 1 → Paso 5 y el paquete **`Plan-de-Estudio-Oral.zip`** (5 Guías Rápidas + Simulacro 01 + 2 Apps HTML).
6. **Reescritura pedagógica de Guías Rápidas 02 y 03 (15/12/2026):**
   - Actualizada `docs/specs/guias-rapidas/SPEC.md` para habilitar el formato completo (*Teoría en criollo → Todas las alternativas con cuándo elegir cada una y ejemplos → Bajada a TP2 y flancos*) hasta ~200–320 líneas.
   - Reescritas `estudio/guias-rapidas/02-guia-bloque-b-tp2-unidad-iii.md` (Unidad III + TP2: todos los modelos de Rol, las 3 Ubicaciones Centralizada/Descentralizada/Delegada, 5 enfoques estructurales, 3 modelos de diseño + V-A-S-I-R, 4 métodos DyAC, 4 discrepancias de rol, 5 etapas de equipos, 6 métodos tradicionales de evaluación + APO/360° + puente Alles, Puigjaner 3 sistemas/3 técnicas/4 niveles de carga/5 mejoras, Molero 6 niveles 0–5 y 3 técnicas de predicción + 6 escenarios *"¿Y si...?"*) y `estudio/guias-rapidas/03-guia-bloque-c-tp2-unidad-vi.md` (Unidad VI + TP2: 4 estrategias de riesgo, Controles vs. Contramedidas, Políticas Prohibitivas vs. Permisivas, Pirámide de 5 niveles, 4 grados de tolerancia, 3 situaciones de Lardent, Hot/Warm/Cold/Móvil, rutas alternativas vs. diversificadas, 7 artífices, 4 categorías, 9 técnicas de fraude de Lardent, CII/Interna/Externa, Pruebas Cumplimiento vs. Sustantivas, 3 riesgos del auditor, 4 tipos de informe, 5 áreas, Lardent vs. Piattini + 6 escenarios *"¿Y si...?"*).
   - Verificados `0` términos externos prohibidos y compilación limpia `md2doc --all --strict-pdf` (PDF + EPUB sin avisos de maquetación).

---

## Completado en Entrenador Interactivo por Apuntes + Tablero CLI (12–13/12/2026)

1. **Tablero de estado y renderizador visual en consola:**
   - `board.json` — estado estructurado del proyecto (4 columnas, 16 tarjetas, 5 KPIs, fechas clave y artefactos trazables).
   - `toolchain/bin/board` — CLI Python 3 sin dependencias externas con TrueColor 24-bit, bordes Unicode, tira de KPIs, barra de progreso global, grilla Kanban responsiva y flags (`--compact`, `--verbose`, `--list`, `--col`, `--tag`, `--search`, `--no-color`, `--json-check`).
2. **Especificación SDD del Entrenador por Apuntes:** `docs/specs/flashcards/SPEC-entrenador-apuntes.md`.
3. **Entrenador Interactivo Multi-Formato (`estudio/flashcards/entrenador/`):**
   - `data/meta.json` — registro escalable de unidades (`U1` activa con secciones `s0`..`s6`; `U3` y `U6` listas como próximas), enfoques (`teoria`, `tpi`, `flanco`), formatos (`vf`, `single`, `multi`, `dnd`, `flashcard`) y niveles (`1..3`).
   - `data/u1/s0..s6.json` — **72 preguntas de Unidad I + TP1 DVP** (`vf=15`, `single=18`, `multi=14`, `dnd=13`, `flashcard=12` | `teoria=44`, `tpi=14`, `flanco=14`), todas con **explicación sencilla** y fuente oficial, dejando intacto el mazo clásico `ASI-FINAL_Flashcards.html` y `material/`.
   - `template.html` + `build.py` → `ASI-FINAL_Entrenador.html` offline (`file://`) con Drag & Drop (arrastre + click/tap), Estudio Inteligente (`I`), Aleatorio persistente (`M`), filtros combinados, tema Claro/Oscuro y Exportar/Importar progreso JSON.
4. **Verificación:** `./toolchain/bin/board --json-check` (OK, 39 artefactos), chequeos de alineación en anchos `144`/`100`/`68`, `python3 estudio/flashcards/entrenador/build.py` (72 preguntas), `node --check`, pruebas conductuales en Node (5 formatos + filtros + persistencia `localStorage`), `0` términos externos prohibidos y `material/` intacto.

---

## Completado en Compendios Unificados e Indexados por Carpeta (10/12/2026)

1. **Opciones `--toc` y `--toc-depth` en `toolchain/bin/md2doc`:** Permite activar tabla de contenidos con profundidad configurable (`1`–`6`, defecto `2`) desde CLI.
2. **Nuevo script `toolchain/bin/mkcompendio`:** Combina ordenadamente todos los `.md` de cada carpeta de `estudio/` (excluyendo `README.md`) con portada YAML, índice (`--toc --toc-depth=2`), saltos de capítulo `\clearpage` en PDF y separación nativa por capítulos en EPUB3:
   - `Guias-Rapidas-Completas.{pdf,epub}` (con perfil compacto `--guia`)
   - `Apuntes-Completos.{pdf,epub}`
   - `Diagramas-Completos.{pdf,epub}`
   - `Simulacros-Completos.{pdf,epub}` *(automático cuando existan `.md` en Fase 6)*
3. **Integración en `toolchain/bin/mkrelease` y `.github/workflows/publicar-estudio.yml`:**
   - El workflow de CI ejecuta `./toolchain/bin/mkcompendio --all --strict-mermaid` luego de compilar los individuales, reutilizando al 100% el caché PNG de Mermaid.
   - `mkrelease` publica cada `*-Completos.{pdf,epub}` sin prefijo duplicado en la línea destacada `📚 Todo junto (compendio indexado)` de cada sección y los empaqueta dentro del `.zip` de carpeta y `ASI-FINAL-Completo.zip`.
4. **Verificación completa y limpieza:** Compilados los 11 individuales + 3 compendios con `--all --strict-mermaid --strict-pdf` (0 avisos de calidad PDF, 19 imágenes en `Diagramas-Completos.pdf`, TOC verificado en página 1 de los 3 PDFs, capítulos separados y 0 `\clearpage` en los 3 EPUBs), `mkrelease --dry-run` (34 assets en 4 bloques), `build/` eliminado y `material/` intacto.

---

## Completado en Corrección de Pipeline Mermaid y Documentación README (10/12/2026)

1. **Reparación de `mermaid.lua` ante fallo de `--pdfFit` en CI (`ubuntu-24.04`):**
   - Diagnóstico: en GitHub Actions, `mmdc` falló al generar `.pdf` con `--pdfFit` (`Page.printToPDF` en headless Chrome) para los 4 archivos de `estudio/diagramas/`, mientras los 19 diagramas EPUB (`.png -s 2`) compilaron correctamente; además `>/dev/null 2>&1` ocultaba el error real.
   - Solución en `toolchain/pandoc/filters/mermaid.lua`: captura de log temporal de `mmdc` para diagnóstico real, validación de archivo no vacío, variable `MERMAID_LATEX_FORMAT` (`auto|pdf|png`, defecto `auto`) con respaldo automático a PNG alta resolución (`-s 2`) cuando `--pdfFit` falla en LaTeX, reutilización del caché PNG entre PDF y EPUB, y `\includegraphics[width=\linewidth,height=0.85\textheight,keepaspectratio]{...}`.
   - Soporte adicional: `\usepackage{graphicx}` garantizado en `toolchain/pandoc/templates/estilo.tex`, flags `--disable-dev-shm-usage --disable-gpu` en `toolchain/bin/md2doc` + propagación de líneas `[mermaid]` en logs PDF, diagnóstico `Chrome | mmdc` y filtro `! -iname "README.md"` en `.github/workflows/publicar-estudio.yml`, y actualización de `docs/specs/toolchain/SPEC.md`.
2. **Documentación integral con READMEs (`README.md`, `estudio/README.md`, `estudio/flashcards/README.md`, `docs/README.md`, `toolchain/README.md`):**
   - Portada general en `README.md` (descarga en GitHub Releases, flujo de estudio sin memoria mecánica, autores oficiales y mapa del repo).
   - Hubs de navegación y uso práctico en `estudio/README.md`, `estudio/flashcards/README.md` (atajos y edición JSON) y `docs/README.md`, más corrección de enlace local roto y documentación de flags/variables en `toolchain/README.md`.
3. **Verificación:** Validado `estudio/flashcards/build.py` (120 tarjetas), compilación `--all --strict-mermaid --strict-pdf` de los 4 archivos de `estudio/diagramas/` con mock `mmdc` que falla en `--pdfFit` (4 PDFs con 19 PNGs embebidos + 4 EPUBs con reutilización 100% del caché PNG), prueba negativa `--strict-mermaid`, validación de enlaces relativos en los 5 READMEs, `mkrelease --dry-run`, limpieza de `build/` y confirmación de `material/` intacto.

---

## Completado en Infraestructura Editorial (10/12/2026)

1. **Especificación SDD aprobada:** `docs/specs/toolchain/SPEC.md` (commit `ff952c8`).
2. **Pipeline Pandoc + LuaLaTeX + EPUB3 + Mermaid (`toolchain/`):**
   - `toolchain/bin/md2doc` — compilador autocontenido (`--pdf`, `--epub`, `--tex`, `--all`, `--guia`, `--strict-pdf`, `--strict-mermaid`) con extracción automática del `# H1` como título, TOC automático en `estudio/apuntes/`, perfil compacto automático en `estudio/guias-rapidas/` y control de calidad PDF.
   - `toolchain/bin/mkrelease` — empaquetador y publicador atómico en GitHub Releases (`estudio-al-dia`, descarga individual PDF/EPUB/HTML + `.zip` por carpeta + `ASI-FINAL-Completo.zip`; soporte `zip` o fallback Python `zipfile`).
   - Filtros Lua (`toolchain/pandoc/filters/`): `preambulo.lua`, `mermaid.lua` (`--pdfFit` para PDF / PNG 2x para EPUB con fallback limpio local), `cortar-formulas.lua` (ecuaciones largas en bloque e inline `\text{...}`), `centrar-imagenes.lua`, `tablas-prolijas.lua` (`<br>` → salto nativo + ajuste inteligente de tablas anchas), `tablas-listas.lua`, `tablas-matriz.lua`.
   - Fuentes embebidas (`Libertinus Serif`, `Inter`, `JetBrains Mono`) y cascada `Noto Color Emoji` + `DejaVu Sans` (`estilo.tex` / `estilo-epub.css`).
3. **Workflow CI/CD:** `.github/workflows/publicar-estudio.yml` (sin Docker, en `ubuntu-24.04`) — valida higiene de `estudio/` (respetando `material/*.pdf`), recompila flashcards, renderiza Mermaid con `mmdc` + Chrome del sistema y actualiza el Release `estudio-al-dia` ante cada push a `master`.
4. **Verificación local y limpieza:** Validados `build.py` (120 tarjetas), `md2doc --all --strict-pdf` en los 3 apuntes y 4 guías rápidas (0 avisos de maquetación tras ajustar `tablas-prolijas.lua` y `cortar-formulas.lua`), exportación `--tex`, compilación de los 4 sets de diagramas (fallback limpio sin `mmdc` local) y `mkrelease --dry-run` (28 assets en 4 bloques + `ASI-FINAL-Completo.zip`). Se eliminó `build/` completo para no consumir disco local y se confirmó `material/` intacto.

---

## Completado en Fase 5 (10/12/2026)

1. **Especificación SDD aprobada:** `docs/specs/flashcards/SPEC.md` (commit `fd9dbdf`).
2. **Mazo Maestro JSON (`estudio/flashcards/flashcards-data.json`) — 120 tarjetas exclusivas de U1, U3 y U6:**
   - **36 tarjetas rescatadas y saneadas** de `material/MAIN-TEORIA_Flashcards.html` (U1/U3/U6, corrigiendo `u1-08`, `u3-07`, `u6-03`, `u6-05`, `u6-06`, `u6-09`, `u6-12` y eliminando U2/U4/U5).
   - **48 tarjetas nuevas de Teoría Oficial** (`u1-t01..14`, `u3-t01..16`, `u6-t01..18`) cubriendo todas las brechas (Chiavenato U1/U3, Andreu/DOP/5 Reglas, Keen/Parker & Benson/Silk/Kendall & Kendall/IA, RUO Robson, Alles, Puigjaner/Molero, Delito Informático y Auditoría completa + Lardent vs. Piattini).
   - **36 tarjetas de TPI · DVP** (`u1-tp01..12`, `u3-tp01..12`, `u6-tp01..12`) cubriendo justificación de TP1/TP2, blindaje de los 10 flancos críticos y escenarios *"¿Y si...?"*.
3. **Builder y App HTML autocontenida (`template.html` + `build.py` → `ASI-FINAL_Flashcards.html`):**
   - Filtros por Unidad (`Todas`, `U1`, `U3`, `U6`), Tipo (`Todas`, `Teoría`, `TPI · DVP`), Nivel (`Todos`, `Conceptos`, `Aplicación`, `Casos y ¿Y si...?`), toggle `Solo para repasar`, **Modo aleatorio persistente (`Aleatorio: ON/OFF`)** + barra visible (`Mezclar ahora`, `Orden original`, atajo `M`, persistencia de `state.shuffleMode` y `state.order` en `localStorage`), **Modo Estudio Inteligente (`Estudio inteligente: ON/OFF`, tecla `I`)** con progresión automática por escalones (`No la sé` → `Para repasar` → `Me la sé`), cola adaptativa persistente (`state.smartQueues`), strip en vivo de 3 estados, `Reiniciar mazo` selectivo y pantalla de completado al 100%, tema Claro/Oscuro, Exportar/Cargar JSON y compatibilidad 100% con `file://`.
4. **Verificación:** `build.py` validó 120 tarjetas (`U1=38, U3=40, U6=42 | Teoría=84, TPI=36`), sintaxis JS validada con `node --check`, 89 IDs HTML/JS verificados, prueba conductual end-to-end en Node (`No la sé` → `Para repasar` → `Me la sé`, persistencia en `localStorage`, 100% completado y reinicio), `material/` intacto y 0 marcos externos prohibidos.

---

## Completado en Fase 4 (10/12/2026)

1. **Especificación SDD aprobada:** `docs/specs/diagramas/SPEC.md` (commit `8afff7e`).
2. **4 Sets de Diagramas Visuales generados y verificados en `estudio/diagramas/` (19 diagramas Mermaid en total):**
   - `estudio/diagramas/01-diagramas-bloque-a-unidad-i-tp1.md` (6 diagramas) — Mapa conceptual U.I, flujo Andreu (3 grupos × 4 fases + 5 reglas), árbol Silk/Regla 1 a 1 + Keen/Parker & Benson, Cartera McFarlan/Parsons + `stateDiagram-v2` de migraciones, árbol Conversión Técnica (Kendall & Kendall) + IA.
   - `estudio/diagramas/02-diagramas-bloque-b-unidad-iii-tp2.md` (5 diagramas) — Mapa Espejo Aplicación RRHH ↔ SI/TI, RUO Robson + Organigrama V3 válido (vs. V2), RRHH Chiavenato + 4 discrepancias + puente Alles, árbol Mejora Puigjaner (5 opciones), árbol Predicción Molero + 3 eslabones UPN + escalera 0–5.
   - `estudio/diagramas/03-diagramas-bloque-c-unidad-vi-tp2.md` (5 diagramas) — Flujo 4 etapas Riesgos (A-V-A + 3 líneas + DRP), pirámide normativa 5 niveles + Prohibitiva/Permisiva, mapa Delito Informático en DVP (7 artífices + 9 técnicas), árbol Auditoría (CII/Int/Ext, ISACA, Pruebas, 3 Riesgos, Informes) y comparativa Auditoría Desarrollo `ERP Vial` (Lardent vs. Piattini + Independencia).
   - `estudio/diagramas/04-mapa-maestro-transversal-dvp.md` (3 diagramas) — Gran mapa integrador Escenario → Bloque A → B → C, mapa anti-confusión de autores oficiales ↔ temas y `sequenceDiagram` cross-bloque de incidente real en DVP (Día 28 cierre de certificaciones).
3. **Verificación:** Validación automatizada de los 19 bloques Mermaid (0 errores de sintaxis, 0 etiquetas HTML, compatibilidad Obsidian), inmutabilidad de `material/` y 0 marcos externos prohibidos.

---

## Completado en Fase 3 (10/12/2026)

1. **Especificación SDD aprobada:** `docs/specs/apuntes/SPEC.md` (commit `1909241`).
2. **Apunte Bloque A generado y ampliado:** `estudio/apuntes/01-apunte-bloque-a-unidad-i-tp1.md` (272 líneas en prosa explicativa con patrón de 5 pasos, incluyendo detalle de integrantes clave, entradas, puntos clave y salidas en las 4 fases de Andreu), cubriendo Unidad I completa y TP1 (`TP1-01`..`TP1-10` + flancos críticos).
3. **Apunte Bloque B generado y verificado:** `estudio/apuntes/02-apunte-bloque-b-unidad-iii-tp2.md` (178 líneas en prosa explicativa), cubriendo Subsistema de Aplicación espejo y bidireccionalidad con Provisión, modelo **RUO de Robson** explicado desde cero + reconciliación V2→V3 de TP2, **Chiavenato RRHH completo** (socialización, roles/4 discrepancias, diseño situacional V-A-S-I-R, DyAC intrínseco/extrínseco 16 factores/métodos/etapas, equipos multiculturales, evaluación APO/360°/métodos) + puente con **Martha Alles**, y **Puigjaner/Molero** (rendimiento vs. prestaciones, 5 opciones mejora, 6 niveles 0–5, UPN 3 eslabones, 3 técnicas de predicción + flancos TP2).
4. **Apunte Bloque C generado y verificado:** `estudio/apuntes/03-apunte-bloque-c-unidad-vi-tp2.md` (167 líneas en prosa explicativa), cubriendo Seguridad/Management Seguro/Pérdida de Seguridad, las **4 Etapas de Administración de Riesgos** (A-V-A, ALE, Portfolio/3 Líneas, DRP 3 situaciones/10 pasos/8 funciones auditor) + blindaje TP2 Sec. 3, **Políticas de Seguridad y Pirámide de 5 niveles** (corrigiendo *"obligatorias"*), **Delito Informático** (7 artífices + 9 técnicas bajadas a DVP) y **Auditoría de SI/TI completa** (CII vs. Interna vs. Externa, 3 etapas ISACA ↔ 6 pasos, Evidencia vs. Pruebas, 3 Riesgos, Deontología, Informes, 5 Áreas y comparativa de 6 criterios **Lardent vs. Piattini & Del Peso** sobre `ERP Vial` y `Fondo Vial`).
5. **Verificación Fase 3:** `material/` 100% intacto y 0 coincidencias de marcos externos prohibidos en `estudio/apuntes/`.

---

## Completado en Fase 2 (10/12/2026)

1. **Especificación SDD aprobada:** `docs/specs/guias-rapidas/SPEC.md` (commit `89fb318`).
2. **4 Guías Rápidas de Defensa generadas y verificadas en `estudio/guias-rapidas/`:**
   - `estudio/guias-rapidas/01-guia-bloque-a-tp1-unidad-i.md` (72 líneas) — TPI Parte 1 ↔ Unidad I, 8 ejes + `GesTaller`, cuadros comparativos, fórmulas, brechas (Tavistock, Racionalidades, Economía Info, Keen, IA) y 5 escenarios *"¿Y si...?"*.
   - `estudio/guias-rapidas/02-guia-bloque-b-tp2-unidad-iii.md` (82 líneas) — TPI Parte 2 Sec. 1–2 ↔ Unidad III, organigrama V3 bajo RUO (Robson), puente Martha Alles ↔ Chiavenato, Puigjaner + Molero (niveles 0–5, 3 técnicas, 3 UPN) y 5 escenarios *"¿Y si...?"*.
   - `estudio/guias-rapidas/03-guia-bloque-c-tp2-unidad-vi.md` (99 líneas) — TPI Parte 2 Sec. 3 ↔ Unidad VI completa (Seguridad/Riesgos/DRP + Delito Informático + Auditoría de SI/TI + Lardent vs. Piattini en 6 criterios) y 5 escenarios *"¿Y si...?"*.
   - `estudio/guias-rapidas/04-blindaje-flancos-y-trampas.md` (54 líneas) — Guion de defensa del Top 10 de flancos críticos, reconciliación V2→V3 de TP2 y detector rápido de 14 trampas clásicas de cátedra.
3. **Verificación:** Confirmada inmutabilidad de `material/`, cero fuentes externas en `estudio/guias-rapidas/` y actualización de `docs/04-plan-maestro.md`.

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

1. **Hoy lunes 14/12 tarde:** Estudiar `estudio/simulacros/01-defensa-oral-beneficios-inversiones-cartera-y-dvp.md` (Sec. 1–2) y `estudio/guias-rapidas/04-blindaje-flancos-y-trampas.md`.
2. **Hoy lunes 14/12 noche:** Repasar U.III y U.VI (con foco en Auditoría) con `02-guia-bloque-b`, `03-guia-bloque-c` y `ASI-FINAL_Flashcards.html`.
3. **Martes 15/12:** Estudiar `estudio/guias-rapidas/05-guia-provision-y-seguimiento-u2-u5.md` y ensayar en voz alta las 10 situaciones nuevas + 12 preguntas relámpago de `Simulacro 01`.
4. **Opcional:** Cargar U2/U5/U3/U6 en `estudio/flashcards/entrenador/` y/o sumar `ASI-FINAL_Entrenador.html` a CI/`mkrelease`.

---

## Historial de Commits

| Fecha | Rama | Commit | Resumen |
|---|---|---|---|
| 2026-12-09 | `master` | `67cf1a9` | Inicialización de repositorio y Fase 1 completa: Fuente de la Verdad en `docs/` (`00` a `04` y `STATUS.md`). |
| 2026-12-10 | `master` | `89fb318` | `spec: definir especificación de guías rápidas de defensa` (`docs/specs/guias-rapidas/SPEC.md` + `docs/STATUS.md`). |
| 2026-12-10 | `master` | `1c0ba62` | `estudio: generar 4 guías rápidas de defensa y blindaje (Fase 2)` (`estudio/guias-rapidas/01..04`, `docs/04-plan-maestro.md` y `docs/STATUS.md`). |
| 2026-12-10 | `master` | `1909241` | `spec: definir especificación de apuntes explicativos TPI + teoría` (`docs/specs/apuntes/SPEC.md` y `docs/STATUS.md`). |
| 2026-12-10 | `master` | `a215e20` | `estudio: generar apunte explicativo Bloque A (Unidad I + TP1)` (`estudio/apuntes/01-apunte-bloque-a-unidad-i-tp1.md`, `docs/04-plan-maestro.md` y `docs/STATUS.md`). |
| 2026-12-10 | `master` | `188c68c` | `estudio: detallar integrantes, entradas, puntos clave y salidas de las 4 fases de Andreu en Bloque A` (`estudio/apuntes/01-apunte-bloque-a-unidad-i-tp1.md` y `docs/STATUS.md`). |
| 2026-12-10 | `master` | `a564a19` | `estudio: generar apunte explicativo Bloque B (Unidad III + TP2 RRHH/RUO/HW-SW)` (`estudio/apuntes/02-apunte-bloque-b-unidad-iii-tp2.md`, `docs/04-plan-maestro.md` y `docs/STATUS.md`). |
| 2026-12-10 | `master` | `209632f` | `estudio: generar apunte explicativo Bloque C (Unidad VI + TP2) y cerrar Fase 3` (`estudio/apuntes/03-apunte-bloque-c-unidad-vi-tp2.md`, `docs/04-plan-maestro.md` y `docs/STATUS.md`). |
| 2026-12-10 | `master` | `8afff7e` | `spec: definir especificación de diagramas visuales de decisión (Fase 4)` (`docs/specs/diagramas/SPEC.md` y `docs/STATUS.md`). |
| 2026-12-10 | `master` | `1375b2a` | `estudio: generar 4 sets de diagramas visuales y árboles de decisión (Fase 4)` (`estudio/diagramas/01..04`, `docs/04-plan-maestro.md` y `docs/STATUS.md`). |
| 2026-12-10 | `master` | `fd9dbdf` | `spec: definir especificación de flashcards interactivas JSON + HTML (Fase 5)` (`docs/specs/flashcards/SPEC.md` y `docs/STATUS.md`). |
| 2026-12-10 | `master` | `1cfce2c` | `estudio: generar mazo maestro JSON (120 cards), builder y app HTML de flashcards (Fase 5)` (`estudio/flashcards/`, `docs/04-plan-maestro.md` y `docs/STATUS.md`). |
| 2026-12-10 | `master` | `d774b6f` | `modif gitignore: add obsidian` (`.gitignore`). |
| 2026-12-10 | `master` | `5160f8a` | `estudio: agregar modo aleatorio persistente y barra de mezcla en flashcards HTML` (`docs/specs/flashcards/SPEC.md`, `estudio/flashcards/template.html`, `estudio/flashcards/ASI-FINAL_Flashcards.html`, `docs/STATUS.md`). |
| 2026-12-10 | `master` | `bb80e47` | `estudio: agregar modo estudio inteligente con progresión de 3 niveles en flashcards HTML` (`docs/specs/flashcards/SPEC.md`, `estudio/flashcards/template.html`, `estudio/flashcards/ASI-FINAL_Flashcards.html`, `docs/STATUS.md`). |
| 2026-12-10 | `master` | `7a9ca58` | `estudio: ampliar justificación de tarjeta u1-tp12 (Kendall, Andreu y Tavistock) y recompilar flashcards` (`estudio/flashcards/flashcards-data.json`, `estudio/flashcards/ASI-FINAL_Flashcards.html`, `docs/STATUS.md`). |
| 2026-12-10 | `master` | `07d1ed5` | `estudio: mejorar claridad y justificación teórica de las 120 flashcards y recompilar HTML` (`estudio/flashcards/flashcards-data.json`, `estudio/flashcards/ASI-FINAL_Flashcards.html`, `docs/STATUS.md` — 120 tarjetas con justificación teórica explícita, 0 asteriscos simples y sintaxis JS validada). |
| 2026-12-10 | `master` | `c477328` | `chore: ignorar directorio ASI-test/ en .gitignore` (`.gitignore` y `docs/STATUS.md`). |
| 2026-12-10 | `master` | `ff952c8` | `spec: definir especificación de toolchain editorial y publicación en Releases` (`docs/specs/toolchain/SPEC.md` y `docs/STATUS.md`). |
| 2026-12-10 | `master` | `302b002` | `feat: agregar toolchain editorial (MD->LaTeX/PDF/EPUB + Mermaid) y publicación automática en GitHub Releases` (`.gitignore`, `.github/workflows/publicar-estudio.yml`, `toolchain/`, `docs/01-arquitectura-repo.md` y `docs/STATUS.md`). |
| 2026-12-10 | `n1krov/fix-ci-apuntes-conversion` | `3847ee0` | `fix(toolchain): agregar respaldo PNG y diagnóstico en mermaid.lua y documentar repo con READMEs` (`mermaid.lua`, `estilo.tex`, `md2doc`, `.github/workflows/publicar-estudio.yml`, `docs/specs/toolchain/SPEC.md`, 5 READMEs y `docs/STATUS.md`). |
| 2026-12-10 | `n1krov/fix-ci-apuntes-conversion` | `dfa4394` | `feat(toolchain): generar compendios unificados e indexados (PDF y EPUB) por carpeta` (`mkcompendio`, `md2doc`, `mkrelease`, `.github/workflows/publicar-estudio.yml`, `SPEC.md`, READMEs y `docs/STATUS.md`). |
| 2026-12-10 | `master` | `3bbe1d6` | `Merge pull request #1 from n1krov/n1krov/fix-ci-apuntes-conversion` (`origin/master`). |
| 2026-12-13 | `n1krov/flashcards` | `77df661` | `estudio: agregar tablero CLI (board) y entrenador multi-formato por apuntes para Unidad I + TP1` (`board.json`, `toolchain/bin/board`, `docs/specs/flashcards/SPEC-entrenador-apuntes.md`, `estudio/flashcards/entrenador/`, `docs/STATUS.md`). |
| 2026-12-14 | `n1krov/flashcards` | `81f5288` | `estudio: incorporar pautas 14/12, Guía 05 (Provisión/Seguimiento), Simulacro 01 y Plan de Estudio en Releases` (`docs/00`, `02`, `04`, `docs/specs/simulacros/`, `Guía 05`, `Simulacro 01`, `mkrelease`, `publicar-estudio.yml`, `docs/STATUS.md`). |
| 2026-12-14 | `master` | `f256e5f` | `merge: integrar compendios/READMEs de origin/master con paquete oral 14/12, entrenador y Plan de Estudio en Releases`. |
| 2026-12-15 | `n1krov/flashcards` | `72e40bd` | `estudio: reescribir guías 02 y 03 con teoría en criollo, todas las alternativas y ejemplos ¿Y si...?` (`docs/specs/guias-rapidas/SPEC.md`, `estudio/guias-rapidas/02-*`, `03-*`, `docs/STATUS.md`). |
