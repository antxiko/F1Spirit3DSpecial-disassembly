#!/usr/bin/env python3
"""Los textos de los 19 modulos: las listas que escriben las rutinas de letras del juego.

Formato (escribe3 de tit2, escribe_lista de res3, menu_dos de juego2...): x, y, letras..., 0xFE y
otra x, y, ...; 0xFF = fin. Las letras son ASCII de '0' a 'Z' (la fuente las pinta como caracter -
0x20), 0x00 es el espacio y algunos signos tienen su codigo (abajo LETRA). Algunas rutinas llevan
un tercer byte (la pagina) tras x, y: se nota porque no es letra.

Este programa NO adivina: un tramo cuenta como texto si (1) se lee entero con ese formato hasta un
0xFF o un 0xFE y (2) alguna instruccion del listado (ld hl / ld de / ld ix / defw de una tabla) apunta a
su principio o al de una lista que lo contiene. Lo que salga sin quien lo use se marca SIN LECTOR.

Uso: textos.py            (todos, con quien los usa)
"""
import os
import re
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from modulos import MODULOS, SECTOR   # noqa: E402

RAIZ = os.path.join(AQUI, "..")



def letra(b):
    """0x20-0x5A ASCII, 0x5B el punto, 0x00 el espacio; 0x5C-0x7F son dibujos de la fuente (flechas,
    el hueco de una cifra, los dos puntos...): salen como '~'."""
    if 0x20 <= b <= 0x5A:
        return chr(b)
    if b == 0x5B:
        return "."
    if 0x5C <= b <= 0x7F:
        return "~"
    return " " if b == 0x00 else None


def modulo(m):
    dk, s, n, org = MODULOS[m][:4]
    d = open(os.path.join(RAIZ, "disk", "disco%d.dsk" % dk), "rb").read()
    return d[s * SECTOR:(s + n) * SECTOR], org


def lee_lista(b, o, cab):
    """La lista que empieza en b[o]: cab bytes de cabecera (x, y y quiza la pagina), letras, 0xFE y otra
    cabecera..., hasta 0xFF. [(posicion, texto)] o None si no se lee asi o no trae ninguna palabra."""
    ent = []
    if cab == 0:
        q = o
        while q < len(b) and letra(b[q]) is not None:
            q += 1
        if q == o or q >= len(b) or b[q] != 0xFF or not re.search("[A-Z]{2}", "".join(letra(c) for c in b[o:q])):
            return None
        return [(o, "".join(letra(c) for c in b[o:q]))]
    while True:
        p = o + cab
        q = p
        while q < len(b) and letra(b[q]) is not None:
            q += 1
        if q == p or q >= len(b) or b[q] not in (0xFE, 0xFF):
            return None
        ent.append((p, "".join(letra(c) for c in b[p:q])))
        if b[q] == 0xFF:
            break
        o = q + 1
    if not any(re.search("[A-Z]{2}", t) for _, t in ent):
        return None
    return ent


def palabras(b):
    """Tramos de letras A-Z de 2 o mas: para ver lo que no cubre ninguna lista."""
    for mm in re.finditer(rb"[A-Z]{3,}", b):
        yield mm.start(), mm.end()


def lectores(m):
    """{direccion: [quien]}: cada ld rr,nnnn del listado (la direccion de la instruccion)."""
    r = {}
    f = os.path.join(RAIZ, "src", "f1_%s.asm" % m)
    for l in open(f, encoding="utf-8"):
        mm = re.search(r"ld (hl|de|ix|iy|bc),0*([0-9a-f]{3,4})h\s*;([0-9a-f]{4})", l)
        if mm:
            r.setdefault(int(mm.group(2), 16), []).append(mm.group(3).upper())
    return r


def lista_en(b, o, cabs=(2, 3, 0)):
    # si la "cabecera" son dos letras A-Z y se lee como letras sueltas hasta 0xFF, son letras sueltas
    if 0 in cabs and 0x41 <= b[o] <= 0x5A and 0x41 <= b[o + 1] <= 0x5A and lee_lista(b, o, 0):
        cabs = (0,)
    for cab in cabs:
        ent = lee_lista(b, o, cab)
        if ent:
            return ent
    return None


def tablas(b, org):
    """Tablas de punteros: 4 o mas palabras seguidas, cada una al principio de una lista que se lee.
    {direccion de la lista: ["T" + direccion de su palabra]}"""
    r = {}
    o = 0
    while o < len(b) - 1:
        k = o
        while k < len(b) - 1:
            v = (b[k] | b[k + 1] << 8) - org
            if not (0 <= v < len(b) and lista_en(b, v, (0,))):
                break
            k += 2
        if (k - o) // 2 >= 4:
            for w in range(o, k, 2):
                r.setdefault(b[w] | b[w + 1] << 8, []).append("T%04X" % (org + w))
            o = k
        else:
            o += 1
    return r


def todos():
    """[(modulo, inicio, [(posicion, texto)], quien)] y [(modulo, posicion, palabra)] sin lista."""
    res, sueltas = [], []
    for m in MODULOS:
        if m.startswith(("son", "arr1", "arr2")):
            continue
        b, org = modulo(m)
        lec = lectores(m)
        tab = tablas(b, org)
        for d, q in tab.items():
            lec.setdefault(d, []).extend(q)
        cubre = set()
        for d in sorted(lec):
            o = d - org
            if not 0 <= o < len(b) or o in cubre:
                continue
            ent = lista_en(b, o, (0, 2, 3) if d in tab else (2, 3, 0))
            if ent:
                res.append((m, d, ent, lec[d]))
                for p, t in ent:
                    cubre.update(range(p - 3, p + len(t) + 1))
        for i, j in palabras(b):
            if i not in cubre:
                sueltas.append((m, org + i, b[i:j].decode()))
    return res, sueltas


def main():
    res, sueltas = todos()
    for m, ini, ent, quien in res:
        print("%-7s %04X %-14s %s" % (m, ini, ",".join(quien[:3]), " | ".join(t.strip() for _, t in ent)))
    print("\nSIN LISTA:")
    for m, d, t in sueltas:
        print("  %-7s %04X %s" % (m, d, t))


if __name__ == "__main__":
    main()
