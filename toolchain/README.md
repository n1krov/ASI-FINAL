# Toolchain Editorial (`toolchain/`)

Pipeline autocontenido para convertir los documentos Markdown de `estudio/` a **LaTeX (`.tex`)**, **PDF (`LuaLaTeX`)** y **EPUB3** mediante **Pandoc** (con renderizado Mermaid), y publicarlos automáticamente junto con las flashcards HTML en **GitHub Releases**.

> **Especificación:** [../docs/specs/toolchain/SPEC.md](../docs/specs/toolchain/SPEC.md)  
> **Workflow CI/CD:** [../.github/workflows/publicar-estudio.yml](../.github/workflows/publicar-estudio.yml)

---

## 1. Arquitectura de `toolchain/`

```text
toolchain/
├── bin/
│   ├── md2doc            # CLI de compilación Markdown -> .tex / .pdf / .epub (+ chequeo de calidad PDF)
│   ├── mkcompendio       # Generador de compendios unificados e indexados por carpeta (PDF + EPUB3)
│   └── mkrelease         # Empaquetador ZIP + publicador atómico en GitHub Releases
└── pandoc/
    ├── defaults/         # pdf.yaml, epub.yaml, metadatos.yaml
    ├── filters/          # Filtros Lua: preambulo, mermaid, cortar-formulas, centrar-imagenes, tablas-*
    ├── fonts/            # Libertinus Serif, Inter y JetBrains Mono embebidas
    ├── mermaid/          # mermaid-config.json (tema base y tipografía)
    └── templates/        # estilo.tex (LuaLaTeX) y estilo-epub.css (EPUB3)
```

---

## 2. Uso local (`toolchain/bin/md2doc`)

```bash
# Generar PDF (salida automática en build/<subcarpeta>/<archivo>.pdf)
./toolchain/bin/md2doc -y estudio/apuntes/01-apunte-bloque-a-unidad-i-tp1.md

# Generar PDF y EPUB3 en una pasada
./toolchain/bin/md2doc -y --all estudio/apuntes/*.md estudio/guias-rapidas/*.md

# Generar código fuente LaTeX (.tex) para inspeccionar
./toolchain/bin/md2doc -y --tex estudio/apuntes/01-apunte-bloque-a-unidad-i-tp1.md

# Perfil compacto manual (se auto-activa en estudio/guias-rapidas/)
./toolchain/bin/md2doc -y --guia --all estudio/guias-rapidas/*.md
```

### Opciones disponibles en `md2doc`

| Flag | Efecto |
|---|---|
| `-y`, `--yes` | No pedir confirmación interactiva |
| `--pdf` / `--epub` / `--tex` / `--all` | Formato de salida (`--all` genera PDF + EPUB3) |
| `--guia` / `--no-auto-guia` | Activa/desactiva perfil compacto (`margin=1.4cm`, `9.5pt`, `linestretch=1.05`) |
| `--toc` / `--toc-depth N` | Activa índice (TOC) en PDF y define profundidad (`1` a `6`, defecto `2`) |
| `--strict-pdf` | Falla si el verificador detecta avisos de maquetación (`Overfull`, páginas en blanco, etc.) |
| `--strict-mermaid` | Exige que `mmdc` esté disponible y renderice todos los diagramas sin errores |
| `--no-pdf-check` | Omite el verificador automático de calidad PDF (`pdftotext`/`pdfimages`) |
| `-o`, `--output <ruta>` | Carpeta o archivo de salida personalizado |
| `-i`, `--imagenes <dir>` | Directorio extra para resolver imágenes locales |

### Compendios unificados e indexados (`toolchain/bin/mkcompendio`)

Combina todos los `.md` de cada carpeta (excluyendo `README.md`) en un solo **PDF y EPUB3 indexados** con portada, tabla de contenidos (`--toc --toc-depth=2`) y saltos de capítulo:

```bash
# Generar compendios (PDF + EPUB3) de todas las carpetas con contenido
./toolchain/bin/mkcompendio --all

# Generar solo para carpetas específicas
./toolchain/bin/mkcompendio --all apuntes guias-rapidas
```

Genera en `build/<carpeta>/`: `Guias-Rapidas-Completas.{pdf,epub}`, `Apuntes-Completos.{pdf,epub}`, `Diagramas-Completos.{pdf,epub}` y (cuando exista Fase 6) `Simulacros-Completos.{pdf,epub}`.

