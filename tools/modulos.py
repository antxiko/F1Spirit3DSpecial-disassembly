#!/usr/bin/env python3
"""Los modulos de CODIGO de los tres discos: de donde salen, cuanto se lee y donde se ejecutan.

Los discos no tienen ficheros: cada modulo es un tramo de sectores que el cargador lee por
BDOS 0x2F (DE sector, H cuantos) a una direccion fija. Todo lo que no esta aqui es dato.
Cada carga esta medida en f1run (tools/f1run.py) y en el codigo que la pide (columna `quien`).

MUNDO: que cargador esta en memoria. 1 = el del disco 1 (Opening Disk, despachador en 0x807E);
2 = el del disco 2 (Game Disk A), que sigue en memoria cuando se mete el disco 3 (Game Disk B:
su arranque vuelve a leer los sectores 4-11 del disco A; despachador en 0x8075).
GRUPO: que esta en memoria a la vez dentro de un mundo. None = fijo (cargador y musica).
Los demas comparten 0x0200-0x7FFF y solo se ven con su grupo.

Uso: modulos.py lista          nombre disco sector cuantos org
     modulos.py org <nombre>
     modulos.py corta          escribe work/<nombre>.bin
"""
import os
import sys

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
SECTOR = 512

# nombre: (disco, sector, cuantos, org, mundo, grupo, quien lo carga y que es)
MODULOS = {
    "arr1":   (1, 0, 1, 0xC000, 1, "arranque", "sector 0 del disco 1: el MSX lo lee en 0xC000 y llama 0xC01E; lee el cargador"),
    "carg1":  (1, 4, 8, 0x8000, 1, None, "EL CARGADOR del disco 1: arr1 lee los sectores 4-11 en 0x8000"),
    "pre1":   (1, 2, 2, 0x4000, 1, "pre1", "primera pantalla del disco 1: carg1 0x8B36 (C000=0) lee los sectores 2-3 en 0x4000 y 0x8B43 salta alli"),
    "son1":   (1, 912, 16, 0x9000, 1, None, "musica FM del disco 1: carg1 0x8925 lo lee en 0x9000"),
    "tit1":   (1, 1424, 3, 0x0200, 1, "tit1", "titulo del disco 1: carg1 0x8E4E lo lee en 0x0200 (C000=1)"),
    "intro1": (1, 16, 32, 0x0200, 1, "intro1", "introduccion: carg1 lo lee en 0x0200 (C000=4)"),
    "demo1a": (1, 1040, 31, 0x0200, 1, "demo1", "la demostracion: carg1 0x89F7 (C001=2) lo lee en 0x0200"),
    "demo1b": (1, 1071, 32, 0x4000, 1, "demo1", "la demostracion, segunda pieza: carg1 0x89F7 en 0x4000"),
    "arr2":   (2, 0, 1, 0xC000, 2, "arranque", "sector 0 del disco 2: el MSX lo lee en 0xC000 y llama 0xC01E"),
    "arr3":   (3, 0, 1, 0xC000, 2, "arranque", "sector 0 del disco 3: pide el disco A y lee SUS sectores 4-11"),
    "carg2":  (2, 4, 8, 0x8000, 2, None, "EL CARGADOR del disco 2: arr2 (o arr3, del disco A) lo lee en 0x8000"),
    "pre2":   (2, 2, 2, 0x4000, 2, "pre2", "primera pantalla del disco 2: carg2 0x8C2B (C000=0) lee los sectores 2-3 en 0x4000 y 0x8C38 salta alli"),
    "son2fm": (2, 768, 16, 0x9000, 2, None, "musica con FM: carg2 0x894F lo lee en 0x9000 si hay MSX-MUSIC"),
    "son2":   (2, 800, 13, 0x9000, 2, None, "musica sin FM: carg2 0x894F lo lee en 0x9000 si no hay MSX-MUSIC"),
    "tit2":   (2, 880, 4, 0x0200, 2, "tit2", "titulo del disco 2: carg2 lo lee en 0x0200"),
    "juego2": (2, 16, 31, 0x0200, 2, "juego2", "PROGRAMA PRINCIPAL (menus): carg2 lo lee en 0x0200 (C000=4)"),
    "carr3a": (3, 24, 31, 0x0200, 2, "carr3", "LA CARRERA: juego2 lo lee del disco 3 en 0x0200"),
    "carr3b": (3, 55, 32, 0x4000, 2, "carr3", "la carrera, segunda pieza: en 0x4000"),
    "res3":   (3, 960, 19, 0x0800, 2, "res3", "RESULTADOS: carg2 0x8AA8 (lo pide carr3a 0x03A1) lo lee en 0x0800 encima de la carrera"),
}


def discos():
    return [open(os.path.join(RAIZ, "disk", "disco%d.dsk" % i), "rb").read() for i in (1, 2, 3)]


def bytes_de(nombre, d=None):
    dsk, s, n, org, mundo, g, _ = MODULOS[nombre]
    d = d or discos()
    return d[dsk - 1][s * SECTOR:(s + n) * SECTOR]


def main():
    if sys.argv[1] == "lista":
        for n, (dsk, s, k, org, mundo, g, q) in MODULOS.items():
            print("%-7s %d %4d %2d %04X  %s" % (n, dsk, s, k, org, q))
    elif sys.argv[1] == "org":
        print("0x%04X" % MODULOS[sys.argv[2]][3])
    elif sys.argv[1] == "corta":
        d = discos()
        os.makedirs(os.path.join(RAIZ, "work"), exist_ok=True)
        for n in MODULOS:
            open(os.path.join(RAIZ, "work", n + ".bin"), "wb").write(bytes_de(n, d))


if __name__ == "__main__":
    main()
