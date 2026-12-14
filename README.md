# ASI-FINAL — Preparación del Examen Final (UTN FRRe)

> **Asignatura:** Administración de Sistemas de Información (I.S.I. — U.T.N. F.R.Re.)  
> **Caso transversal:** Dirección de Vialidad Provincial del Chaco (**DVP Chaco**) — TPI Parte 1 y TPI Parte 2  
> **Fechas clave:** Recepción de pautas oficiales **lunes 14/12/2026 (mediodía)** · Mesa de examen **miércoles 16/12/2026**

---

## Descarga rápida de material compilado (PDF, EPUB y Flashcards)

Cada actualización en `master` compila automáticamente los documentos Markdown y empaqueta todo el material listo para leer en PC, tablet, celular o e-reader:

- **[GitHub Releases — Última versión (`estudio-al-dia`)](https://github.com/n1krov/ASI-FINAL/releases/latest)**
  - Descarga individual por archivo en **`[📄 PDF]`**, **`[📱 EPUB]`** y **`[🌐 HTML Interactivo]`**.
  - **Compendio completo indexado por carpeta** (`[📄 PDF Completo]` y `[📱 EPUB Completo]`: todos los archivos de cada sección unidos con índice y capítulos).
  - Paquetes **`.zip`** por sección (`Guias-Rapidas-Completas.zip`, `Apuntes-Completos.zip`, `Diagramas-Completos.zip`, `Flashcards-Interactivas.zip`).
  - Paquete integrador completo **`ASI-FINAL-Completo.zip`**.

---

## Cómo estudiar con este repositorio (cero memoria mecánica)

La consigna de la cátedra es clara: *"estudiar bien tus dos TPs, con la teoría asociada"*. El material está ordenado en 4 capas progresivas para **entender decisiones, alternativas y flancos críticos** en lugar de recitar definiciones:

1. **Guías Rápidas (`estudio/guias-rapidas/`)** — Hojas ágiles de 1–2 carillas por bloque con autores, fórmulas, decisiones del TPI y blindaje de los **10 flancos débiles** y **14 trampas de cátedra**.
2. **Apuntes Explicativos (`estudio/apuntes/`)** — Prosa clara que explica la teoría oficial desde cero (incluidos los temas ausentes en los TPs) y fundamenta cada decisión de TP1 y TP2 sobre la DVP.
3. **Diagramas Visuales (`estudio/diagramas/`)** — 19 diagramas Mermaid (árboles de decisión *"¿Y si...?"*, flujos de proceso, pirámides, comparativas y mapa transversal de la DVP).
4. **Flashcards Interactivas (`estudio/flashcards/`)** — App HTML offline (`ASI-FINAL_Flashcards.html`) con **120 tarjetas** exclusivas de Unidades I, III y VI + caso DVP, modo estudio inteligente y mezcla aleatoria.

---

## Alcance temático y autores oficiales

| Bloque | Caso Práctico (TPI) | Teoría Oficial (`material/`) | Autores de Cátedra |
|---|---|---|---|
| **Bloque A** | TP1 (`Escenario`, `Trabajo Práctico - Parte 1`) | **Unidad I** — Planificación Estratégica de SI/TI | Chiavenato (Tavistock, Recursos, Racionalidad), Andreu/Ricart/Valor, Edwards/Ward/Bytheway (McFarlan, Parsons, Parker), Robson (Keen, Hochstrasser/Griffiths, Clarke McKee, Silk, Parker/Benson), Palom Izquierdo, Kendall & Kendall |
| **Bloque B** | TP2 Sec. 1–2 (`Diccionario de Competencias`, `Nuevo Organigrama`, `Trabajo Práctico - Parte 2`) | **Unidad III** — Subsistema de Aplicación (RRHH + RUO + HW/SW) | Chiavenato (Socialización, Roles, Diseño Situacional, DyAC, Equipos, Evaluación), Robson (RUO), Puigjaner (Rendimiento vs. Prestaciones), Molero (Niveles 0–5, UPN, Predicción) + Martha Alles (en TP2) |
| **Bloque C** | TP2 Sec. 3 (`Trabajo Práctico - Parte 2`) | **Unidad VI** — Seguridad y Auditoría de SI/TI | Robson (Cap. 13), Alberto R. Lardent (Caps. 20–26), Mario Piattini & Emilio del Peso (Cap. 22), Prof. Soria Ojeda, ISACA *(+ IRAM-ISO/IEC 27001/27002 en TP2)* |

> **Alcance deliberado:** En `material/` no hay teoría oficial de Unidades II, IV y V; por criterio de eficiencia, el estudio se concentra estrictamente en **U.I, U.III y U.VI** y sus brechas críticas, salvo que las pautas del 14/12 indiquen otra cosa.

---

## Mapa del repositorio

```text
ASI-FINAL/
├── README.md                 # Esta guía general del proyecto
├── GEMINI.md                 # Reglas estrictas, límites de fuentes y protocolo SDD/Git
├── material/                 # [INMUTABLE] 17 PDFs oficiales/TPI + HTML base de cátedra
├── docs/                     # Fuente Única de Verdad, matriz TPI↔Teoría, plan y specs SDD
│   ├── README.md             # Índice de documentación y especificaciones
│   └── STATUS.md             # Bitácora actualizada del proyecto
├── estudio/                  # Entregables de estudio generados desde docs/specs/
│   ├── README.md             # Hub de navegación de guías, apuntes, diagramas y flashcards
│   ├── guias-rapidas/        # 4 guías de defensa y blindaje crítico
│   ├── apuntes/              # 3 apuntes explicativos (Bloques A, B y C)
│   ├── diagramas/            # 4 archivos con 19 diagramas Mermaid
│   └── flashcards/           # App HTML offline + JSON maestro + builder (ver flashcards/README.md)
├── toolchain/                # Pipeline Pandoc + LuaLaTeX + EPUB3 + Mermaid + mkrelease
│   └── README.md             # Uso local y arquitectura editorial
└── .github/workflows/        # CI/CD que publica automáticamente en GitHub Releases
```

---

## Reglas de rigor y flujo local

- **Fuente única de verdad:** Todo contenido en `docs/` y `estudio/` proviene exclusivamente de `material/`. `material/` es estrictamente de solo lectura y nunca se altera.
- **Trazabilidad SDD:** Ningún entregable en `estudio/` se redacta sin su especificación previa en `docs/specs/`.
- **Comandos útiles en local:**

```bash
# Validar y recompilar las 120 flashcards HTML offline
python3 estudio/flashcards/build.py

# Compilar un archivo Markdown a PDF y EPUB3 en build/
./toolchain/bin/md2doc -y --all estudio/apuntes/01-apunte-bloque-a-unidad-i-tp1.md
```
