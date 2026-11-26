"""El arranque de F-1 Spirit 3D Special: los discos base y las primeras lecturas del cargador."""
import hashlib
import os
import sys
import unittest

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
sys.path.insert(0, os.path.join(RAIZ, "tools"))

SHA1 = {1: "155702d3d41b8f8b3d4659d42aa474ce12f4d3c9",
        2: "9877150e691d41b615683684cf0b78fc84649d37",
        3: "9ab94b449cb3b2c7ea7f87c2f03eebfacddc4019"}


class Arranque(unittest.TestCase):
    def test_discos_base(self):
        for n, h in SHA1.items():
            d = open(os.path.join(RAIZ, "disk", "disco%d.dsk" % n), "rb").read()
            self.assertEqual(len(d), 737280)
            self.assertEqual(hashlib.sha1(d).hexdigest(), h)

    def test_sector_0_lee_4_a_11_en_8000(self):
        # C02C: DTA=8000 (BDOS 1A), luego BDOS 2F con DE=4 y H=8
        d = open(os.path.join(RAIZ, "disk", "disco1.dsk"), "rb").read()
        self.assertEqual(d[0x2C:0x3F].hex(), "1100800e1acd7df3210008110400" "0e2fc37df3")

    def test_primeras_lecturas_como_openmsx(self):
        # Las mismas que da la sonda de openMSX (work/lec1.txt): sector, cuantos, destino
        from f1run import F1
        m = F1(1)
        m.arranca()
        m.cuadro(400)
        got = [(s, n, d) for _, s, n, d, _ in m.lecturas[:4]]
        self.assertEqual(got, [(4, 8, 0x8000), (912, 16, 0x9000), (2, 2, 0x4000), (1424, 3, 0x0200)])
        self.assertEqual(m.slot, [3, 3, 3, 3])


if __name__ == "__main__":
    unittest.main()
