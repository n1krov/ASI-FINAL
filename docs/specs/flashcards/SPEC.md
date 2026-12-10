# SPEC — Flashcards Interactivas Evolucionadas (`flashcards`)

> **Tipo:** Especificación SDD (Fase 5)  
> **Carpeta destino:** `estudio/flashcards/`  
> **Trazabilidad:** Basado estrictamente en `GEMINI.md`, `docs/00-contexto-examen.md`, `docs/01-arquitectura-repo.md`, `docs/02-inventario-fuentes.md`, `docs/03-mapa-tpi-teoria.md` (`TP1-01`..`TP1-10`, `TP2-01`..`TP2-09`, `Bloque D`, `Bloque E`), `docs/04-plan-maestro.md`, `estudio/apuntes/01..03` y los 18 archivos inmutables de `material/`.

---

## 1. Objetivo Pedagógico y Arquitectura Desacoplada

Proveer un **sistema de entrenamiento activo offline (desktop y móvil)** centrado exclusivamente en las **3 unidades evaluables** (**U1: Planificación Estratégica**, **U3: Aplicación**, **U6: Seguridad y Auditoría**) más su bajada y blindaje sobre el **TPI DVP Chaco**, desacoplando los **datos (`JSON`)** de la **interfaz (`HTML`)**:

- **`flashcards-data.json`:** Fuente única de verdad del mazo (rescatando y corrigiendo las 36 tarjetas de U1/U3/U6 de `material/MAIN-TEORIA_Flashcards.html`, agregando **48 tarjetas nuevas de teoría oficial** y **36 tarjetas de TPI-DVP**, total **120 tarjetas**). Permite sumar o editar preguntas en JSON sin tocar el HTML.
- **`template.html`:** Interfaz web evolucionada (sin modificar `material/`), con filtros por **Unidad (`Todas` / `U1` / `U3` / `U6`)**, **Tipo (`Todas` / `Teoría` / `TPI · DVP`)**, **Nivel (`Todos` / `Conceptos` / `Aplicación` / `Casos y ¿Y si...?`)**, toggle **`Solo para repasar`**, **Modo aleatorio persistente (`Aleatorio: ON/OFF`)** que mezcla automáticamente cada filtro/sub-mazo y persiste tanto el modo como el orden mezclado en `localStorage`, controles visibles en la cabecera principal del mazo (`Aleatorio: ON/OFF`, `Mezclar ahora`, `Orden original`) más atajo de teclado `M` para re-mezclar sin recargar ni perder progreso, **Modo Estudio Inteligente (`Estudio inteligente: ON/OFF`, tecla `I`)** con progresión automática por escalones (`No la sé` → `Para repasar` → `Me la sé`), cola adaptativa persistente (`state.smartQueues` en `localStorage`), indicador en vivo de 3 estados por mazo y pantalla de completado al 100% con reinicio selectivo por filtro, tema Claro/Oscuro y **Importar/Exportar JSON**.
- **`build.py`:** Script validador y compilador que verifica el esquema del JSON (y ausencia de marcos externos prohibidos) e inyecta los datos en `template.html` para generar **`ASI-FINAL_Flashcards.html`** 100% autocontenido (funciona abriendo directo por `file://` sin servidor ni errores CORS).

---

## 2. Esquema del JSON Maestro (`flashcards-data.json`)

```json
{
  "meta": {
    "title": "ASI-FINAL · DVP Chaco (U1, U3, U6 + TPI)",
    "version": "1.0.0",
    "unitsIncluded": [1, 3, 6]
  },
  "units": [
    { "n": 1, "name": "Planificación y estrategia de SI/TI", "short": "U1 · Planif.", "hue": "--u1" },
    { "n": 3, "name": "Aplicación de RRHH, RUO y HW/SW", "short": "U3 · Aplic.", "hue": "--u3" },
    { "n": 6, "name": "Seguridad, Delito y Auditoría de SI/TI", "short": "U6 · Seg/Aud", "hue": "--u6" }
  ],
  "levels": [
    { "n": 1, "name": "Conceptos", "desc": "..." },
    { "n": 2, "name": "Aplicación", "desc": "..." },
    { "n": 3, "name": "Casos y ¿Y si...?", "desc": "..." }
  ],
  "cards": [
    {
      "id": "u1-01",
      "u": 1,
      "l": 1,
      "type": "teoria",
      "tag": "Base mesas",
      "q": "Pregunta",
      "h": "Pista",
      "a": "Respuesta en formato **negrita**, viñetas '- ' y sub-viñetas '· '",
      "s": ["26/02/2020"]
    }
  ]
}
```

