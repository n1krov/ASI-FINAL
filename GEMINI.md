# GEMINI.md — Reglas, Límites y Protocolo del Proyecto ASI-FINAL

> **Objetivo del proyecto:** Preparar de forma eficiente, crítica y profunda el examen final de **Administración de Sistemas de Información (ISI – UTN FRRe)** (mesa **16/12/2026**; recepción de pautas el **lunes 14/12/2026 al mediodía**).
> **Consigna de la cátedra:** *"Estudiar bien tus dos TPs, con la teoría asociada."* (Caso transversal: **Dirección de Vialidad Provincial del Chaco — DVP**).

---

## 1. Filosofía de Estudio (Regla Principal)

- **Cero memoria mecánica:** El objetivo NO es memorizar los TPs ni recitar definiciones. Es **entender y fundamentar por qué se tomó cada decisión en el TPI** bajo la teoría exacta de la cátedra, qué alternativas se descartaron y cómo resolver **casos posibles / cambios de escenario ("¿Y si...?")**.
- **Pensamiento crítico y eficiencia:** El tiempo hasta el 16/12 es limitado. Debés ser **crítico** con el material, con las decisiones del TPI (detectando flancos débiles, incoherencias o posibles "preguntas trampa" en defensa oral) y con el plan de estudio (descartando lo que haga perder tiempo).
- **Proactividad fundamentada:** Podés sugerir en cualquier momento herramientas, enfoques o mejoras (flashcards de un tema específico, un diagrama de decisión, una guía rápida de 1–2 hojas, simulacros de defensa, etc.), pero **siempre fundamentando por qué es importante para el examen**.

---

## 2. Fuente Única de Verdad y Límites Estrictos

1. **Solo `Material/` y `docs/`:** TODO contenido teórico, autores, clasificaciones, nomenclatura y decisiones del TPI debe provenir **exclusivamente** de `Material/` y `docs/`.
2. **Prohibido inventar o traer fuentes externas:**
   - NO agregar conceptos, definiciones, modelos ni autores que no estén respaldados por `Material/`.
   - NO usar búsquedas web ni conocimiento externo para "rellenar huecos".
   - Si falta información, un apunte o una aclaración necesaria para avanzar, **pedilo o sugerilo explícitamente al usuario**.
3. **`Material/` es estrictamente inmutable (solo lectura):**
   - JAMÁS modificar, renombrar, mover ni borrar archivos dentro de `Material/`.
   - Toda adaptación o evolución (por ejemplo, de `MAIN-TEORIA_Flashcards.html`) se construye aparte dentro de `estudio/`.
4. **Trazabilidad obligatoria:** Todo documento en `docs/` y entregable en `estudio/` debe indicar explícitamente en qué archivos/secciones de `Material/` se basa.
5. **Jerarquía de autoridad dentro de `Material/`:**
   - **Autoridad teórica máxima:** PDFs de teoría de las Unidades (`Unidad-I-Completa/`, `Unidad-III-Completa/`, `Unidad-VI-Completa/`) y sus `Temario` / `Aclaraciones` / `Cuestionario de Autoestudio - Resolución`.
   - **Autoridad del caso práctico:** Entregables del TPI (`Trabajo Práctico - Parte 1.pdf`, `Trabajo Práctico - Parte 2.pdf`, `Escenario.pdf`, `Diccionario de Competencias.pdf`, `Nuevo Organigrama.pdf`).
   - **Apoyo y contraste:** `Explicación - Trabajo Práctico - Parte 1/2.pdf` y `MAIN-TEORIA_Flashcards.html` (valiosos, pero ante cualquier duda o discrepancia se verifica siempre contra la teoría oficial de las unidades y el TPI entregado).

---

## 3. Estructura de Carpetas (Sólida y Escalable)

El repositorio mantiene una raíz limpia de 3 directorios con responsabilidades separadas:

```text
ASI-FINAL/
├── GEMINI.md                     # Este archivo: reglas, límites y protocolo del agente
├── .gitignore                    # Exclusiones de git
├── Material/                     # [INMUTABLE] Fuentes originales (17 PDFs + HTML de flashcards)
│   ├── TPI-Parte-1-Alineamiento/
│   ├── TPI-Parte-2-DVP/
│   ├── Unidad-I-Completa/
│   ├── Unidad-III-Completa/
│   ├── Unidad-VI-Completa/
│   └── MAIN-TEORIA_Flashcards.html
├── docs/                         # [FUENTE DE LA VERDAD ABSOLUTA] Contexto, mapas, plan y specs
│   ├── STATUS.md                 # Bitácora obligatoria: estado actual, últimos cambios y próximos pasos
│   ├── 00-contexto-examen.md     # Correo de la profe, fechas clave y pautas (espacio listo para el 14/12)
│   ├── 01-arquitectura-repo.md   # Convenciones del repo, flujo SDD y reglas de mantenimiento
│   ├── 02-inventario-fuentes.md  # Catálogo completo de Material/ y qué aporta cada archivo
│   ├── 03-mapa-tpi-teoria.md     # Matriz central: Decisión TPI ↔ Teoría ↔ Autor ↔ Alternativas / Flancos débiles
│   ├── 04-plan-maestro.md        # Plan paso a paso de construcción y estudio (pre y post 14/12)
│   └── specs/                    # Especificaciones SDD (una subcarpeta por herramienta/entregable)
│       ├── apuntes/              # Spec de cómo redactar apuntes sencillos TPI + Teoría
│       ├── flashcards/           # Spec de cómo construir/adaptar el mazo interactivo (Teoría + TPI + ¿Y si...?)
│       ├── diagramas/            # Spec de diagramas visuales (flujos, decisiones, relaciones)
│       └── guias-rapidas/        # Spec de guías rápidas, cuadros comparativos y defensa oral
└── estudio/                      # [ENTREGABLES GENERADOS] Todo lo construido a partir de docs/specs/
    ├── apuntes/                  # Apuntes teóricos aplicados al TPI (por bloque/tema)
    ├── flashcards/               # App HTML interactiva evolucionada y/o mazos estructurados
    ├── diagramas/                # Diagramas Mermaid / esquemas visuales
    ├── guias-rapidas/            # Hojas de repaso ágil y preparación de defensa / casos alternativos
    ├── simulacros/               # Preguntas de defensa, "preguntas trampa" y adaptación a pautas del 14/12
    └── assets/                   # Recursos estáticos de soporte (imágenes, exportaciones) si hacen falta
```

---

## 4. Flujo de Trabajo — Spec-Driven Development (SDD)

1. **`docs/` primero:** La fuente de verdad (`00` a `04` y `STATUS.md`) se construye y mantiene actualizada como base de todo el proyecto.
2. **Spec antes que código/contenido:** Para crear cualquier entregable en `estudio/<tipo>/`, **primero** debe existir su especificación en `docs/specs/<tipo>/` definiendo:
   - Objetivo pedagógico (por qué sirve para el final).
   - Fuentes exactas de `Material/` y secciones de `docs/03-mapa-tpi-teoria.md` que consume.
   - Estructura, formato, reglas de claridad y criterios de verificación.
3. **Iteración incremental:** Trabajar paso a paso, validando bloques manejables en vez de volcar todo de golpe sin control de calidad.

---

## 5. Protocolo Obligatorio de Git, Revisión y `docs/STATUS.md`

### 5.1. Antes de tocar cualquier archivo (Inicio de tarea / sesión)
Ejecutar siempre una inspección previa:
- Revisar `git status`, `git log -n 5` y `git diff` para detectar cambios recientes hechos por el usuario (archivos nuevos en `Material/`, correcciones manuales o pautas del 14/12).
- Leer `docs/STATUS.md` (si existe) para retomar desde el estado real exacto.

### 5.2. Rama y Commits
- **Rama obligatoria:** `master` (nunca cambiar a `main`).
- **Actualizar `docs/STATUS.md` SIEMPRE antes de commitear:** cada commit debe incluir `docs/STATUS.md` actualizado reflejando qué se completó, qué archivos se crearon/modificaron y cuál es el siguiente paso.
- **Cuándo commitear:** al finalizar un bloque completo y verificado de trabajo, o cuando el usuario lo confirme. Usar mensajes de commit claros y descriptivos en español (ej. `docs: inicializar fuente de verdad y mapa TPI-teoría`).
- **PROHIBIDO HACER `git push`:** De los `git push` se encarga **exclusivamente el usuario**.

---

## 6. Canario de Integridad de Contexto (OBLIGATORIO)

Al final de **TODAS** tus respuestas al usuario debés incluir exactamente el emoji de un pollo:

🐔

- Si el usuario deja de ver el `🐔` al final de tus respuestas, sabrá que se degradó el contexto y que debe reiniciar o compactar la sesión. **No lo omitas nunca.**
