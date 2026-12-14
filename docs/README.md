# Documentación y Fuente Única de Verdad (`docs/`)

> **Rol en el proyecto:** `docs/` concentra el contexto oficial del examen, el inventario completo de `material/`, la auditoría crítica TPI ↔ Teoría, el plan maestro y todas las especificaciones **Spec-Driven Development (SDD)** que gobiernan la generación de `estudio/` y `toolchain/`.

---

## 1. Jerarquía de Autoridad sobre `material/`

Ante cualquier duda o discrepancia, todo documento en `docs/` y `estudio/` respeta estrictamente este orden (detallado en [01-arquitectura-repo.md](01-arquitectura-repo.md)):

1. **Nivel 1 — Autoridad Teórica Máxima:** PDFs de teoría oficial, `Temario`, `Aclaraciones` y `Cuestionario de Autoestudio - Resolución` en `material/Unidad-*-Completa/`.
2. **Nivel 2 — Autoridad del Caso Práctico (lo entregado):** `Escenario.pdf`, `Trabajo Práctico - Parte 1.pdf`, `Trabajo Práctico - Parte 2.pdf`, `Diccionario de Competencias.pdf` y `Nuevo Organigrama.pdf`.
3. **Nivel 3 — Apoyo y Contraste:** `Explicación - Trabajo Práctico - Parte 1/2.pdf` y `material/MAIN-TEORIA_Flashcards.html`.

`material/` es **estrictamente inmutable** y no se permite incorporar autores, definiciones ni marcos externos ajenos a la cátedra.

---

## 2. Documentos Centrales

| Documento | Qué resuelve |
|---|---|
| [STATUS.md](STATUS.md) | Bitácora viva obligatoria: estado actual, hitos completados, hallazgos clave, próximos pasos e historial de commits |
| [00-contexto-examen.md](00-contexto-examen.md) | Datos de la mesa (16/12/2026), correo oficial, alcances y bloque reservado para las pautas del **14/12/2026** |
| [01-arquitectura-repo.md](01-arquitectura-repo.md) | Estructura real del repo, precedencia documental, ciclo SDD y protocolo Git |
| [02-inventario-fuentes.md](02-inventario-fuentes.md) | Catálogo trazable de los 18 archivos de `material/` con aportes y alertas detectadas |
| [03-mapa-tpi-teoria.md](03-mapa-tpi-teoria.md) | Matriz central TPI ↔ Teoría ↔ Autores ↔ Casos *"¿Y si...?"* + brechas teóricas + Top 10 de flancos críticos |
| [04-plan-maestro.md](04-plan-maestro.md) | Plan SDD por fases (1 a 6) y cronograma diario pre y post-pautas del 14/12 |

---

## 3. Especificaciones SDD (`docs/specs/`)

| Especificación | Entregables que gobierna | Estado |
|---|---|---|
| [specs/guias-rapidas/SPEC.md](specs/guias-rapidas/SPEC.md) | `estudio/guias-rapidas/01..04` | Completada |
| [specs/apuntes/SPEC.md](specs/apuntes/SPEC.md) | `estudio/apuntes/01..03` | Completada |
| [specs/diagramas/SPEC.md](specs/diagramas/SPEC.md) | `estudio/diagramas/01..04` (19 diagramas Mermaid) | Completada |
| [specs/flashcards/SPEC.md](specs/flashcards/SPEC.md) | `estudio/flashcards/` (JSON + `template.html` + `build.py` + HTML) | Completada |
| [specs/toolchain/SPEC.md](specs/toolchain/SPEC.md) | `toolchain/` + `.github/workflows/publicar-estudio.yml` | Completada |
| `specs/simulacros/` *(Fase 6)* | `estudio/simulacros/` (batería oral/escrita y ajuste fino post-pautas) | Pendiente (14/12) |

---

## 4. Cómo ingestar las pautas del lunes 14/12/2026

1. Registrar el texto literal y las restricciones en la **Sección 5** de [00-contexto-examen.md](00-contexto-examen.md).
2. Ajustar prioridades en [04-plan-maestro.md](04-plan-maestro.md) (si surgieran temas de U.II/U.IV/U.V, incorporar primero su bibliografía oficial en `material/`).
3. Redactar `docs/specs/simulacros/SPEC.md` y generar los simulacros en `estudio/simulacros/`.
