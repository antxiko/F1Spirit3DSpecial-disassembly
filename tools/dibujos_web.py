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

# Una imagen por pantalla, con sus cuatro paginas de VRAM (0 y 1 arriba, 2 y 3 abajo), de tools/vram_sello.py: solo
# lo que ha escrito el programa de esa pantalla (lo de antes, en negro), y el SCREEN 12 pintado como YJK.
# (fichero, como se saco, titulo es, titulo en, texto es, texto en)
PANTALLAS = [
    ("vram_titulo", "vram_sello.py 2 ... titulo:690:p:y; la pagina 1 de t2300:2300 (la escena a la vista, para su paleta)", "El título del Game Disk A", "Game Disk A's title",
     "Arriba a la izquierda, el dibujo del coche en SCREEN 12, pintado como YJK; en SCREEN 12 la memoria va "
     "entrelazada y la mitad de sus bytes cae en la página 2 (en gris). Página 1: los trozos de la escena (el coche "
     "que pasa, el piloto) y la fuente. Página 3: el logotipo, © 1988 KONAMI y PUSH SPACE KEY.",
     "Top left, the car picture in SCREEN 12, painted as YJK; in SCREEN 12 the memory is interleaved and half its "
     "bytes fall on page 2 (in grey). Page 1: the pieces of the scene (the passing car, the driver) and the font. "
     "Page 3: the logo, © 1988 KONAMI and PUSH SPACE KEY."),
    ("vram_apertura", "vram_sello.py 1 ... a2950:2950:p (con la ficha a la vista, para su paleta)", "El disco de apertura", "The opening disk",
     "La ficha de un Fórmula 1 de 1988 (turbo y atmosférico) y el menú de los modos, como los enseña la "
     "presentación, y en la página 1 las cifras y la fuente.",
     "The card of a 1988 Formula 1 (turbo and normally aspirated) and the modes menu, as the presentation shows "
     "them, and on page 1 the digits and the font."),
    ("vram_menus", "vram_sello.py 2 ... circuito:2890:p", "Los menús y los circuitos", "The menus and the circuits",
     "Página 0: la elección del circuito, a la vista. Página 2: los planos de los circuitos, que planos (juego2 "
     "0x20C2) descomprime en la página 1 y copia a su sitio. Páginas 1 y 3: LOADING, la fuente y el plano elegido.",
     "Page 0: the circuit choice, on view. Page 2: the circuit maps, which planos (juego2 0x20C2) unpacks on page 1 "
     "and copies to their place. Pages 1 and 3: LOADING, the font and the chosen map."),
    ("vram_carrocerias", "vram_sello.py 2 ... coche:3440:p", "Las carrocerías", "The bodies",
     "Las cuatro carrocerías, turbo y atmosférica en dos colores, con sus fichas y el menú COLOR CHANGE / BODY "
     "CHANGE.",
     "The four bodies, turbo and normally aspirated in two colours, with their cards and the COLOR CHANGE / BODY "
     "CHANGE menu."),
    ("vram_ajustes", "vram_sello.py 2 ... coche2:4090:p", "Los ajustes del coche", "The car settings",
     "Las piezas de la pantalla de ajustes: motor, neumáticos, suspensión, frenos, cambio, alerón y la curva del "
     "par. Algunas quedan pisadas a medias por las que se cargan después, y la franja de puntos sueltos de la "
     "página 1 son bytes que escribe el programa de los menús y que no forman ningún dibujo.",
     "The pieces of the settings screen: engine, tyres, suspension, brakes, gearbox, wing and the torque curve. "
     "Some are half covered by the ones loaded later, and the strip of loose dots on page 1 is bytes the menu "
     "program writes there that make no picture."),
    ("vram_carrera", "vram_sello.py 2 ... carrera:4540:p", "La carrera", "The race",
     "Página 0: lo que se ve, la carretera arriba y la cabina abajo. Página 1: la carretera en perspectiva que "
     "pinta pinta_carretera (carr3a 0x3032) y la fuente del marcador. Página 2: el cielo. Página 3: las 16 piezas "
     "del paisaje (paisaje, carr3a 0x26D2), de donde sale el horizonte que da la vuelta.",
     "Page 0: what you see, the road at the top and the cockpit at the bottom. Page 1: the road in perspective "
     "drawn by pinta_carretera (carr3a 0x3032) and the dashboard font. Page 2: the sky. Page 3: the 16 landscape "
     "pieces (paisaje, carr3a 0x26D2), where the wrapping horizon comes from."),
    ("vram_boxes", "vram_sello.py boxes_ini.pkl ... boxes:690", "Los boxes", "The pits",
     "Página 0: los boxes, a la vista. Página 1: la fuente en tres colores (fuentes_boxes, carr3b 0x74B6), el "
     "coche con los mecánicos en sus posturas y los carteles.",
     "Page 0: the pits, on view. Page 1: the font in three colours (fuentes_boxes, carr3b 0x74B6), the car with "
     "the mechanics in their postures and the billboards."),
    ("vram_podio", "POKES=C420=02 MANTEN=C103=01 vram_sello.py gp_race.pkl ... podio:700", "El podio", "The podium",
     "Página 1: la escena del ganador, a la vista. Página 2: los cuadros de su animación.",
     "Page 1: the winner's scene, on view. Page 2: the frames of its animation."),
    ("vram_fin", "POKES='C420=02 C039=0F' vram_sello.py gp_race.pkl ... fin1:2600", "El fin de la temporada",
     "The end of the season",
     "La puesta de sol con el piloto sentado junto al coche y, en las páginas de abajo, los cuadros del sol que "
     "se esconde.",
     "The sunset with the driver sitting by the car and, on the pages below, the frames of the setting sun."),
]

TXT = {
    "es": ("Los dibujos",
           "El juego es de mapa de bits (SCREEN 5 y, para los dibujos grandes, SCREEN 12 del MSX2+). Cada pantalla "
           "lee del disco sus dibujos y los deja en las **páginas de la memoria de vídeo que no se ven**, el "
           "almacén de donde el chip de vídeo copia cada pieza. Aquí están esos almacenes, sacados de ejecutar el "
           "juego (tools/f1run.py): cada imagen son las cuatro páginas (0 y 1 arriba, 2 y 3 abajo) con **solo lo que "
           "ha escrito el programa de esa pantalla**; lo que queda de pantallas anteriores sale en negro "
           "(tools/vram_sello.py sella cada byte con el cuadro en que se escribió). El SCREEN 12 se pinta como YJK.",
           "Lo que se lee del disco",
           "Cada sitio del listado que lee del disco, con la rutina que lo hace y lo que trae (tools/lecturas.py; "
           "el test comprueba que no falta ninguno). Los que leen una lista (IX o HL) traen varios dibujos.",
           ("Módulo", "Dirección", "Rutina", "Lee con", "Qué trae")),
    "en": ("The pictures",
           "The game is bitmapped (SCREEN 5 and, for the big pictures, the MSX2+'s SCREEN 12). Each screen reads "
           "its pictures from the disk and leaves them in the **video memory pages that are not on view**, the "
           "store the video chip copies each piece from. Here are those stores, taken from running the game "
           "(tools/f1run.py): each picture is the four pages (0 and 1 on top, 2 and 3 below) with **only what that "
           "screen's program has written**; what is left from earlier screens shows as black (tools/vram_sello.py "
           "stamps every byte with the frame it was written in). SCREEN 12 is painted as YJK.",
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
    for img, _, tes, ten, xes, xen in PANTALLAS:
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
