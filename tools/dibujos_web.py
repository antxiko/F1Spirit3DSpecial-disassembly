#!/usr/bin/env python3
"""Escribe docs/es/LOS-DIBUJOS.md y docs/THE-PICTURES.md: todos los dibujos del juego.

1) La VRAM de cada pantalla (tools/vram_paginas.py sobre las partidas de tools/f1run.py): las cuatro paginas.
2) Cada sitio del listado que lee del disco (tools/lecturas.py), con la rutina que lo hace: quien pone cada
   bloque. tests/test_dibujos.py comprueba que estan todos.
3) Los sprites: los dos juegos de 64 patrones de la carrera (tools/sprites_hoja.py) y cuales se han visto en
   pantalla (work/sprites_uso.json, de tools/sprites_uso.py), con las tablas que los ponen.
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lecturas import sitios  # noqa: E402

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")

# Recortes de la VRAM que son dibujos (no tablas ni restos de la pantalla anterior): (fichero, partida de
# work/run, pagina, x0, y0, x1, y1, titulo es, titulo en, texto es, texto en)
RECORTES = [
    ("vram_planos", "elige_circuito", 2, 0, 0, 216, 240, "Los planos de los circuitos", "The circuit maps",
     "Los deja en la página 2 planos (juego2 0x20C2): lee cada uno del disco, lo descomprime en la página 1 y "
     "copia su trozo de 72 × 48 a su sitio de la tabla 0x2102. Aquí, quince en su rejilla.",
     "planos (juego2 0x20C2) leaves them on page 2: it reads each one from the disk, unpacks it on page 1 and "
     "copies its 72 × 48 piece to its place in table 0x2102. Here, fifteen in their grid."),
    ("vram_ajustes", "coche_gp", 2, 0, 0, 152, 240, "Las piezas de los ajustes del coche", "The pieces of the car settings",
     "Neumáticos, suspensión y la curva del par, en la página 2 (a su derecha hay piezas pisadas por otras); las manda dibujos "
     "(juego2 0x0C53) desde las listas de sectores del programa de los menús.",
     "Tyres, suspension and the torque curve, on page 2 (to their right, pieces overwritten by others); dibujos (juego2 0x0C53) sends them from "
     "the menu program's sector lists."),
    ("vram_ficha", "intro_2930", 0, 0, 0, 256, 128, "La ficha del disco de apertura", "The opening disk's card",
     "La ficha de un Fórmula 1 de 1988 (turbo y atmosférico), que manda dibujos (intro1 0x08C5).",
     "The card of a 1988 Formula 1 (turbo and normally aspirated), sent by dibujos (intro1 0x08C5)."),
    ("vram_carretera", "carrera4540", 1, 0, 0, 256, 96, "La carretera", "The road",
     "La carretera en perspectiva que pinta pinta_carretera (carr3a 0x3032) en la página 1 con rayas de color; "
     "de aquí se copia, línea a línea, a la pantalla.",
     "The road in perspective that pinta_carretera (carr3a 0x3032) paints on page 1 with coloured stripes; it is "
     "copied from here, line by line, to the screen."),
    ("vram_paisaje", "carrera4540", 3, 0, 0, 256, 128, "El paisaje del circuito", "The circuit's landscape",
     "Las 16 piezas de 64 × 32 del paisaje, en la página 3, que pone paisaje (carr3a 0x26D2): las cuatro tiras de "
     "donde sale el horizonte que da la vuelta.",
     "The 16 landscape pieces of 64 × 32, on page 3, put there by paisaje (carr3a 0x26D2): the four strips the "
     "wrapping horizon comes from."),
    ("vram_boxes_fuente", "boxes", 1, 0, 32, 240, 56, "La fuente de los boxes", "The pits' font",
     "La fuente del sector 1 en tres colores, que pone fuentes_boxes (carr3b 0x74B6) en las filas 32-55 de la "
     "página 1.",
     "The font from sector 1 in three colours, put on rows 32-55 of page 1 by fuentes_boxes (carr3b 0x74B6)."),
]

TXT = {
    "es": ("Los dibujos",
           "El juego es de mapa de bits (SCREEN 5 y, para los dibujos grandes, SCREEN 12 del MSX2+). Cada pantalla "
           "lee del disco sus dibujos y los deja en las **páginas de la memoria de vídeo que no se ven**, el "
           "almacén de donde el chip de vídeo copia cada pieza. Aquí están esos almacenes, sacados de ejecutar el "
           "juego (tools/f1run.py) y pintados con su paleta (tools/vram_paginas.py), recortados a lo que son "
           "dibujos: el resto de esas páginas son tablas y restos de la pantalla anterior. Los dos dibujos de "
           "SCREEN 12 están en El juego.",
           "Lo que se lee del disco",
           "Cada sitio del listado que lee del disco, con la rutina que lo hace y lo que trae (tools/lecturas.py; "
           "el test comprueba que no falta ninguno). Los que leen una lista (IX o HL) traen varios dibujos.",
           ("Módulo", "Dirección", "Rutina", "Lee con", "Qué trae")),
    "en": ("The pictures",
           "The game is bitmapped (SCREEN 5 and, for the big pictures, the MSX2+'s SCREEN 12). Each screen reads "
           "its pictures from the disk and leaves them in the **video memory pages that are not on view**, the "
           "store the video chip copies each piece from. Here are those stores, taken from running the game "
           "(tools/f1run.py) and painted with their palette (tools/vram_paginas.py), cut down to what is pictures: "
           "the rest of those pages are tables and leftovers of the previous screen. The two SCREEN 12 pictures "
           "are in The game.",
           "What is read from the disk",
           "Every place in the listing that reads from the disk, with the routine that does it and what it brings "
           "(tools/lecturas.py; the test checks that none is missing). The ones that read a list (IX or HL) bring "
           "several pictures. The descriptions are the listing's notes, in Spanish.",
           ("Module", "Address", "Routine", "Reads with", "What it brings")),
}


def sprites(idioma):
    f = os.path.join(RAIZ, "tools", "sprites_datos.json")
    if not os.path.exists(f):
        return []
    d = json.load(open(f, encoding="utf-8"))
    return d[idioma]


def pagina(idioma):
    t = TXT[idioma]
    i = 1 if idioma == "es" else 2
    pre = "../" if idioma == "es" else ""
    out = ["# " + t[0], "", t[1], ""]
    for img, _, _, x0, _, x1, y1, tes, ten, xes, xen in RECORTES:
        out += ["## " + (tes if idioma == "es" else ten), "", xes if idioma == "es" else xen, "",
                '<img src="%simagenes/%s.png" alt="%s" width="%d">' % (pre, img, tes if idioma == "es" else ten, 2 * (x1 - x0)), ""]
    out += sprites(idioma)
    out += ["## " + t[2], "", t[3], "", "| " + " | ".join(t[4]) + " |", "|" + "---|" * len(t[4])]
    for m, d, a, r, desc in sitios():
        out.append("| %s | 0x%04X | %s | %s | %s |" % (m, d, r, a, desc.replace("|", "/")))
    out.append("")
    return "\n".join(out)


def recortes():
    """Los PNG de RECORTES, desde las partidas de work/run (al doble de tamano)."""
    import pickle
    from PIL import Image
    from vram_paginas import paginas
    hechas = {}
    for img, partida, pag, x0, y0, x1, y1, *_ in RECORTES:
        if partida not in hechas:
            hechas[partida] = paginas(pickle.load(open(os.path.join(RAIZ, "work", "run", partida + ".pkl"), "rb")).vdp)
        ox, oy = (pag & 1) * 256, (pag >> 1) * 256
        im = hechas[partida].crop((ox + x0, oy + y0, ox + x1, oy + y1))
        im.resize((2 * (x1 - x0), 2 * (y1 - y0)), Image.NEAREST).save(os.path.join(RAIZ, "docs", "imagenes", img + ".png"))


def main():
    if "--imagenes" in sys.argv:
        recortes()
    open(os.path.join(RAIZ, "docs", "es", "LOS-DIBUJOS.md"), "w", encoding="utf-8").write(pagina("es"))
    open(os.path.join(RAIZ, "docs", "THE-PICTURES.md"), "w", encoding="utf-8").write(pagina("en"))


if __name__ == "__main__":
    main()
