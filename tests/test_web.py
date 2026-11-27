"""La web, comprobada contra los listados y los discos: las cifras de la portada, la tabla de circuitos,
lo que cuentan las curiosidades, los pares de paginas y los nombres de otros juegos de la serie."""
import json
import os
import re
import sys
import unittest

RAIZ = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
DOCS = os.path.join(RAIZ, "docs")

# Los demas juegos de la serie. "F-1 Spirit" NO esta en la lista: es parte del nombre de este juego; se
# comprueba aparte que siempre vaya seguido de "3D Special".
OTROS_JUEGOS = (
    "Tennis", "Pitfall", "Temptations", "Stardust", "Ale Hop", "Colt 36",
    "Antarctic", "Athletic Land", "Monkey Academy", "Pippols",
    "Time Pilot", "Frogger", "Super Cobra", "Billiards", "Mahjong",
    "Hyper Rally", "Nemesis", "Demonia", "Cabbage", "Hole in One",
    "Casio World Open", "3D Golf", "Konami's Baseball", "Yie Ar Kung-Fu",
    "King's Valley", "Sky Jaguar", "Mopi Ranger", "Descubrimiento",
    "War in Middle Earth", "Ping Pong", "Road Fighter",
    "Hyper Sports", "Hyper Olympic", "Goonies", "Knightmare", "Twin Bee",
    "Circus Charlie", "Comic Bakery", "Magical Tree",
    "King Kong", "Vampire Killer", "Q*bert", "Qbert", "Quarth",
    "Space Manbow", "Salamander", "Parodius", "Usas", "Galious",
    "Goemon", "Hinotori", "Shalom", "Rastan", "Dunk Shot", "Pennant",
    "Game Master", "Synthesizer", "Majutsushi", "Sparkie", "Juno First",
    "Crazy Train", "Pooyan", "Ski Command", "Exciting Baseball", "Exciting Jockey",
    "Pachinko", "Car Fighter", "Ice World", "Sindbad", "Eagle Fighter", "Exoide", "Ninpouchou",
    "Mangetsu", "Koneko", "Moai", "Stone of Wisdom", "Seal of Hades", "Youkai", "Issun", "Game Land",
    "Uranai", "Fortune", "omikuji", "Snatcher", "Metal Gear", "Contra", "Elevator Action",
)

PARES = [("THE-GAME.md", "EL-JUEGO.md"), ("THE-CIRCUITS.md", "LOS-CIRCUITOS.md"),
         ("CURIOSITIES.md", "CURIOSIDADES.md"), ("UNDER-THE-HOOD.md", "POR-DENTRO.md"),
         ("THE-MUSIC.md", "LA-MUSICA.md"), ("THE-TEXTS.md", "LOS-TEXTOS.md"), ("THE-PICTURES.md", "LOS-DIBUJOS.md")]


def lee(ruta):
    with open(ruta, encoding="utf-8") as f:
        return f.read()


def imagenes(texto):
    return re.findall(r'src="(?:\.\./)?imagenes/([^"]+)"', texto)


def binario(m):
    from modulos import bytes_de
    return bytes_de(m)


