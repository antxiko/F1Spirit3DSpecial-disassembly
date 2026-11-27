"""La pagina de los dibujos: cada sitio del listado que lee del disco (tools/lecturas.py) sale en las dos paginas,
cada imagen existe, y los sprites: los 64 patrones de cada juego estan en la tabla de los dos idiomas."""
import os
import re
import sys
import unittest

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
sys.path.insert(0, os.path.join(RAIZ, "tools"))
from lecturas import sitios  # noqa: E402

PAGINAS = (os.path.join("es", "LOS-DIBUJOS.md"), "THE-PICTURES.md")


def lee(p):
    return open(os.path.join(RAIZ, "docs", p), encoding="utf-8").read()


class Dibujos(unittest.TestCase):
    def test_cada_lectura_en_las_dos_paginas(self):
        s = sitios()
        self.assertGreaterEqual(len(s), 80)
        for p in PAGINAS:
            t = lee(p)
            filas = set(re.findall(r"^\| (\w+) \| 0x([0-9A-F]{4}) \|", t, re.M))
            self.assertEqual(filas, {(m, "%04X" % d) for m, d, *_ in s}, p)

    def test_las_imagenes_existen(self):
        for p in PAGINAS:
            for img in re.findall(r'src="(?:\.\./)?(imagenes/[\w.]+)"', lee(p)):
                self.assertTrue(os.path.exists(os.path.join(RAIZ, "docs", img)), img)

    def test_los_patrones_de_sprite(self):
        for p in PAGINAS:
            t = lee(p)
            for base in ("0xF800", "0x1F800"):
                i = t.index("<!-- %s -->" % base)
                fila = t[i:t.index("<!-- fin -->", i)]
                nums = set()
                for x in re.findall(r"\b(\d+)(?:-(\d+))?\b", fila.split("|", 1)[1] if "|" in fila else fila):
                    a = int(x[0])
                    nums.update(range(a, int(x[1]) + 1) if x[1] else [a])
                self.assertTrue(set(range(64)) <= nums, "%s %s" % (p, base))


if __name__ == "__main__":
    unittest.main()
