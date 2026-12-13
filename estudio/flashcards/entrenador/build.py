#!/usr/bin/env python3
"""Valida el banco modular en data/ y compila ASI-FINAL_Entrenador.html."""

from __future__ import annotations

import json
import re
import sys
from collections import Counter
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent
DATA_DIR = BASE_DIR / "data"
META_PATH = DATA_DIR / "meta.json"
TEMPLATE_PATH = BASE_DIR / "template.html"
OUT_PATH = BASE_DIR / "ASI-FINAL_Entrenador.html"

PLACEHOLDER = "/*__TRAINER_DATA__*/null"
FORBIDDEN_RE = re.compile(r"\b(Luftman|Venkatraman|COBIT|NIST|ITIL|COSO|TOGAF)\b", re.I)

VALID_SCOPES = {"teoria", "tpi", "flanco"}
VALID_FORMATS = {"vf", "single", "multi", "dnd", "flashcard"}
VALID_LEVELS = {1, 2, 3}


def check_forbidden(text: str, location: str) -> None:
    m = FORBIDDEN_RE.search(text)
    if m:
        raise ValueError(f"Término externo prohibido '{m.group(0)}' en {location}.")


def iter_question_files() -> list[Path]:
    files: list[Path] = []
    for p in sorted(DATA_DIR.glob("u*.json")):
        if p.is_file():
            files.append(p)
    for unit_dir in sorted(DATA_DIR.glob("u*")):
        if unit_dir.is_dir():
            for p in sorted(unit_dir.rglob("*.json")):
                if p.is_file():
                    files.append(p)
    return files


def validate_question(
    q: dict,
    file_label: str,
    idx: int,
    units_by_num: dict[int, dict],
    seen_ids: set[str],
) -> None:
    for req in ("id", "unit", "section", "scope", "level", "format", "tag", "prompt", "explanation", "source"):
        if req not in q:
            raise ValueError(f"{file_label} pregunta #{idx}: falta campo obligatorio '{req}'.")

    qid = str(q["id"]).strip()
    if not qid or qid in seen_ids:
        raise ValueError(f"{file_label} pregunta #{idx}: ID vacío o duplicado '{qid}'.")
    seen_ids.add(qid)

    unit_n = q["unit"]
    if unit_n not in units_by_num:
        raise ValueError(f"{qid}: unidad no registrada en meta.json: {unit_n}")

    valid_sections = {s["id"] for s in units_by_num[unit_n].get("sections", [])}
    sec = str(q["section"]).strip()
    if sec not in valid_sections:
        raise ValueError(f"{qid}: sección '{sec}' no registrada en meta.json para unidad {unit_n}.")

    if q["scope"] not in VALID_SCOPES:
        raise ValueError(f"{qid}: scope inválido '{q['scope']}' (permitidos: {sorted(VALID_SCOPES)}).")
    if q["level"] not in VALID_LEVELS:
        raise ValueError(f"{qid}: level inválido '{q['level']}' (permitidos: 1, 2, 3).")
    fmt = q["format"]
    if fmt not in VALID_FORMATS:
        raise ValueError(f"{qid}: format inválido '{fmt}' (permitidos: {sorted(VALID_FORMATS)}).")

    for field in ("tag", "prompt", "explanation", "source"):
        val = str(q[field]).strip()
        if not val:
            raise ValueError(f"{qid}: campo '{field}' vacío.")
        check_forbidden(val, f"{qid}.{field}")
    if q.get("hint"):
        check_forbidden(str(q["hint"]), f"{qid}.hint")

    if fmt == "vf":
        if not isinstance(q.get("answer"), bool):
            raise ValueError(f"{qid} (vf): 'answer' debe ser booleano true/false.")

    elif fmt == "single":
        opts = q.get("options")
        if not isinstance(opts, list) or len(opts) < 3:
            raise ValueError(f"{qid} (single): 'options' debe tener al menos 3 opciones.")
        opt_ids = []
        for o in opts:
            oid = str(o.get("id", "")).strip()
            otxt = str(o.get("text", "")).strip()
            if not oid or not otxt:
                raise ValueError(f"{qid} (single): opción con id o text vacío.")
            if oid in opt_ids:
                raise ValueError(f"{qid} (single): id de opción duplicado '{oid}'.")
            opt_ids.append(oid)
            check_forbidden(otxt, f"{qid}.options.{oid}")
        corr = q.get("correct")
        if corr not in opt_ids:
            raise ValueError(f"{qid} (single): 'correct' ({corr}) no está en options.")
        fb = q.get("optionFeedback")
        if isinstance(fb, dict):
            for k, v in fb.items():
                check_forbidden(str(v), f"{qid}.optionFeedback.{k}")

    elif fmt == "multi":
        opts = q.get("options")
        if not isinstance(opts, list) or len(opts) < 3:
            raise ValueError(f"{qid} (multi): 'options' debe tener al menos 3 opciones.")
        opt_ids = []
        for o in opts:
            oid = str(o.get("id", "")).strip()
            otxt = str(o.get("text", "")).strip()
            if not oid or not otxt:
                raise ValueError(f"{qid} (multi): opción con id o text vacío.")
            if oid in opt_ids:
                raise ValueError(f"{qid} (multi): id de opción duplicado '{oid}'.")
            opt_ids.append(oid)
            check_forbidden(otxt, f"{qid}.options.{oid}")
        corr = q.get("correct")
        if not isinstance(corr, list) or not corr:
            raise ValueError(f"{qid} (multi): 'correct' debe ser una lista no vacía.")
        if len(set(corr)) != len(corr) or any(c not in opt_ids for c in corr):
            raise ValueError(f"{qid} (multi): 'correct' contiene IDs inválidos o duplicados: {corr}")

    elif fmt == "dnd":
        mode = q.get("dndMode")
        if mode not in {"match", "order"}:
            raise ValueError(f"{qid} (dnd): 'dndMode' debe ser 'match' u 'order'.")
        items = q.get("items")
        if not isinstance(items, list) or len(items) < 2:
            raise ValueError(f"{qid} (dnd): 'items' debe tener al menos 2 elementos.")
        item_ids = []
        for it in items:
            iid = str(it.get("id", "")).strip()
            itxt = str(it.get("text", "")).strip()
            if not iid or not itxt:
                raise ValueError(f"{qid} (dnd): item con id o text vacío.")
            if iid in item_ids:
                raise ValueError(f"{qid} (dnd): id de item duplicado '{iid}'.")
            item_ids.append(iid)
            check_forbidden(itxt, f"{qid}.items.{iid}")

        if mode == "match":
            zones = q.get("zones")
            if not isinstance(zones, list) or len(zones) < 2:
                raise ValueError(f"{qid} (dnd/match): 'zones' debe tener al menos 2 zonas.")
            zone_ids = []
            for z in zones:
                zid = str(z.get("id", "")).strip()
                zt = str(z.get("title", "")).strip()
                if not zid or not zt:
                    raise ValueError(f"{qid} (dnd/match): zona con id o title vacío.")
                if zid in zone_ids:
                    raise ValueError(f"{qid} (dnd/match): id de zona duplicado '{zid}'.")
                zone_ids.append(zid)
                check_forbidden(zt + " " + str(z.get("subtitle", "")), f"{qid}.zones.{zid}")
            for it in items:
                if it.get("zone") not in zone_ids:
                    raise ValueError(f"{qid} (dnd/match): item '{it.get('id')}' apunta a zona inexistente '{it.get('zone')}'.")
        else:
            corr_order = q.get("correctOrder")
            if not isinstance(corr_order, list) or len(corr_order) != len(item_ids) or set(corr_order) != set(item_ids):
                raise ValueError(f"{qid} (dnd/order): 'correctOrder' debe permutar exactamente los IDs de 'items'.")

    elif fmt == "flashcard":
        ans = str(q.get("answer", "")).strip()
        if not ans:
            raise ValueError(f"{qid} (flashcard): 'answer' vacío.")
        check_forbidden(ans, f"{qid}.answer")


