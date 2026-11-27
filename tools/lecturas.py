#!/usr/bin/env python3
"""Cada sitio del listado que lee del disco: las llamadas a las rutinas de lectura de los cargadores
(lee_4000, lee_32, lee_d000, lee_d000_2, lee_cc00, lee_extra, lee_carrera, lee_resultados, lee_demo...), desde
otro modulo o desde el propio cargador, con la rutina que la hace y lo que dicen sus notas.
Uso: lecturas.py   (una linea por sitio)"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from modulos import MODULOS  # noqa: E402

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
LEE = {"lee_32", "lee_4000", "lee_4000_hl", "lee_carrera", "lee_cc00", "lee_d000", "lee_d000_2", "lee_demo",
       "lee_extra", "lee_resultados", "lee_juego", "lee_titulo", "lee_pre", "lee_pre2", "lee_musica",
       "lee_intro", "lee_carga"}


def sitios():
    out = []
    for m in MODULOS:
        rutina, desc = "", ""
        for l in open(os.path.join(RAIZ, "src", "f1_%s.asm" % m), encoding="utf-8"):
            r = re.match(r"^(\w+):\s*(?:;\s*(.*))?$", l)
            if r and not r.group(1).startswith("L_"):
                rutina, desc = r.group(1), (r.group(2) or "").strip()
            c = re.search(r"\b(call|jp)\s+(\w+)\s*;([0-9a-f]{4})(.*)$", l)
            if not c:
                continue
            destino = c.group(2)
            mm = re.search(r"-> carg[12] (lee_\w+)", c.group(4))
            if mm:
                destino = mm.group(1)
            if destino in LEE:
                out.append((m, int(c.group(3), 16), destino, rutina, desc))
    return out


if __name__ == "__main__":
    for m, d, a, r, desc in sitios():
        print("%-7s %04X %-14s %-16s %s" % (m, d, a, r, desc[:110]))
