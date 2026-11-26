"""Los modulos de codigo: la tabla de tools/modulos.py contra el Makefile y contra los discos."""
import os
import re
import sys
import unittest

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
sys.path.insert(0, os.path.join(RAIZ, "tools"))
from modulos import MODULOS, SECTOR, discos   # noqa: E402

MK = open(os.path.join(RAIZ, "Makefile"), encoding="utf-8").read()


class Modulos(unittest.TestCase):
    def test_makefile_tiene_los_mismos_modulos_y_org(self):
        lista = re.search(r"^MODULOS\s*=\s*(.+)$", MK, re.M).group(1).split()
        self.assertEqual(lista, list(MODULOS))
        for m, v in MODULOS.items():
            org = int(re.search(r"^ORG_%s\s*=\s*(0x[0-9A-Fa-f]+)" % m, MK, re.M).group(1), 16)
            self.assertEqual(org, v[3], m)

    def test_no_se_pisan_en_el_disco(self):
        usados = {1: set(), 2: set(), 3: set()}
        for m, (d, s, n, *_r) in MODULOS.items():
            r = set(range(s, s + n))
            self.assertFalse(usados[d] & r, m)
            usados[d] |= r

    def test_caben_en_memoria(self):
        for m, (d, s, n, org, *_r) in MODULOS.items():
            self.assertLessEqual(org + n * SECTOR, 0x10000, m)

    def test_el_sector_0_lee_el_cargador(self):
        # arr1 y arr2: BDOS 2F con DE=4, H=8 en 0x8000; arr3 pide el disco A y lee lo mismo
        d = discos()
        for i in (0, 1):
            self.assertIn(bytes.fromhex("2100081104000e2f"), d[i][:SECTOR])

    def test_los_dos_cargadores_son_distintos(self):
        d = discos()
        self.assertNotEqual(d[0][4 * SECTOR:12 * SECTOR], d[1][4 * SECTOR:12 * SECTOR])


if __name__ == "__main__":
    unittest.main()
