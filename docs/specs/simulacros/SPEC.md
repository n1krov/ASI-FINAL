# SPEC — Simulacros de Defensa Oral y Cobertura Post-Pautas 14/12 (`simulacros`)

> **Tipo:** Especificación SDD (Fase 6 — Post-Pautas Oficiales del 14/12/2026)  
> **Carpeta destino:** `estudio/guias-rapidas/` (`05-guia-provision-y-seguimiento-u2-u5.md`) y `estudio/simulacros/` (`01-defensa-oral-beneficios-inversiones-cartera-y-dvp.md`)  
> **Trazabilidad:** Basado estrictamente en `GEMINI.md`, `docs/00-contexto-examen.md` (Sec. 5 — correo AdmSI FRReUTN del 14/12/2026), `docs/02-inventario-fuentes.md` (`#1`–`#19`), `docs/03-mapa-tpi-teoria.md`, `docs/04-plan-maestro.md`, `estudio/guias-rapidas/01..04`, `material/` y `Apunte - Provisión, Seguimiento y Auditoría.html` (`/home/n1krov/repos/ASI-FINAL/material/`).

---

## 1. Objetivo Pedagógico

Responder de forma quirúrgica, concisa y orientada **100% a defensa oral** (mesa **miércoles 16/12/2026 por la mañana**, ~36 hs disponibles) a los tres ejes explícitos del correo oficial del 14/12:
1. **Dominio profundo de TP1 y TP2 con revisión crítica de Beneficios × Inversiones × Cartera de Aplicaciones** (fundamentando los desarrollos sobre DVP Chaco sin memoria mecánica).
2. **Resolución solvente de situaciones nuevas (*"¿Y si...?"*) sobre el escenario DVP** combinando teoría de cátedra y criterio de ingeniero.
3. **Cobertura ejecutiva de las unidades restantes listadas en el correo:** **Provisión de RR (SI-TI y RRHH)**, **Seguimiento de RR (SI-TI y RRHH)** y **Auditoría de SI**.

---

## 2. Entregables y Fuentes Exactas Consumidas

| # | Archivo destino | Rol en la preparación | Fuentes exactas consumidas |
|---|---|---|---|
| 1 | `estudio/guias-rapidas/05-guia-provision-y-seguimiento-u2-u5.md` | Guía ejecutiva de 2 hojas (~160–220 líneas) con cuadros comparativos, fórmulas y bajada a DVP para **Provisión** y **Seguimiento**. | `Apunte - Provisión, Seguimiento y Auditoría.html` (Partes 1 y 2), `material/MAIN-TEORIA_Flashcards.html` (U2 y U5), `material/TPI-Parte-1-Alineamiento/Escenario.pdf`, `material/TPI-Parte-2-DVP/Trabajo Práctico - Parte 2.pdf`. |
| 2 | `estudio/simulacros/01-defensa-oral-beneficios-inversiones-cartera-y-dvp.md` | Guion de entrenamiento en voz alta (~160–220 líneas): tabla de defensa **Beneficios × Inversiones × Cartera**, 6 preguntas clave de TP1, 5 pilares de TP2, 10 situaciones nuevas sobre DVP y ronda relámpago de 12 preguntas (Provisión, Seguimiento, Auditoría). | `estudio/guias-rapidas/01..04`, `estudio/guias-rapidas/05`, `docs/03-mapa-tpi-teoria.md`, `material/Unidad-I-Completa/`, `material/Unidad-III-Completa/`, `material/Unidad-VI-Completa/`, `Apunte - Provisión, Seguimiento y Auditoría.html` y `material/MAIN-TEORIA_Flashcards.html`. |

---

## 3. Estructura y Reglas de Calidad

1. **Formato oral (respuestas de 30–60 segundos):** Frases directas, tablas escaneables y cero párrafos enciclopédicos. Cada respuesta modelo debe indicar **decisión/respuesta**, **autor o fórmula exacta** y **conexión con la DVP**.
2. **Regla de nomenclatura funcional:** Ante la diferencia de numeración interna entre `Apunte - Provisión, Seguimiento y Auditoría.html` (`U4`=Provisión, `U2`=Seguimiento, `U3.2`=Auditoría) y `MAIN-TEORIA_Flashcards.html` (`U2`=Provisión, `U5`=Seguimiento, `U6`=Auditoría), ambos entregables nombran siempre los subsistemas por su **nombre funcional** (*Provisión*, *Seguimiento*, *Auditoría*).
3. **Cero marcos externos prohibidos:** Excluir estrictamente `Luftman`, `Venkatraman`, `COBIT`, `NIST`, `ITIL`, `COSO` y `TOGAF` (aun cuando aparezcan de pasada en el apunte HTML del estudiante). Usar únicamente los marcos y autores de cátedra (`ISACA`, `Lardent`, `Piattini & Del Peso`, `Soria Ojeda`, `Robson`, `Chiavenato`, `Andreu`, `Edwards`, `McFarlan`, `Parsons`, `Parker & Benson`, `Keen`, `Silk`, `Kendall & Kendall`, `Puigjaner`, `Molero`, `D'Alessio`, `ETAP/ONTI`, `Ley de Little`, `Ley de Amdahl`, `Martha Alles` acotada a TP2).

---

## 4. Criterios de Verificación (*Definition of Done*)

- Ambos archivos existen en sus rutas destino dentro de las cotas de extensión ágil (~160–220 líneas).
- `grep -rnE "\b(Luftman|Venkatraman|COBIT|NIST|ITIL|COSO|TOGAF)\b"` devuelve **0 coincidencias** en `docs/specs/simulacros/`, `estudio/guias-rapidas/05-guia-provision-y-seguimiento-u2-u5.md` y `estudio/simulacros/01-defensa-oral-beneficios-inversiones-cartera-y-dvp.md`.
- `material/` permanece intacto (`git diff --name-only material/` vacío) y `docs/STATUS.md` + `docs/04-plan-maestro.md` reflejan el estado actualizado.
