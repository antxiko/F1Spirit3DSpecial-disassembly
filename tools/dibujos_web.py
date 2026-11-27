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

PANTALLAS = [
    ("vram_apertura", "El disco de apertura", "The opening disk",
     "Página 0: la ficha de un Fórmula 1 de 1988 (turbo y atmosférico). Página 1: las cifras y media fuente. "
     "Página 2: el dibujo del coche, que es de SCREEN 12 (YJK) y aquí sale revuelto porque se pinta como "
     "SCREEN 5. Página 3: el logotipo, © 1988 KONAMI y PUSH SPACE KEY.",
     "Page 0: the card of a 1988 Formula 1 (turbo and normally aspirated). Page 1: the digits and half the font. "
     "Page 2: the car picture, which is SCREEN 12 (YJK) and looks scrambled here because it is painted as "
     "SCREEN 5. Page 3: the logo, © 1988 KONAMI and PUSH SPACE KEY."),
    ("vram_menus", "Los menús y los circuitos", "The menus and the circuits",
     "Página 0: la elección del circuito, a la vista. Página 2: los planos de los 16 circuitos, ya "
     "descomprimidos, de donde se copia el del circuito elegido. Páginas 1 y 3: LOADING, el logotipo y la fuente.",
     "Page 0: the circuit choice, on view. Page 2: the maps of the 16 circuits, already unpacked, from where "
     "the chosen one is copied. Pages 1 and 3: LOADING, the logo and the font."),
    ("vram_coche", "El coche y sus ajustes", "The car and its settings",
     "Todas las piezas de la pantalla de ajustes: motor, neumáticos (SLICK / RAIN), suspensión, cambio "
     "(AUTOMATIC / MANUAL), turbo, alerón (DOWN FORCE) y la curva del par, con sus marcos.",
     "All the pieces of the settings screen: engine, tyres (SLICK / RAIN), suspension, gearbox "
     "(AUTOMATIC / MANUAL), turbo, wing (DOWN FORCE) and the torque curve, with their frames."),
    ("vram_carrera", "La carrera", "The race",
     "Página 0: lo que se ve, la carretera arriba y la cabina abajo. Página 1: la carretera en perspectiva "
     "que pinta pinta_carretera (0x3032) y la fuente del marcador (desde la fila 128). Página 2: el cielo; lo de "
     "abajo, pintado como dibujo, sale como ruido. Página 3: las cuatro tiras del paisaje del circuito (16 piezas de 64 × 32), de donde sale el horizonte que da la vuelta.",
     "Page 0: what you see, the road at the top and the cockpit at the bottom. Page 1: the road in "
     "perspective drawn by pinta_carretera (0x3032) and the dashboard font (from row 128). Page 2: the sky; what "
     "is below looks like noise when painted as a picture. Page 3: the four strips of "
     "the circuit's landscape (16 pieces of 64 × 32), where the wrapping horizon comes from."),
    ("vram_boxes", "Los boxes", "The pits",
     "Los carteles (KONAMI, Panasonic, DUNLOP), el coche, la cabina y las piezas de los ajustes "
     "que se cambian en boxes.",
     "The billboards (KONAMI, Panasonic, DUNLOP), the car, the cockpit and the setting pieces "
     "you change in the pits."),
    ("vram_battle", "BATTLE: esperando al otro MSX", "BATTLE: waiting for the other MSX",
     "WAITING / CANCEL: STOP KEY a la vista y, detrás, las piezas de los ajustes del coche.",
     "WAITING / CANCEL: STOP KEY on view and, behind, the pieces of the car settings."),
    ("vram_resultados", "Los resultados", "The results",
     "PLEASE SET DISK A a la vista; en las páginas de atrás sigue el paisaje de la carrera.",
     "PLEASE SET DISK A on view; the race landscape is still in the pages behind."),
    ("vram_fin", "El fin de la temporada", "The end of the season",
     "El rótulo «Fin» en la página 3, la fuente y las piezas de la última escena.",
     "The «Fin» caption on page 3, the font and the pieces of the last scene."),
]

TXT = {
    "es": ("Los dibujos",
           "El juego es de mapa de bits (SCREEN 5 y, para los dibujos grandes, SCREEN 12 del MSX2+). Cada pantalla "
           "lee del disco sus dibujos y los deja en las **cuatro páginas de la memoria de vídeo**; la que se ve es "
           "una y las otras son el almacén de donde el chip de vídeo copia cada pieza. Aquí están las cuatro "
           "páginas de cada pantalla (0 y 1 arriba, 2 y 3 abajo), sacadas de ejecutar el juego (tools/f1run.py) "
           "en ese momento y pintadas con su paleta (tools/vram_paginas.py).",
           "Lo que se lee del disco",
           "Cada sitio del listado que lee del disco, con la rutina que lo hace y lo que trae (tools/lecturas.py; "
           "el test comprueba que no falta ninguno). Los que leen una lista (IX o HL) traen varios dibujos.",
           ("Módulo", "Dirección", "Rutina", "Lee con", "Qué trae")),
    "en": ("The pictures",
           "The game is bitmapped (SCREEN 5 and, for the big pictures, the MSX2+'s SCREEN 12). Each screen reads "
           "its pictures from the disk and leaves them in the **four pages of video memory**; one is on view and "
           "the others are the store the video chip copies each piece from. Here are the four pages of each "
           "screen (0 and 1 on top, 2 and 3 below), taken from running the game (tools/f1run.py) at that moment and "
           "painted with its palette (tools/vram_paginas.py).",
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
    for img, tes, ten, xes, xen in PANTALLAS:
        out += ["## " + (tes if idioma == "es" else ten), "", xes if idioma == "es" else xen, "",
                '<img src="%simagenes/%s.png" alt="%s" width="512">' % (pre, img, tes if idioma == "es" else ten), ""]
    out += sprites(idioma)
    out += ["## " + t[2], "", t[3], "", "| " + " | ".join(t[4]) + " |", "|" + "---|" * len(t[4])]
    for m, d, a, r, desc in sitios():
        out.append("| %s | 0x%04X | %s | %s | %s |" % (m, d, r, a, desc.replace("|", "/")))
    out.append("")
    return "\n".join(out)


def main():
    open(os.path.join(RAIZ, "docs", "es", "LOS-DIBUJOS.md"), "w", encoding="utf-8").write(pagina("es"))
    open(os.path.join(RAIZ, "docs", "THE-PICTURES.md"), "w", encoding="utf-8").write(pagina("en"))


if __name__ == "__main__":
    main()
