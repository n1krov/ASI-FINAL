# SPEC — Diagramas Visuales, Mapas Conceptuales y Árboles de Decisión (`diagramas`)

> **Tipo:** Especificación SDD (Fase 4)  
> **Carpeta destino:** `estudio/diagramas/`  
> **Trazabilidad:** Basado estrictamente en `GEMINI.md`, `docs/00-contexto-examen.md`, `docs/01-arquitectura-repo.md`, `docs/02-inventario-fuentes.md`, `docs/03-mapa-tpi-teoria.md` (`TP1-01`..`TP1-10`, `TP2-01`..`TP2-09`, `Bloque D` y `Bloque E`), `docs/04-plan-maestro.md` y los 18 archivos inmutables de `material/`.

---

## 1. Objetivo Pedagógico

Proveer **mapas conceptuales integradores**, **flujos de proceso** y **árboles de decisión *"¿Y si...?"*** en formato **Mermaid** (renderizable nativamente en Obsidian y visores Markdown) para visualizar de un golpe de vista las relaciones causa-efecto entre decisiones de la **DVP Chaco** y la teoría oficial de **Unidades I, III y VI**, permitiendo responder en segundos ante cambios de escenario en el examen sin memorizar listas mecánicas.

---

## 2. Inventario de Entregables y Fuentes Exactas Consumidas

| # | Archivo destino (`estudio/diagramas/`) | Contenido y Cantidad de Diagramas | Secciones de `docs/03-mapa-tpi-teoria.md` y `material/` |
|---:|---|---|---|
| 1 | `01-diagramas-bloque-a-unidad-i-tp1.md` | **6 diagramas (5 bloques temáticos):** Mapa conceptual U.I; Procedimiento Andreu (3 grupos × 4 fases + 5 reglas); Árbol Beneficios/Costos (Silk/Regla 1 a 1 + Keen + Parker & Benson); Cartera McFarlan/Parsons DVP + `stateDiagram-v2` de Migraciones; Árbol Conversión Técnica (Kendall & Kendall) + IA. | `TP1-01`..`TP1-10`, `Bloque D #5`, `Bloque E`, `material/Unidad-I-Completa/*`, `material/TPI-Parte-1-Alineamiento/*` |
| 2 | `02-diagramas-bloque-b-unidad-iii-tp2.md` | **5 diagramas:** Mapa Espejo Aplicación RRHH ↔ SI/TI y ciclo con Provisión; Modelo RUO de Robson + Organigrama V3 válido (vs. trampa V2); Mapa RRHH Chiavenato + 4 Discrepancias + Puente Alles; Árbol Evaluación/Mejora Puigjaner (5 opciones); Árbol Predicción Molero + 3 Eslabones UPN + Escalera 0–5. | `TP2-01`..`TP2-05`, `Bloque D #3–#4`, `Bloque E`, `material/Unidad-III-Completa/*`, `material/TPI-Parte-2-DVP/*` |
| 3 | `03-diagramas-bloque-c-unidad-vi-tp2.md` | **5 diagramas:** Flujo 4 Etapas Riesgos (A-V-A + 3 Líneas + DRP); Pirámide Normativa 5 Niveles + Políticas Prohibitiva/Permisiva + Ciclo de Vida; Mapa Delito Informático (7 Artífices + 9 Técnicas en DVP); Árbol Auditoría (CII/Int/Ext, ISACA, Pruebas, 3 Riesgos, Informes); Comparativa Auditoría Desarrollo `ERP Vial` (Lardent vs. Piattini + Independencia). | `TP2-06`..`TP2-09`, `Bloque D #1–#2`, `Bloque E`, `material/Unidad-VI-Completa/*`, `material/TPI-Parte-2-DVP/*` |
| 4 | `04-mapa-maestro-transversal-dvp.md` | **3 diagramas:** Gran Mapa Integrador DVP (Escenario → Bloque A → Bloque B → Bloque C); Mapa Anti-Confusión de Autores Oficiales ↔ Temas; `sequenceDiagram` de incidente real cross-bloque (Día 28 cierre certificaciones + corte fibra + fraude + auditoría). | Transversal a todo `docs/03-mapa-tpi-teoria.md` y los 3 bloques de `material/` |

---

## 3. Reglas Técnicas Estrictas de Sintaxis Mermaid (Compatibilidad Obsidian)

1. Usar **exclusivamente** diagramas universalmente soportados: `flowchart TD`, `flowchart LR`, `stateDiagram-v2` y `sequenceDiagram` (prohibido `mindmap` o `quadrantChart`).
2. Encerrar **siempre entre comillas dobles** las etiquetas de nodos con espacios, tildes, signos o paréntesis: `A["Texto (aclaración)"]`, `D{"¿Pregunta?"}`, `S(["Inicio / Fin"])`, `DB[("Base de Datos")]`.
3. **Nunca** anidar comillas dobles `"` dentro de una etiqueta: usar comillas latinas `«...»` o simples `'...'`.
4. **Prohibido HTML** (`<br/>`, `<b>`, `<i>`, etc.) dentro de etiquetas de nodos; usar frases cortas claras separadas por `·` o `—`.
5. En `stateDiagram-v2`, usar identificadores alfanuméricos sin espacios ni tildes (`AltoPotencial: Alto Potencial`).
6. Todo `subgraph ID["Título"]` debe cerrar explícitamente con `end`.
7. Cada diagrama debe incluir debajo o encima una **nota breve de 2–3 líneas** (*Cómo leerlo / usarlo en el examen*), sin duplicar los apuntes de Fase 3.

---

## 4. Reglas de Integridad y Exclusiones

- **Cero fuentes externas:** Prohibido citar autores, normas o marcos ajenos a `material/` (`Luftman`, `Henderson & Venkatraman`, `Earl`, `COBIT`, `NIST`, `ITIL`, `COSO`, `TOGAF`).
- **Inmutabilidad de `material/`:** Cero cambios en `material/`.
- **Separación TP vs. Teoría Oficial:** Mantener visibles las alertas de autoría (`McFarlan/Parsons` vs. `Andreu`), organigrama (`V3` vs. `V2`), niveles de Molero (`0–5` vs. `3`) y políticas (`Prohibitiva/Permisiva` vs. `"obligatorias"`).

---

## 5. Criterios de Verificación (*Definition of Done*)

La Fase 4 se considera verificada cuando:
1. Existen los 4 archivos en `estudio/diagramas/` con cabecera de trazabilidad y **19 bloques Mermaid** en total (6 + 5 + 5 + 3).
2. Un validador automatizado confirma bloques ` ```mermaid ` balanceados, `subgraph`/`end` balanceados, tipos permitidos, 0 etiquetas HTML y 0 comillas dobles anidadas inválidas.
3. `git diff --name-only material/` está vacío y `grep` de marcos externos prohibidos en `estudio/diagramas/` devuelve 0 coincidencias.
4. `docs/STATUS.md` y `docs/04-plan-maestro.md` reflejan Fase 4 completada antes del commit final en `master` (sin `git push`).
