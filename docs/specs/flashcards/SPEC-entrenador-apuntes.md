# SPEC — Entrenador Interactivo Multi-Formato por Apuntes (`entrenador`)

> **Tipo:** Especificación SDD (Evolución modular de Fase 5 — Enfoque Apuntes + TPI)  
> **Carpeta destino:** `estudio/flashcards/entrenador/`  
> **Mazo clásico preservado:** `estudio/flashcards/ASI-FINAL_Flashcards.html` (120 tarjetas) permanece intacto a un costado.  
> **Trazabilidad:** Basado estrictamente en `GEMINI.md`, `docs/00-contexto-examen.md`, `docs/01-arquitectura-repo.md`, `docs/03-mapa-tpi-teoria.md` (`TP1-01`..`TP1-10`, `Bloque D`, `Bloque E`), `estudio/apuntes/01-apunte-bloque-a-unidad-i-tp1.md`, `estudio/guias-rapidas/01-guia-bloque-a-tp1-unidad-i.md`, `estudio/guias-rapidas/04-blindaje-flancos-y-trampas.md` y los archivos inmutables de `material/Unidad-I-Completa/` y `material/TPI-Parte-1-Alineamiento/`.

---

## 1. Objetivo Pedagógico y Separación del Mazo Clásico

Proveer un **entrenador interactivo offline (desktop y móvil)** estructurado directamente según las **secciones de los apuntes explicativos (`estudio/apuntes/`)**, combinando teoría oficial, bajada al TPI (DVP Chaco) y blindaje de flancos/escenarios *"¿Y si...?"*, con **explicación sencilla obligatoria** en cada ejercicio para estudiar por comprensión causal y no por memoria mecánica.

- **Convivencia limpia:** El mazo clásico (`estudio/flashcards/ASI-FINAL_Flashcards.html`, `flashcards-data.json`, `template.html`, `build.py`) NO se modifica.
- **Nuevo entregable:** `estudio/flashcards/entrenador/ASI-FINAL_Entrenador.html`, compilado desde `data/meta.json` + `data/u<N>/*.json` + `template.html` mediante `estudio/flashcards/entrenador/build.py`.

---

## 2. Arquitectura Escalable de Datos (`data/`)

La carpeta `estudio/flashcards/entrenador/data/` separa la configuración global de los bancos por unidad y sección del apunte:

```text
estudio/flashcards/entrenador/
├── build.py                     # Validador estricto y compilador -> ASI-FINAL_Entrenador.html
├── template.html                # App web offline multi-formato (5 motores)
├── ASI-FINAL_Entrenador.html    # Entregable autocontenido generado (funciona en file://)
└── data/
    ├── meta.json                # Registro de unidades, secciones de apunte, enfoques, formatos y niveles
    └── u1/                      # Bloque A — Unidad I + TP1 DVP (72 preguntas iniciales)
        ├── s0-contexto-dvp.json
        ├── s1-chiavenato.json
        ├── s2-andreu-si-ti.json
        ├── s3-planificacion.json
        ├── s4-valor-inversiones.json
        ├── s5-cartera-parsons.json
        └── s6-niveles-kendall-ia.json
```

Para incorporar **Unidad III**, **Unidad VI** u otras unidades en el futuro, basta con registrar sus secciones en `data/meta.json`, crear los archivos `data/u<N>/s*.json` y ejecutar `python3 estudio/flashcards/entrenador/build.py`, sin tocar `template.html` ni `build.py`.

---

## 3. Esquema JSON de Preguntas y Formatos Soportados

### 3.1. Campos comunes obligatorios
Cada ítem en `data/u<N>/*.json` (el archivo puede ser un array `[...]` o `{ "questions": [...] }`) debe incluir:

| Campo | Tipo | Valores / Regla |
|---|---|---|
| `id` | string | Único en todo el banco (ej. `u1-s1-01`). |
| `unit` | int | Unidad registrada en `meta.json` (`1`, `3`, `6`, ...). |
| `section` | string | ID de sección registrada en la unidad (`s0`..`s6`). |
| `scope` | string | `"teoria"` \| `"tpi"` \| `"flanco"`. |
| `level` | int | `1` (Conceptos) \| `2` (Aplicación) \| `3` (Casos y ¿Y si...?). |
| `format` | string | `"vf"` \| `"single"` \| `"multi"` \| `"dnd"` \| `"flashcard"`. |
| `tag` | string | Etiqueta breve de autor o tema (ej. `"Tavistock"`, `"Andreu 5.5"`). |
| `prompt` | string | Consigna clara (no vacía). |
| `hint` | string | Opcional: pista socrática breve antes de responder. |
| `explanation` | string | **Obligatoria.** Explicación sencilla del *por qué* (sin memoria mecánica). |
| `source` | string | Trazabilidad explícita (sección del apunte + autor/página de `material/`). |

### 3.2. Campos específicos por `format`

1. **`vf` (Verdadero / Falso):**
   - `answer`: booleano (`true` o `false`).
