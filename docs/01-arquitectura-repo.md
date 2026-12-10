# 01 — Arquitectura del Repositorio y Flujo de Trabajo (SDD)

> **Propósito:** Documentar la estructura real del repositorio `ASI-FINAL`, la jerarquía de fuentes, las convenciones de Spec-Driven Development (SDD) y las reglas operativas de Git y mantenimiento.
> **Trazabilidad:** `GEMINI.md` (secciones 2, 3, 4 y 5) e inspección directa del árbol del repositorio en rama `master` (09/12/2026).

---

## 1. Estructura Real del Repositorio

> **Nota de nomenclatura en disco:** En `GEMINI.md` la carpeta de fuentes se referencia conceptualmente como `Material/`, mientras que en disco (Linux, sensible a mayúsculas/minúsculas) el directorio real es **`material/`** (todo en minúsculas). Por regla estricta de inmutabilidad, **`material/` NO se renombra ni modifica**; todos los documentos y enlaces en `docs/` y `estudio/` utilizan la ruta real en disco `material/`.

```text
ASI-FINAL/
├── GEMINI.md                     # Reglas obligatorias, límites, flujo SDD y protocolo del agente
├── .gitignore                    # Exclusiones de sistema, editor y temporales (tmp/, __pycache__/, etc.)
├── material/                     # [INMUTABLE — SOLO LECTURA] 17 PDFs + 1 HTML de flashcards (32 MB)
│   ├── MAIN-TEORIA_Flashcards.html
│   ├── TPI-Parte-1-Alineamiento/
│   ├── TPI-Parte-2-DVP/
│   ├── Unidad-I-Completa/
│   ├── Unidad-III-Completa/
│   └── Unidad-VI-Completa/
├── docs/                         # [FUENTE DE LA VERDAD ABSOLUTA] Contexto, inventario, mapa, plan y specs
│   ├── STATUS.md                 # Bitácora viva obligatoria (se actualiza antes de cada commit)
│   ├── 00-contexto-examen.md     # Datos del examen, correo oficial y espacio reservado para el 14/12
│   ├── 01-arquitectura-repo.md   # Este documento: estructura, convenciones SDD y gobernanza
│   ├── 02-inventario-fuentes.md  # Catálogo exhaustivo y trazable de los 18 archivos de material/
│   ├── 03-mapa-tpi-teoria.md     # Matriz central TPI ↔ Teoría ↔ Autor ↔ Alternativas/¿Y si...? ↔ Flancos débiles
│   ├── 04-plan-maestro.md        # Plan de fases SDD + cronograma diario realista (09/12 al 16/12)
│   └── specs/                    # Especificaciones SDD (una subcarpeta por tipo de entregable)
│       ├── apuntes/              # Spec para apuntes conceptuales aplicados al TPI
│       ├── flashcards/           # Spec para evolución del mazo interactivo (Teoría + TPI + ¿Y si...?)
│       ├── diagramas/            # Spec para diagramas Mermaid / árboles de decisión
│       ├── guias-rapidas/        # Spec para hojas de repaso rápido y defensa de flancos débiles
│       ├── simulacros/           # Spec para simulacros de defensa oral, preguntas trampa y pautas 14/12
│       └── toolchain/            # Spec del pipeline editorial y publicación en GitHub Releases
├── estudio/                      # [ENTREGABLES GENERADOS] Construidos exclusivamente desde docs/specs/
│   ├── apuntes/
│   ├── flashcards/
│   ├── diagramas/
│   ├── guias-rapidas/
│   ├── simulacros/
│   └── assets/
├── toolchain/                    # [INFRAESTRUCTURA EDITORIAL] Conversor MD->TeX/PDF/EPUB + mkrelease
└── .github/workflows/            # CI/CD: publica PDF, EPUB, HTML y ZIPs en GitHub Releases
```

*(Las subcarpetas de `docs/specs/` y `estudio/` se crean progresivamente a medida que se aprueban y ejecutan sus respectivas fases, evitando carpetas vacías innecesarias en Fase 1).*

---

## 2. Jerarquía de Autoridad y Reglas de Integridad

Ante cualquier duda, contradicción o ambigüedad entre documentos, rige estrictamente el siguiente orden de precedencia:

1. **Nivel 1 — Autoridad Teórica Máxima:**
   - PDFs de teoría oficial de las unidades (`material/Unidad-I-Completa/`, `material/Unidad-III-Completa/`, `material/Unidad-VI-Completa/`), incluyendo `Temario`, `Aclaraciones` y `Cuestionario de Autoestudio - Resolución`.
   - *(Excepción acotada: `material/TPI-Parte-2-DVP/Diccionario de Competencias.pdf` constituye fuente autorizada específica para el marco de Martha Alles usado en TP2 Punto 1.B, siempre distinguiendo que Unidad III oficial sigue a Chiavenato).*
2. **Nivel 2 — Autoridad del Caso Práctico (lo realmente entregado):**
   - `Escenario.pdf`, `Trabajo Práctico - Parte 1.pdf`, `Trabajo Práctico - Parte 2.pdf`, `Diccionario de Competencias.pdf` y `Nuevo Organigrama.pdf`.
   - Si existe discrepancia entre el TP entregado y `Explicación - Trabajo Práctico - Parte 1/2.pdf`, **lo entregado en el TP es lo que tiene la cátedra en la mano**, y la discrepancia debe documentarse como alerta de defensa.
3. **Nivel 3 — Apoyo y Contraste:**
   - `Explicación - Trabajo Práctico - Parte 1.pdf`, `Explicación - Trabajo Práctico - Parte 2.pdf` y `MAIN-TEORIA_Flashcards.html`.
   - Muy útiles como contraste y referencia rápida, pero **nunca** prevalecen sobre el Nivel 1 ni el Nivel 2.

### Límites estrictos
- **Cero fuentes externas:** Prohibido incorporar conceptos, autores, normas o definiciones que no figuren en `material/` o `docs/`. Si algo falta para responder una consigna, se señala explícitamente como brecha y se consulta al usuario.
- **Inmutabilidad de `material/`:** Jamás editar, mover, renombrar ni eliminar archivos dentro de `material/`.
- **Trazabilidad obligatoria:** Todo documento en `docs/` y todo entregable en `estudio/` debe declarar en su encabezado qué archivos y secciones exactas de `material/` y `docs/03-mapa-tpi-teoria.md` consume.

---

## 3. Flujo Spec-Driven Development (SDD)

Cada entregable de estudio sigue un ciclo estricto de 4 pasos:

1. **Base verificada (`docs/00` a `docs/04`):** Toda especificación se alimenta de la fuente de la verdad consolidada. Si cambian las pautas (ej. lunes 14/12), primero se actualiza `docs/00-contexto-examen.md` y `docs/04-plan-maestro.md`.
2. **Especificación previa (`docs/specs/<tipo>/<nombre>-spec.md`):** Antes de redactar contenido o código en `estudio/`, la spec debe definir obligatoriamente:
   - **Objetivo pedagógico:** qué problema real del examen resuelve y por qué aporta alto retorno en poco tiempo.
   - **Fuentes exactas:** archivos/páginas de `material/` y filas/secciones de `docs/03-mapa-tpi-teoria.md`.
   - **Estructura y formato:** extensión objetivo, lenguaje claro, formato visual/técnico, reglas de no-memorización.
   - **Criterios de verificación (Definition of Done):** cómo se valida fidelidad teórica, ausencia de contradicciones y utilidad para defensa oral/escrita.
3. **Generación incremental (`estudio/<tipo>/`):** Construir por bloques manejables, contrastando cada entregable contra su spec y contra la jerarquía de autoridad.
4. **Cierre y registro (`docs/STATUS.md` + commit en `master`):** Actualizar bitácora y commitear el bloque verificado.

---

## 4. Protocolo Operativo de Git y Mantenimiento

- **Rama única de trabajo:** `master` (nunca renombrar ni migrar a `main`).
- **Inspección obligatoria al iniciar cada sesión/tarea:** revisar `git status`, `git log -n 5`, `git diff` y leer `docs/STATUS.md` antes de modificar archivos.
- **Actualización obligatoria de `docs/STATUS.md`:** ningún commit se realiza sin actualizar previamente `docs/STATUS.md`.
- **Convención de mensajes de commit (en español):**
  - `docs: ...` para cambios en fuente de verdad y bitácora.
  - `spec: ...` para nuevas especificaciones o ajustes en `docs/specs/`.
  - `estudio: ...` para entregables generados en `estudio/`.
- **Prohibición de `git push`:** El agente nunca ejecuta `git push`; la sincronización remota es responsabilidad exclusiva del usuario.
- **Archivos temporales de extracción:** Cualquier texto extraído de PDFs para inspección se guarda fuera del repositorio (o en rutas ignoradas por `.gitignore`), nunca se commitea.
