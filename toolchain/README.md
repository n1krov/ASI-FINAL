# Toolchain Editorial (`toolchain/`)

Pipeline autocontenido para convertir los documentos Markdown de `estudio/` a **LaTeX (`.tex`)**, **PDF (`LuaLaTeX`)** y **EPUB3** mediante **Pandoc**, y publicarlos automáticamente junto con las flashcards HTML en **GitHub Releases**.

---

## 1. Uso local rápido (`toolchain/bin/md2doc`)

```bash
# Generar PDF (salida en build/<subcarpeta>/<archivo>.pdf)
./toolchain/bin/md2doc -y estudio/apuntes/01-apunte-bloque-a-unidad-i-tp1.md

# Generar PDF y EPUB3 en una pasada
./toolchain/bin/md2doc -y --all estudio/apuntes/*.md estudio/guias-rapidas/*.md

# Generar código fuente LaTeX (.tex) listo para inspeccionar o ajustar
./toolchain/bin/md2doc -y --tex estudio/apuntes/01-apunte-bloque-a-unidad-i-tp1.md

# Perfil compacto manual (se auto-activa en estudio/guias-rapidas/)
./toolchain/bin/md2doc -y --guia --all estudio/guias-rapidas/*.md
```

### Qué incluye la maquetación
- **Fuentes embebidas:** `Libertinus Serif` (cuerpo), `Inter` (títulos) y `JetBrains Mono` (código), con cascada `Noto Color Emoji` + `DejaVu Sans` para emojis (`🔴`, `🟠`, `🟡`, `⚠️`) y flechas (`→`, `↔`).
- **Tablas prolijas (`tablas-prolijas.lua`, `tablas-listas.lua`, `tablas-matriz.lua`):** convierte `<br>` en celdas, respeta viñetas Unicode, soporta matrices `2x2` / cuadrículas y reduce/ajusta columnas en tablas anchas (≥ 5 columnas).
- **Fórmulas matemáticas (`cortar-formulas.lua`):** divide automáticamente ecuaciones largas en PDF y genera MathML en EPUB3.
- **Diagramas Mermaid (`mermaid.lua`):** renderiza bloques ```` ```mermaid ```` a PDF vectorial / PNG 2x cuando `mmdc` está disponible (y en GitHub Actions es obligatorio con `--strict-mermaid`).

---

## 2. Publicación automática en GitHub Releases (`mkrelease` + CI)

Cada `git push` a `master` (que toque `estudio/`, `toolchain/` o el workflow) ejecuta [.github/workflows/publicar-estudio.yml](file:///home/n1krov/repos/ASI-FINAL/.github/workflows/publicar-estudio.yml):
1. Valida y compila `estudio/flashcards/ASI-FINAL_Flashcards.html`.
2. Compila todos los `.md` de `estudio/{apuntes,guias-rapidas,diagramas,simulacros}` a **PDF** y **EPUB3** (renderizando los diagramas Mermaid).
3. Actualiza en el lugar el Release continuo **`estudio-al-dia`** (`Latest`) con descargas individuales (`[📄 PDF]`, `[📱 EPUB]`, `[🌐 HTML Interactivo]`), `.zip` por carpeta y `ASI-FINAL-Completo.zip`.

Para probar el empaquetado localmente sin subir nada a GitHub:
```bash
./toolchain/bin/mkrelease --dry-run build/release-preview
```