2. **`single` (Opción múltiple — 1 respuesta):**
   - `options`: lista de 4 objetos `{ "id": "a", "text": "..." }`.
   - `correct`: string con el `id` correcto (`"a"`..`"d"`).
   - `optionFeedback` *(opcional)*: objeto `{ "<id>": "motivo por el cual esa opción es correcta o errónea" }`.
3. **`multi` (Selección múltiple — 1 o varias respuestas):**
   - `options`: lista de 4 o 5 objetos `{ "id": "a", "text": "..." }`.
   - `correct`: lista no vacía de `id`s correctos (ej. `["a", "c"]`).
4. **`dnd` (Drag & Drop — Arrastrar y soltar / Tocar para ubicar):**
   - `dndMode`: `"match"` (clasificar fichas en zonas) o `"order"` (ordenar secuencia).
   - Si `"match"`:
     - `zones`: lista `[{ "id": "z1", "title": "...", "subtitle": "..." }, ...]`.
     - `items`: lista `[{ "id": "i1", "text": "...", "zone": "z1" }, ...]` (cada `zone` debe existir en `zones`).
   - Si `"order"`:
     - `items`: lista `[{ "id": "i1", "text": "..." }, ...]`.
     - `correctOrder`: lista con todos los `id`s de `items` en el orden exacto esperado.
5. **`flashcard` (Flashcard tradicional frente/dorso):**
   - `answer`: string estructurada con `**negrita**`, `` `código` `` y viñetas `- ` / `· `.

---

## 4. Requisitos Funcionales de la Interfaz (`template.html`)

1. **Filtros combinables en vivo:**
   - **Unidad** (muestra conteo real y deshabilita con chip `Próx.` unidades aún sin preguntas).
   - **Sección del Apunte** (con mini-barra de progreso `Me la sé` por sección).
   - **Enfoque** (`Todos` / `Teoría` / `TPI · DVP` / `Flancos y ¿Y si...?`).
   - **Formato** (`Todos` / `V/F` / `1 Opción` / `Múltiple` / `Drag & Drop` / `Flashcard`).
   - **Nivel** (`Todos` / `Conceptos` / `Aplicación` / `Casos y ¿Y si...?`).
   - Toggle **`Solo para repasar / falladas`**.
2. **Accesibilidad y doble interacción en Drag & Drop:**
   - Funciona tanto con **arrastre HTML5** (desktop) como con **clic/tap-para-ubicar** (tocar ficha en el banco → tocar zona destino; tocar ficha ubicada para devolverla; botones `↑`/`↓` en modo `order`), garantizando uso fluido en móvil y teclado.
3. **Corrección pedagógica inmediata:**
   - En `vf`, `single`, `multi` y `dnd`, al comprobar muestra el resultado detallado (acertadas, faltantes, sobrantes o ubicación correcta), despliega automáticamente la **Explicación sencilla** + **Fuente**, permite reintentar y ofrece ajuste rápido del estado (`No la sé` / `Para repasar` / `Me la sé`).
   - En `flashcard`, el frente muestra pregunta + pista opcional y el dorso muestra la respuesta + explicación sencilla + botones de autoevaluación (`1`, `2`, `3`).
4. **Motores de entrenamiento y persistencia:**
   - **Modo Estudio Inteligente (`I`):** progresión adaptativa en 3 escalones (`No la sé` → `Para repasar` → `Me la sé`), cola persistente (`smartQueues`), barra en vivo de 3 estados y pantalla de completado al 100% con reinicio selectivo.
   - **Modo Aleatorio persistente (`M`):** mezcla el mazo filtrado y guarda el orden en `localStorage` (`storageKey` propia e independiente del mazo clásico).
   - Tema Claro/Oscuro, ajuste de tamaño de fuente (`Aa`) y **Exportar / Importar progreso JSON**.

---

## 5. Criterios de Verificación (*Definition of Done*)

- **Cero fuentes externas:** `grep` de `Luftman|Venkatraman|COBIT|NIST|ITIL|COSO|TOGAF` en `estudio/flashcards/entrenador/` devuelve `0` coincidencias.
- **Inmutabilidad:** `material/` y el mazo clásico (`estudio/flashcards/{ASI-FINAL_Flashcards.html, flashcards-data.json, template.html, build.py}`) sin modificaciones.
- **Validación técnica:**
  - `python3 estudio/flashcards/entrenador/build.py` termina con código `0`, compila `ASI-FINAL_Entrenador.html` con **≥ 70 preguntas** en Unidad I cubriendo las 7 secciones (`s0`..`s6`), los 5 formatos (`vf`, `single`, `multi`, `dnd`, `flashcard`) y los 3 enfoques (`teoria`, `tpi`, `flanco`).
  - Sintaxis JS validada con `node --check`.
  - Prueba conductual automatizada en Node verificando calificación de los 5 formatos, filtros combinados, Estudio Inteligente y persistencia en `localStorage`.