def main() -> int:
    if not META_PATH.is_file():
        raise FileNotFoundError(f"No existe {META_PATH}")
    meta = json.loads(META_PATH.read_text(encoding="utf-8"))
    if not isinstance(meta.get("units"), list) or not meta["units"]:
        raise ValueError("meta.json debe definir 'units'.")

    units_by_num = {int(u["n"]): u for u in meta["units"]}
    q_files = iter_question_files()
    if not q_files:
        raise RuntimeError("No se encontraron archivos de preguntas en data/.")

    all_questions: list[dict] = []
    seen_ids: set[str] = set()

    for qf in q_files:
        raw = json.loads(qf.read_text(encoding="utf-8"))
        items = raw["questions"] if isinstance(raw, dict) and "questions" in raw else raw
        if not isinstance(items, list):
            raise ValueError(f"{qf.name} debe contener un array o un objeto con 'questions'.")
        rel = str(qf.relative_to(DATA_DIR))
        for idx, q in enumerate(items, 1):
            validate_question(q, rel, idx, units_by_num, seen_ids)
            all_questions.append(q)

    bundle = {
        "meta": {k: v for k, v in meta.items()},
        "questions": all_questions,
    }

    template = TEMPLATE_PATH.read_text(encoding="utf-8")
    if PLACEHOLDER not in template:
        raise RuntimeError(f"No se encontró el marcador '{PLACEHOLDER}' en {TEMPLATE_PATH.name}.")

    payload = json.dumps(bundle, ensure_ascii=False, separators=(",", ":")).replace("</", "<\\/")
    output_html = template.replace(PLACEHOLDER, payload, 1)
    OUT_PATH.write_text(output_html, encoding="utf-8")

    by_unit = Counter(q["unit"] for q in all_questions)
    by_sec = Counter((q["unit"], q["section"]) for q in all_questions)
    by_fmt = Counter(q["format"] for q in all_questions)
    by_scope = Counter(q["scope"] for q in all_questions)

    print(f"OK -> {OUT_PATH.name} generado ({len(all_questions)} preguntas)")
    print("  Unidades:", ", ".join(f"U{u}={cnt}" for u, cnt in sorted(by_unit.items())))
    print("  Secciones:", ", ".join(f"U{u}.{s}={cnt}" for (u, s), cnt in sorted(by_sec.items())))
    print("  Formatos:", ", ".join(f"{k}={by_fmt.get(k, 0)}" for k in ("vf", "single", "multi", "dnd", "flashcard")))
    print("  Enfoques:", ", ".join(f"{k}={by_scope.get(k, 0)}" for k in ("teoria", "tpi", "flanco")))
    return 0


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except Exception as exc:
        print(f"ERROR: {exc}", file=sys.stderr)
        raise SystemExit(1)
