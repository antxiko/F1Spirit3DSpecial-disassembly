#!/usr/bin/env python3
"""Vuelve a medir RUTINAS, INSTRUCCIONES y COMENTARIOS (tools/densidad.py sobre los 17
listados) y los escribe donde se citan: tools/contenido_web.py, README(.es).md y la pagina
Por dentro (EN/ES). La portada (docs/index.html) la rehace `make web` desde contenido_web.

Uso: cifras.py
"""
import os
import re
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from modulos import MODULOS   # noqa: E402

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")


def mide():
    r = i = c = 0
    for m in MODULOS:
        out = subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "densidad.py"),
                              os.path.join(RAIZ, "src", "f1_%s.asm" % m)],
                             capture_output=True, text=True, check=True).stdout
        a, b, cc = re.search(r"de (\d+)\s+---- en total: (\d+) instrucciones, (\d+) comentarios", out).groups()
        r, i, c = r + int(a), i + int(b), c + int(cc)
    return r, i, c


def cambia(p, pares):
    p = os.path.join(RAIZ, p)
    s = open(p, encoding="utf-8").read()
    for pat, nuevo in pares:
        s, n = re.subn(pat, nuevo, s)
        assert n, (p, pat)
    open(p, "w", encoding="utf-8", newline="").write(s)


def main():
    r, i, c = mide()
    d = 100.0 * c / i
    en, es = "%.1f" % d, ("%.1f" % d).replace(".", ",")
    cambia("tools/contenido_web.py", [(r"(?m)^RUTINAS = \d+", "RUTINAS = %d" % r),
                                      (r"(?m)^INSTRUCCIONES = \d+", "INSTRUCCIONES = %d" % i),
                                      (r"(?m)^COMENTARIOS = \d+", "COMENTARIOS = %d" % c)])
    for f, pat, nuevo in (("README.md", r"\d+\.\d% of the listing commented", en + "% of the listing commented"),
                          ("README.es.md", r"el \d+,\d % del listado comentado", "el %s %% del listado comentado" % es)):
        if os.path.exists(os.path.join(RAIZ, f)):
            cambia(f, [(pat, nuevo)])
    cambia("docs/UNDER-THE-HOOD.md", [(r"[\d,]+ routines and [\d,]+ instructions, with [\d,]+ comments \(\d+\.\d%\)",
                                       "{:,} routines and {:,} instructions, with {:,} comments ({}%)".format(r, i, c, en))])
    cambia("docs/es/POR-DENTRO.md", [(r"[\d.]+ rutinas y [\d.]+ instrucciones, con [\d.]+ comentarios \(\d+,\d %\)",
                                      "{} rutinas y {} instrucciones, con {} comentarios ({} %)".format(
                                          *("{:,}".format(x).replace(",", ".") for x in (r, i, c)), es))])
    print("rutinas %d, instrucciones %d, comentarios %d (%s %%)" % (r, i, c, en))


if __name__ == "__main__":
    main()