class LasCifras(unittest.TestCase):
    def setUp(self):
        import contenido_web
        self.w = contenido_web

    def test_codigo_y_datos_de_los_19_modulos(self):
        from modulos import MODULOS
        c = d = 0
        for m in MODULOS:
            p = os.path.join(RAIZ, "work", m + ".trace.json")
            if not os.path.exists(p):
                self.skipTest("falta make trace")
            n = sum(b - a for k, a, b in json.load(open(p))["blocks"] if k == "c")
            c += n
            d += len(binario(m)) - n
        self.assertEqual((c, d), (self.w.CODIGO, self.w.DATOS))
        self.assertEqual(len(MODULOS), self.w.MODULOS)

    def test_rutinas_instrucciones_y_comentarios(self):
        import cifras
        self.assertEqual(cifras.mide(), (self.w.RUTINAS, self.w.INSTRUCCIONES, self.w.COMENTARIOS))

    def test_sectores_y_volcados(self):
        from modulos import discos
        D = discos()
        self.assertEqual(self.w.SECTORES, sum(len(d) for d in D) // 512)
        sha = open(os.path.join(RAIZ, "tools", "discos.sha1")).read().split()[0::2]
        self.assertEqual(tuple(sha), self.w.SHA1)
        for idioma in ("es", "en"):
            ficha = " ".join(self.w.PORTADA[idioma]["ficha"])
            for s in sha:
                self.assertIn(s[:8], ficha)

    def test_las_paginas_dicen_las_cifras(self):
        en = lee(os.path.join(DOCS, "UNDER-THE-HOOD.md"))
        es = lee(os.path.join(DOCS, "es", "POR-DENTRO.md"))
        for n in (self.w.CODIGO, self.w.DATOS, self.w.RUTINAS, self.w.INSTRUCCIONES):
            self.assertIn(self.w.mil(n, "en"), en)
            self.assertIn(self.w.mil(n, "es"), es)


class LosCircuitos(unittest.TestCase):
    def test_la_tabla_sale_de_juego2(self):
        import circuitos
        filas = circuitos.tabla()
        self.assertEqual(len(filas), 16)
        en = lee(os.path.join(DOCS, "THE-CIRCUITS.md"))
        es = lee(os.path.join(DOCS, "es", "LOS-CIRCUITOS.md"))
        for i, f in enumerate(filas):
            self.assertIn("| %d | %s | %s km | %s | %d |" % (i + 1, f["nombre"], f["km"], f["record"], f["vueltas"]), en)
            self.assertIn("| %s km | %s | %d |" % (f["km"].replace(".", ","), f["record"], f["vueltas"]), es)

    def test_la_otra_tabla_del_disco_de_apertura(self):
        d = binario("intro1")
        i = d.find(b"MONACO\xff")
        self.assertEqual(d[i + 7:i + 11], b"5\x0003")
        i = d.find(b"BELGIUM\xff")
        self.assertEqual(d[i + 8:i + 12], b"4\x0094")
        i = d.find(b"FRANCE\xff")
        self.assertEqual(d[i + 7:i + 22], b"3\x0081\xff1\x0010\x0038\xff3\xff")


class LasCuriosidades(unittest.TestCase):
    def test_la_comprobacion_que_siempre_pasa(self):
        d = binario("carg2")
        self.assertEqual(d[0x8C3B - 0x8000:0x8C3E - 0x8000], b"\xCD\x46\x8C")    # call 0x8C46
        self.assertEqual(d[0x8C46 - 0x8000:0x8C49 - 0x8000], b"\x3E\x04\xC9")    # ld a,4 / ret

    def test_la_trampa_de_la_carrera(self):
        d = binario("carr3b")
        o = lambda a: a - 0x4000                                                  # noqa: E731
        self.assertEqual(d[o(0x63A4):o(0x63A9)], b"\x3A\x3B\x8C\xFE\xCD")        # ld a,(0x8C3B) / cp 0xCD
        self.assertEqual(d[o(0x6437):o(0x6443)],
                         b"\x21\x63\x64\x11\x43\x64\x01\x40\x00\xED\xB0\xC9")     # 64 bytes de 0x6463 a 0x6443
        self.assertEqual(d[o(0x6483):o(0x6486)], b"\x3A\x12\xC4")                # detras: el freno

    def test_el_freno_mira_dos_veces_c135(self):
        d = binario("carr3b")
        o = lambda a: a - 0x4000                                                  # noqa: E731
        self.assertEqual(d[o(0x64FF):o(0x6502)], b"\x3A\x35\xC1")
        self.assertEqual(d[o(0x6506):o(0x6509)], b"\x3A\x35\xC1")
        self.assertNotIn(b"\x3A\x36\xC1", d[o(0x6483):o(0x6517)])


class LasPaginas(unittest.TestCase):
    def test_los_pares_existen_y_tienen_las_mismas_imagenes(self):
        for en, es in PARES:
            a = lee(os.path.join(DOCS, en))
            b = lee(os.path.join(DOCS, "es", es))
            una = lambda t: sorted(re.sub(r"_(es|en)\.svg$", ".svg", x) for x in imagenes(t))   # con texto: una por idioma
            self.assertEqual(una(a), una(b), en)

    def test_cada_imagen_nombrada_existe_y_todas_se_usan(self):
        usadas = set()
        for en, es in PARES:
            for t in (lee(os.path.join(DOCS, en)), lee(os.path.join(DOCS, "es", es))):
                for im in imagenes(t):
                    self.assertTrue(os.path.exists(os.path.join(DOCS, "imagenes", im)), im)
                    usadas.add(im)
        from contenido_web import LOGOTIPO
        usadas.add(LOGOTIPO)
        self.assertEqual(usadas, set(os.listdir(os.path.join(DOCS, "imagenes"))))

    def test_nunca_consola(self):
        for raiz, _, ficheros in os.walk(DOCS):
            for fn in ficheros:
                if fn.endswith((".md", ".html")):
                    texto = re.sub(r"<style>.*?</style>", "", lee(os.path.join(raiz, fn)), flags=re.S)
                    self.assertNotIn("consol", texto.lower(), fn)      # la fuente "consolas" del estilo no cuenta


class OtrosJuegos(unittest.TestCase):
    def _revisa(self, ruta):
        texto = re.sub(r'data:image/[^"]+', "", lee(ruta))     # las imagenes embebidas de la portada no cuentan
        for j in OTROS_JUEGOS:
            self.assertNotIn(j, texto, "%s nombra %s" % (ruta, j))
        for m in re.finditer(r"F-1 Spirit", texto):
            self.assertEqual(texto[m.end():m.end() + 11], " 3D Special", "%s: %s" % (ruta, texto[m.start():m.end() + 20]))

    def test_la_web_no_nombra_otro(self):
        for raiz, _, ficheros in os.walk(DOCS):
            for fn in ficheros:
                if fn.endswith((".md", ".html")) and not fn.startswith("_"):
                    self._revisa(os.path.join(raiz, fn))

    def test_las_herramientas_de_la_web_no_nombran_otro(self):
        for fn in ("contenido_web.py", "make_web.py", "jekyll.py", "estilo_web.py"):
            self._revisa(os.path.join(RAIZ, "tools", fn))


if __name__ == "__main__":
    unittest.main()
