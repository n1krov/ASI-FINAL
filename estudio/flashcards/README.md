# Flashcards Interactivas — ASI-FINAL (`estudio/flashcards/`)

Aplicación web **100% offline** en un único archivo HTML autocontenido para entrenar **teoría oficial (U.I, U.III, U.VI)**, **decisiones del TPI (DVP Chaco)** y **escenarios *"¿Y si...?"***.

> **Especificación:** [docs/specs/flashcards/SPEC.md](../../docs/specs/flashcards/SPEC.md)  
> **Descarga directa desde Releases:** [ASI-FINAL_Flashcards.html](https://github.com/n1krov/ASI-FINAL/releases/latest)

---

## 1. Cómo usarlas

1. Abrí [`ASI-FINAL_Flashcards.html`](ASI-FINAL_Flashcards.html) directamente en cualquier navegador de escritorio o celular (funciona con `file://`, sin servidor ni internet).
2. El progreso se guarda automáticamente en `localStorage` del navegador.
3. Podés hacer copias de seguridad o pasar tu progreso entre PC y celular con **Exportar JSON** / **Cargar JSON**.

---

## 2. Composición del mazo (120 tarjetas)

- **Unidades (exclusivas del alcance evaluable):**
  - **Unidad I (Planificación Estratégica):** 38 tarjetas
  - **Unidad III (Subsistema de Aplicación):** 40 tarjetas
  - **Unidad VI (Seguridad y Auditoría):** 42 tarjetas
- **Tipos:** **Teoría Oficial** (`84`) · **TPI · DVP** (`36`)
- **Niveles:** `1 — Conceptos` · `2 — Aplicación` · `3 — Casos y ¿Y si...?`

---

## 3. Funcionalidades principales

- **Filtros combinables:** Unidad (`Todas`, `U1`, `U3`, `U6`), Tipo (`Todas`, `Teoría`, `TPI · DVP`), Nivel (`Todos`, `1`, `2`, `3`) y toggle **Solo para repasar**.
- **Modo Estudio Inteligente (`I`):** Cola adaptativa persistente que ordena la sesión por prioridad y exige consolidar escalones (`No la sé` → `Para repasar` → `Me la sé`) hasta completar el 100% del subconjunto filtrado, con barra de estado en vivo y `Reiniciar mazo` selectivo.
- **Modo Aleatorio persistente (`M`):** Mantiene un orden barajado entre recargas, con botones rápidos *Mezclar ahora* y *Orden original*.
- **Tema Claro / Oscuro** y posibilidad de agregar preguntas propias desde la interfaz (`+ Pregunta`).

### Atajos de teclado

| Tecla | Acción |
|---|---|
| `Espacio` | Dar vuelta la tarjeta (ver respuesta / volver a pregunta) |
| `1` *(en el dorso)* | Marcar como **No la sé** |
| `2` *(en el dorso)* | Marcar como **Para repasar** |
| `3` *(en el dorso)* | Marcar como **Me la sé** |
| `←` / `→` | Tarjeta anterior / siguiente (o saltar en modo inteligente) |
| `M` | Activar / desactivar modo aleatorio |
| `I` | Activar / desactivar modo estudio inteligente |
| `Esc` | Cerrar modal abierto |

---

## 4. Cómo editar o ampliar el mazo maestro

Nunca edites a mano `ASI-FINAL_Flashcards.html` (es un artefacto compilado):

1. Editá [`flashcards-data.json`](flashcards-data.json) respetando el esquema de cada tarjeta:
   - **Obligatorios:** `id` (único), `u` (`1`, `3` o `6`), `l` (`1`, `2` o `3`), `type` (`"teoria"` o `"tpi"`), `q` (pregunta), `a` (respuesta).
   - **Opcionales:** `h` (pista), `tag` (etiqueta temática/autor).
2. Ejecutá el validador y compilador:

```bash
python3 estudio/flashcards/build.py
```

`build.py` verifica integridad de esquema, unicidad de IDs, unidades/niveles válidos y **bloquea automáticamente** términos externos prohibidos fuera de la bibliografía oficial de `material/`.
