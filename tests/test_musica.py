"""La pagina de la musica: cada MP3 de docs/audio sale en las dos paginas, con la huella del MP3 que hay."""
import hashlib
import os
import re
import unittest

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")


def audios(pagina):
    t = open(os.path.join(RAIZ, "docs", pagina), encoding="utf-8").read()
    return dict(re.findall(r'audio/([\w]+)\.mp3\?v=([0-9a-f]{8})', t))


class Musica(unittest.TestCase):
    def test_cada_mp3_en_las_dos_paginas(self):
        mp3 = {f[:-4] for f in os.listdir(os.path.join(RAIZ, "docs", "audio")) if f.endswith(".mp3")}
        es, en = audios("es/LA-MUSICA.md"), audios("THE-MUSIC.md")
        self.assertEqual(set(es), mp3)
        self.assertEqual(set(en), mp3)
        self.assertEqual(len(mp3), 20)

    def test_la_huella_es_la_del_mp3(self):
        for clave, v in audios("THE-MUSIC.md").items():
            d = open(os.path.join(RAIZ, "docs", "audio", clave + ".mp3"), "rb").read()
            self.assertEqual(hashlib.sha1(d).hexdigest()[:8], v, clave)


if __name__ == "__main__":
    unittest.main()
