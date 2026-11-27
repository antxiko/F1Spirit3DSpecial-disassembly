"""La pagina de los textos contra lo que se lee de los discos (tools/textos.py).

1) Cada fila de la pagina es una lista que se lee en esa direccion y trae esas palabras.
2) Cada lista que se lee de los discos sale en la pagina: por su direccion, por un grupo (los nombres
   de una tabla de punteros), por ser copia en intro1 de una del Game Disk A, o en IGNORA con su razon.
"""
import os
import re
import sys
import unittest

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "tools"))
import textos as T  # noqa: E402
import textos_web as W  # noqa: E402

# tablas de numeros (sprites, curvas) que el formato de las listas lee como letras
IGNORA = {("intro1", 0x0815), ("demo1a", 0x3B6D), ("carr3b", 0x4AB3), ("carr3b", 0x4C51),
          ("carr3b", 0x4EA3), ("carr3b", 0x5650), ("carr3b", 0x576A),
          ("intro1", 0x1040)}   # ld de,0x1040 de 0x0D0B es la posicion (16, 64), no una direccion
# tablas de punteros a nombres: (modulo, desde, hasta) cubre las listas de en medio
GRUPOS = [("juego2", 0x1446, 0x15A2), ("demo1b", 0x4CDA, 0x4D67), ("res3", 0x25C6, 0x2643)]


def palabras(t):
    return re.findall(r"[A-Z]{2,}", t)


class Textos(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.res, _ = T.todos()
        cls.por = {(m, d): " ".join(t for _, t in ent) for m, d, ent, _ in cls.res}

    def texto_en(self, m, d):
        for g, a, z in GRUPOS:      # una fila de grupo: todas las listas de la tabla desde ahi
            if m == g and a <= d <= z:
                return " ".join(t for (mm, dd), t in self.por.items() if mm == m and d <= dd <= z)
        if (m, d) in self.por:
            return self.por[(m, d)]
        if m == "arr3":     # 17 + 18 letras de largo fijo que copia LDIRVM (0xC025 y 0xC039), sin 0xFF
            b, org = T.modulo(m)
            return b[d - org:d - org + 35].decode()
        b, org = T.modulo(m)
        ent = T.lista_en(b, d - org)
        self.assertIsNotNone(ent, "%s 0x%04X no se lee como lista" % (m, d))
        return " ".join(t for _, t in ent)

    def test_cada_fila_se_lee_en_su_sitio(self):
        for p in W.PANTALLAS:
            for m, d, quien, texto, _ in p[4]:
                leido = self.texto_en(m, d)
                for w in palabras(texto):
                    if w not in ("ES",):
                        self.assertIn(w, leido, "%s 0x%04X: %s" % (m, d, texto))

    def test_cada_lista_sale_en_la_pagina(self):
        pag = {(m, d) for p in W.PANTALLAS for (m, d, *_) in p[4]}
        juego2 = {t for (m, d), t in self.por.items() if m == "juego2"}
        for (m, d), t in self.por.items():
            if (m, d) in pag or (m, d) in IGNORA:
                continue
            if any(m == g and a <= d <= z for g, a, z in GRUPOS):
                continue
            if m == "intro1" and any(set(palabras(t)) <= set(palabras(j)) for j in juego2):
                continue
            self.fail("%s 0x%04X no sale en la pagina: %s" % (m, d, t))


if __name__ == "__main__":
    unittest.main()