### Reglas del Mazo (120 Tarjetas)
1. **Unidades excluidas:** U2, U4 y U5 quedan fuera del mazo (conforme a `docs/00-contexto-examen.md` y `docs/04-plan-maestro.md`).
2. **Saneamiento de las 36 tarjetas rescatadas (`u1-01..12`, `u3-01..12`, `u6-01..12`):**
   - `u1-08`: aclarar Regla de Oro #4 de Andreu (**costo-beneficio divorciado**: SI responde por costos, negocio por materializar beneficios).
   - `u3-07`: explicitar criterio de cátedra (`Tendencia → Regresión Lineal`, `Estacionario → Medias Móviles`, `Cíclico/Estacional → Suavizado Exponencial`, dejando nota técnica de p. 78).
   - `u6-03`: imponer orden estricto **A-V-A** (*1.º Activos → 2.º Vulnerabilidades → 3.º Amenazas*).
   - `u6-05`: quitar *"modelo de explotación: decisional"* (ausente en PDFs U6) e integrar la **Pirámide normativa de 5 niveles (Prof. Soria)**.
   - `u6-06`: quitar herramientas de laboratorio no oficiales (`iptables`, `Snort`, `Nagios`) y centrar en **Controles (antes: 1.ª Prevención, 2.ª Detección)** vs. **Contramedidas (después: 3.ª Recuperación)**, Alcance y Naturaleza.
   - `u6-09`: aplicar orden **A-V-A** y controles oficiales de Robson/Lardent sin herramientas de lab externas.
   - `u6-12`: redactar verdaderas **políticas** de alto nivel (Prohibitiva/Permisiva), ubicando reglas de 60 días / 48h como **Estándares / Procedimientos**.
3. **48 tarjetas nuevas de Teoría Oficial (`type: "teoria"`):** U1 (`u1-t01`..`u1-t14`, 14), U3 (`u3-t01`..`u3-t16`, 16) y U6 (`u6-t01`..`u6-t18`, 18), cubriendo todas las brechas (Chiavenato U1 y U3 completo, Andreu/DOP/5 Reglas, Keen/Parker & Benson/Silk/Kendall & Kendall/IA, RUO de Robson, Alles, Puigjaner/Molero, Delito Informático y Auditoría completa + Lardent vs. Piattini).
4. **36 tarjetas de TPI-DVP (`type: "tpi"`):** 12 por unidad (`u1-tp01..12`, `u3-tp01..12`, `u6-tp01..12`) cubriendo justificación de decisiones de TP1/TP2 bajo teoría exacta, blindaje del Top 10 de flancos críticos y escenarios *"¿Y si...?"*.

---

## 3. Reglas de Integridad y Criterios de Verificación (*Definition of Done*)

- **Cero fuentes externas:** `grep` de `Luftman|Venkatraman|COBIT|NIST|ITIL|COSO|TOGAF` en `estudio/flashcards/` devuelve 0 coincidencias.
- **Inmutabilidad de `material/`:** `git diff --name-only material/` vacío.
- **Validaciones técnicas:** `python3 estudio/flashcards/build.py` termina con código 0, valida 120 tarjetas (84 `teoria` + 36 `tpi`; U1=38, U3=40, U6=42) y genera `ASI-FINAL_Flashcards.html` sin errores de sintaxis JS ni referencias residuales a `UNITS[state.u-1]` o `window.claude`, verificando además la persistencia del modo/orden aleatorio (`state.shuffleMode` y `state.order`) y del flujo de progresión inteligente (`state.smartMode`, `state.smartQueues` y 3 estados `No la sé` / `Para repasar` / `Me la sé`) en `localStorage`.
- `docs/STATUS.md` y `docs/04-plan-maestro.md` actualizados antes del commit final en `master` (sin `git push`).