### Variables de entorno relevantes (Mermaid)

| Variable | Defecto | Uso |
|---|---|---|
| `MERMAID_CACHE_DIR` | `build/.mermaid-cache` | Caché SHA-1 de diagramas renderizados |
| `MERMAID_LATEX_FORMAT` | `auto` | `auto` intenta `--pdfFit` y cae automáticamente a PNG alta resolución si Chrome `printToPDF` falla; acepta también `pdf` o `png` |
| `MERMAID_SCALE` | `2` | Factor de escala `-s` para renders PNG de Mermaid |
| `MERMAID_PUPPETEER_CONFIG` | *(autogenerado si hay Chrome)* | JSON de Puppeteer (flags `--no-sandbox`, `--disable-dev-shm-usage`, `--disable-gpu`) |
| `STRICT_MERMAID` | `0` | En `1` (como `--strict-mermaid`), aborta si falla el render de un diagrama |

### Qué incluye la maquetación

- **Fuentes embebidas:** `Libertinus Serif` (cuerpo), `Inter` (títulos) y `JetBrains Mono` (código), con cascada `Noto Color Emoji` + `DejaVu Sans` para emojis (`🔴`, `🟠`, `🟡`, `⚠️`) y símbolos (`→`, `↔`).
- **Tablas prolijas (`tablas-prolijas.lua`, `tablas-listas.lua`, `tablas-matriz.lua`):** convierte `<br>` en celdas, respeta viñetas Unicode, soporta matrices `2x2` / cuadrículas y ajusta automáticamente tablas anchas (≥ 5 columnas).
- **Fórmulas matemáticas (`cortar-formulas.lua`):** parte ecuaciones largas en PDF y genera MathML en EPUB3.
- **Diagramas Mermaid (`mermaid.lua`):** intenta PDF vectorial (`--pdfFit`) en LaTeX con respaldo automático a PNG alta resolución (`-s 2`) acotado a `0.85\textheight` (`keepaspectratio`), compartiendo caché SHA-1 con EPUB3 y capturando la salida real de `mmdc` para diagnóstico. Si `mmdc` no está instalado localmente sin `--strict-mermaid`, deja el bloque como código sin abortar.

---

## 3. Requisitos del sistema (Ubuntu / Debian)

- `pandoc`, `perl`, `zip`, `poppler-utils` (`pdftotext`, `pdfimages`)
- `texlive-luatex`, `texlive-latex-recommended`, `texlive-latex-extra`, `texlive-fonts-recommended`, `texlive-lang-spanish`
- `fonts-noto-color-emoji`, `fonts-dejavu-core`, `fonts-dejavu-mono`
- **Opcional local / obligatorio en CI:** Chrome/Chromium + `@mermaid-js/mermaid-cli` (`mmdc`)

---

## 4. Publicación automática en GitHub Releases (`mkrelease` + CI)

Cada `git push` a `master` que modifique `estudio/`, `toolchain/` o `.github/workflows/publicar-estudio.yml` ejecuta el workflow automático:

1. Verifica que no existan `.pdf`/`.epub` compilados versionados dentro de `estudio/` (dejando `material/` intacto).
2. Valida y recompila `estudio/flashcards/ASI-FINAL_Flashcards.html`.
3. Compila todos los `.md` de `estudio/{apuntes,guias-rapidas,diagramas,simulacros}` (excluyendo `README.md`) a **PDF** y **EPUB3** con `--strict-mermaid`, y genera con `mkcompendio` los compendios indexados por carpeta (`*-Completos.{pdf,epub}`).
4. Actualiza en el lugar el Release continuo **`estudio-al-dia`** (`Latest`) con descargas individuales (`[📄 PDF]`, `[📱 EPUB]`, `[🌐 HTML Interactivo]`), compendios completos por sección (`[📄 PDF Completo]`, `[📱 EPUB Completo]`), `.zip` por carpeta y `ASI-FINAL-Completo.zip` (o genera vista previa en PRs y snapshots históricos en tags `v*`).

Para probar el empaquetado localmente sin publicar en GitHub:

```bash
./toolchain/bin/mkrelease --dry-run build/release-preview
```
