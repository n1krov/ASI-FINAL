#!/usr/bin/env python3
"""Valida flashcards-data.json y compila ASI-FINAL_Flashcards.html desde template.html."""

import json
import re
import sys
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent
DATA_PATH = BASE_DIR / "flashcards-data.json"
TEMPLATE_PATH = BASE_DIR / "template.html"
OUT_PATH = BASE_DIR / "ASI-FINAL_Flashcards.html"

PLACEHOLDER = "/*__FLASHCARDS_DATA__*/null"
FORBIDDEN_RE = re.compile(r"\b(Luftman|Venkatraman|COBIT|NIST|ITIL|COSO|TOGAF)\b", re.I)


def validate(data: dict) -> None:
    if not isinstance(data, dict):
        raise ValueError("El JSON raíz debe ser un objeto.")

    for key in ("meta", "units", "levels", "cards"):
        if key not in data:
            raise ValueError(f"Falta la clave obligatoria '{key}' en flashcards-data.json.")

    unit_nums = {u["n"] for u in data["units"]}
    if unit_nums != {1, 3, 6}:
        raise ValueError(f"Unidades permitidas: {{1, 3, 6}}. Encontrado: {unit_nums}")

    level_nums = {lv["n"] for lv in data["levels"]}
    if level_nums != {1, 2, 3}:
        raise ValueError(f"Niveles permitidos: {{1, 2, 3}}. Encontrado: {level_nums}")

    seen_ids = set()
    for idx, c in enumerate(data["cards"], 1):
        for req in ("id", "u", "l", "type", "q", "a"):
            if req not in c:
                raise ValueError(f"Tarjeta #{idx} sin campo '{req}'.")
        cid = str(c["id"]).strip()
        if not cid or cid in seen_ids:
            raise ValueError(f"ID vacío o duplicado en tarjeta #{idx}: '{cid}'")
        seen_ids.add(cid)

        if c["u"] not in {1, 3, 6}:
            raise ValueError(f"Tarjeta '{cid}' tiene unidad inválida: {c['u']}")
        if c["l"] not in {1, 2, 3}:
            raise ValueError(f"Tarjeta '{cid}' tiene nivel inválido: {c['l']}")
        if c["type"] not in {"teoria", "tpi"}:
            raise ValueError(f"Tarjeta '{cid}' tiene type inválido: {c['type']}")
        if not str(c["q"]).strip() or not str(c["a"]).strip():
            raise ValueError(f"Tarjeta '{cid}' tiene pregunta o respuesta vacía.")

        for field in ("q", "h", "a", "tag"):
            val = str(c.get(field, ""))
            m = FORBIDDEN_RE.search(val)
            if m:
                raise ValueError(f"Término externo prohibido '{m.group(0)}' en '{cid}.{field}'.")


def main() -> int:
    data = json.loads(DATA_PATH.read_text(encoding="utf-8"))
    validate(data)

    template = TEMPLATE_PATH.read_text(encoding="utf-8")
    if PLACEHOLDER not in template:
        raise RuntimeError(f"No se encontró el marcador '{PLACEHOLDER}' en {TEMPLATE_PATH.name}.")

    payload = json.dumps(data, ensure_ascii=False, separators=(",", ":")).replace("</", "<\\/")
    output_html = template.replace(PLACEHOLDER, payload, 1)
    OUT_PATH.write_text(output_html, encoding="utf-8")

    cards = data["cards"]
    by_u = {u: sum(1 for c in cards if c["u"] == u) for u in (1, 3, 6)}
    by_t = {t: sum(1 for c in cards if c["type"] == t) for t in ("teoria", "tpi")}
    print(f"OK -> {OUT_PATH.name} generado ({len(cards)} tarjetas | U1={by_u[1]}, U3={by_u[3]}, U6={by_u[6]} | Teoría={by_t['teoria']}, TPI={by_t['tpi']})")
    return 0


if __name__ == "__main__":
    sys.exit(main())
