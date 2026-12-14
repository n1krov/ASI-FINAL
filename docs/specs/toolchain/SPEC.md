# SPEC — Pipeline Editorial (`toolchain/`) y Publicación Automática en GitHub Releases

> **Tipo:** Especificación SDD (Infraestructura Editorial)  
> **Carpetas destino:** `toolchain/`, `.github/workflows/publicar-estudio.yml`  
> **Trazabilidad:** Basado en `GEMINI.md`, `docs/01-arquitectura-repo.md`, `docs/STATUS.md` y la extracción funcional selectiva desde `ASI-test/toolchain/` + `ASI-test/.github/workflows/editorial-ci.yml`.

---

## 1. Objetivo

Proveer un **toolchain editorial autocontenido** (`toolchain/`) y un workflow de GitHub Actions (`.github/workflows/publicar-estudio.yml`) sin Docker que, ante cada push a `master` (o ejecución manual `workflow_dispatch`), compile automáticamente todos los entregables Markdown de `estudio/` (individuales y **compendios unificados indexados** por carpeta mediante `mkcompendio`) y las apps HTML interactivas, y publique o actualice un **GitHub Release continuo (`estudio-al-dia`, marcado como `Latest`)** con:
- Descarga individual en 1 clic por documento: **`[📄 PDF]`**, **`[📱 EPUB]`** y **`[🌐 HTML Interactivo]`** (flashcards y entrenador por apuntes).
- Apartado destacado **`Plan de Estudio Paso a Paso`** al inicio del Release con enlaces directos ordenados (Paso 1 → Paso 5) y paquete esencial **`Plan-de-Estudio-Oral.zip`**.
- Compendio unificado e indexado por carpeta (**`[📄 PDF Completo]`** y **`[📱 EPUB Completo]`**: `Guias-Rapidas-Completas`, `Apuntes-Completos`, `Diagramas-Completos`, `Simulacros-Completos`).
- Paquetes **`.zip` por directorio** (`Apuntes-Completos.zip`, `Guias-Rapidas-Completas.zip`, `Diagramas-Completos.zip`, `Simulacros-Completos.zip`, `Flashcards-Interactivas.zip`).
- Paquete integrador total **`ASI-FINAL-Completo.zip`**.

---

## 2. Alcance de Entradas y Salidas

| Origen en el repo | Salida compilada (`build/`) | Paquete `.zip` en Release | Notas específicas |
|---|---|---|---|
| `estudio/apuntes/*.md` | `build/apuntes/<nombre>.{pdf,epub,tex}` + `Apuntes-Completos.{pdf,epub}` | `Apuntes-Completos.zip` | Activa TOC (`--toc --toc-depth=2`) en PDF |
| `estudio/guias-rapidas/*.md` | `build/guias-rapidas/<nombre>.{pdf,epub,tex}` + `Guias-Rapidas-Completas.{pdf,epub}` | `Guias-Rapidas-Completas.zip` | Auto-activa perfil `--guia` (`margin=1.4cm`, `9.5pt`, `linestretch=1.05`) |
| `estudio/diagramas/*.md` | `build/diagramas/<nombre>.{pdf,epub,tex}` + `Diagramas-Completos.{pdf,epub}` | `Diagramas-Completos.zip` | Renderiza bloques `mermaid` a PDF vectorial / PNG 2x |
| `estudio/simulacros/*.md` | `build/simulacros/<nombre>.{pdf,epub,tex}` + `Simulacros-Completos.{pdf,epub}` | `Simulacros-Completos.zip` | Se incluye automáticamente cuando existan archivos |
| `estudio/flashcards/` | `build/flashcards/ASI-FINAL_Flashcards.html` y `ASI-FINAL_Entrenador.html` | `Flashcards-Interactivas.zip` | Ejecuta `estudio/flashcards/build.py` + `entrenador/build.py` y publica ambos HTML |
| Todo `build/` | — | `ASI-FINAL-Completo.zip` | Contiene todas las subcarpetas compiladas |

> **Regla crítica de CI respecto a `material/`:** Los 17 PDFs de `material/` son fuentes originales versionadas intencionalmente e inmutables. El workflow **nunca** rechaza `material/*.pdf`; solo verifica que `estudio/` no tenga `.pdf`/`.epub` versionados y que `estudio/flashcards/build.py` valide correctamente.

---

## 3. Requisitos Editoriales y Técnicos

1. **Tipografía y emojis a color:** Fuentes embebidas en `toolchain/pandoc/fonts/` (`Libertinus Serif`, `Inter`, `JetBrains Mono`) con cascada `Noto Color Emoji` + `DejaVu Sans` / `DejaVu Sans Mono` en LuaLaTeX (`estilo.tex` + `preambulo.lua`).
2. **Cuadros y tablas prolijas (`tablas-prolijas.lua` + `tablas-listas.lua` + `tablas-matriz.lua`):**
   - Conversión de `<br>` / `<br/>` dentro de celdas a saltos de línea nativos (`LineBreak`).
   - Soporte de viñetas Unicode en celdas (`•`) como listas reales y marcadores `<!-- matriz-2x2 -->`, `<!-- cuadricula -->`, `valign`/`hvalign`.
   - Ajuste automático de tablas anchas (`ncols >= 5` o 4 columnas densas sin marcador matriz/cuadrícula) mediante reducción proporcional de fuente (`\small` / `\footnotesize`), `\tabcolsep=4pt` y anchos ponderados por contenido para evitar desbordes horizontales.
3. **Citas y fórmulas matemáticas:**
   - Citas `>` renderizadas como cuadros con barra lateral azul y fondo celeste (`estilo.tex` / `estilo-epub.css`).
   - Fórmulas en bloque (`$$ ... $$`) largas partidas automáticamente (`cortar-formulas.lua`) en PDF y renderizadas con MathML en EPUB3.
4. **Diagramas Mermaid (`mermaid.lua` + `mermaid-config.json`):**
   - Renderizado mediante `mmdc`: intenta `--pdfFit` para PDF vectorial en LaTeX (`MERMAID_LATEX_FORMAT=auto|pdf|png`) y, si `--pdfFit` falla en el entorno Chrome/Puppeteer, cae automáticamente a PNG alta resolución (`-s 2 -b white`) acotado a `width=\linewidth, height=0.85\textheight, keepaspectratio`. En EPUB3 usa `.png -s 2 -b white`, compartiendo caché SHA-1 en `build/.mermaid-cache/` y capturando stderr de `mmdc` para diagnóstico real.
   - Fallback limpio con aviso a `stderr` si `mmdc` no está instalado localmente; fallo obligatorio en CI (`--strict-mermaid` / `STRICT_MERMAID=1`).
5. **Títulos, compendios y CLI local (`toolchain/bin/md2doc` y `toolchain/bin/mkcompendio`):**
   - `md2doc` soporta `--pdf`, `--epub`, `--tex` (LaTeX standalone), `--all`, `--guia`, `--toc`, `--toc-depth N`, `--strict-pdf`, `--strict-mermaid`, `--no-pdf-check`, `-y`, `-o`.
   - Extrae automáticamente el primer `# H1` como `title` (cuando no hay YAML frontmatter) evitando duplicarlo en el cuerpo.
   - Incluye el verificador automático de calidad PDF (`Overfull \vbox`, `Overfull \hbox > 12pt`, `Float too large`, `Missing character`, páginas en blanco, invasión de márgenes).
   - `mkcompendio` combina todos los `.md` de cada carpeta de estudio (excluyendo `README.md`) con portada YAML, índice (`--toc --toc-depth=2`) y saltos de capítulo `\clearpage`, generando `*-Completos.{pdf,epub}` dentro de `build/<carpeta>/`.
6. **Publicación atómica (`toolchain/bin/mkrelease`):**
   - Default `--repo n1krov/ASI-FINAL`, `--tag estudio-al-dia` (`Latest`), más soporte `--historical` para tags `v*` y `--dry-run` para pruebas locales.
   - Sube assets con `--clobber` y elimina solo assets huérfanos obsoletos.

---

## 4. Exclusiones Deliberadas

- **Sin** imagen Docker / `Dockerfile` (por ahora).
- **Sin** `pdf2md` ni `mdnorm` (no hacen falta para este repositorio).
- **Sin** modificación alguna de `material/` ni de `ASI-test/`.

---

## 5. Criterios de Verificación (*Definition of Done*)

1. `python3 estudio/flashcards/build.py` valida las 120 tarjetas sin error.
2. `./toolchain/bin/md2doc -y --all estudio/apuntes/*.md estudio/guias-rapidas/*.md` genera todos los `.pdf` y `.epub` sin errores críticos de maquetación (`Overfull \vbox`, páginas en blanco o desbordes graves).
3. `./toolchain/bin/md2doc -y --tex` genera `.tex` válido.
4. `./toolchain/bin/md2doc -y --all estudio/diagramas/*.md` compila sin abortar localmente (aviso limpio si falta `mmdc`) y `mermaid.lua` + `mermaid-config.json` quedan listos para `--strict-mermaid` en CI.
5. `./toolchain/bin/mkrelease --dry-run build/release-preview` produce `notas.md`, los `.zip` por carpeta, `ASI-FINAL-Completo.zip` y los archivos individuales.
6. `git diff --name-only material/` devuelve vacío y `build/` queda ignorado en `.gitignore`.
