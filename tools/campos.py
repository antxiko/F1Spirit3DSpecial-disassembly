#!/usr/bin/env python3
"""Comentarios de linea por diccionario: cada instruccion SIN comentario que toca una variable conocida
(una direccion fija, un campo (IX+n) o un registro (IY+n)) recibe el nombre de esa variable.

Los diccionarios estan en src/campos/<nombre>.txt y los escribe una persona leyendo el codigo:
    0xC039  el circuito                 una direccion (tambien vale dentro de ld hl,NNNN)
    ix+0x04 la espera                    un campo de IX
    rango 0xBD00 0x2C 10 canal           registros seguidos: direccion, tamano, cuantos, nombre;
                                         sus campos son los ix+ del mismo fichero ("canal 4: la espera")
    #       comentario
Un modulo usa los diccionarios que diga src/campos/modulos.txt ("son2fm: musica comun").

La herramienta no inventa: si la variable no esta en el diccionario, la instruccion se queda sin nota.
Escribe las notas C por la salida, para tools/anota.py.

Uso: campos.py <modulo> > notas
"""
import os
import re
import sys

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
CAMPOS = os.path.join(RAIZ, "src", "campos")


def diccionario(nombres):
    fijas, ix, iy, rangos = {}, {}, {}, []
    for n in nombres:
        for ln in open(os.path.join(CAMPOS, n + ".txt"), encoding="utf-8"):
            ln = ln.rstrip("\n")
            if not ln.strip() or ln.lstrip().startswith("#"):
                continue
            t = ln.split(None, 1)
            if t[0] == "rango":
                a, tam, cuantos, nombre = ln.split(None, 4)[1:5]
                rangos.append((int(a, 0), int(tam, 0), int(cuantos, 0), nombre))
            elif t[0].startswith("ix+"):
                ix[int(t[0][3:], 0)] = t[1].strip()
            elif t[0].startswith("iy+"):
                iy[int(t[0][3:], 0)] = t[1].strip()
            else:
                fijas[int(t[0], 0)] = t[1].strip()
    return fijas, ix, iy, rangos


def nombre_de(v, fijas, ix, rangos, primero=1):
    if v in fijas:
        return fijas[v]
    for a, tam, cuantos, nombre in rangos:
        if a <= v < a + tam * cuantos:
            k, campo = divmod(v - a, tam)
            if campo in ix:
                return "%s %d: %s" % (nombre, k + primero, ix[campo])
    return None


def main():
    m = sys.argv[1]
    usa = {}
    for ln in open(os.path.join(CAMPOS, "modulos.txt"), encoding="utf-8"):
        if ":" in ln and not ln.startswith("#"):
            a, b = ln.split(":", 1)
            usa[a.strip()] = b.split()
    fijas, ix, iy, rangos = diccionario(usa[m])
    primero = 1
    for ln in open(os.path.join(CAMPOS, "modulos.txt"), encoding="utf-8"):
        if ln.startswith("#primero %s " % m):
            primero = int(ln.split()[2])
    # IX apunta a un registro de los rangos? Se sigue cada "ld ix,NNNN"; "#ixsi <m> <dir> ..." lo da por
    # bueno desde esa direccion (rutinas a las que se llega con IX ya puesto en un registro)
    bases = {a + k * tam for a, tam, cuantos, _ in rangos for k in range(cuantos)}
    ixsi = set()
    for ln in open(os.path.join(CAMPOS, "modulos.txt"), encoding="utf-8"):
        if ln.startswith("#ixsi %s " % m):
            ixsi.update(int(x, 0) for x in ln.split()[2:])
    ix_ok = True
    salida = []
    for ln in open(os.path.join(RAIZ, "src", "f1_%s.asm" % m), encoding="utf-8"):
        r = re.match(r"^\t([^;\t][^;]*?)\s*;([0-9a-f]{4})(.*)$", ln.rstrip("\n"))
        if not r or r.group(1).startswith("def"):
            continue
        ins, pc = r.group(1), int(r.group(2), 16)
        if pc in ixsi:
            ix_ok = True
        y = re.match(r"ld ix,0*([0-9a-f]+)h", ins)
        if y:
            ix_ok = int(y.group(1), 16) in bases
        elif ins.startswith(("pop ix", "ex (sp),ix", "add ix,", "inc ix", "dec ix")):
            ix_ok = False                   # IX vuelve a ser lo que fuera: no se sabe
        if r.group(3).strip():
            continue
        nota = None
        x = re.search(r"\(i([xy])([+-])0*([0-9a-f]+)h\)", ins)
        if x and (x.group(1) == "y" or ix_ok):
            off = int(x.group(3), 16) * (1 if x.group(2) == "+" else -1)
            nota = (ix if x.group(1) == "x" else iy).get(off)
        if nota is None:
            for t in re.finditer(r"\b0*([0-9a-f]{3,4})h\b", ins):
                nota = nombre_de(int(t.group(1), 16), fijas, ix, rangos, primero)
                if nota:
                    break
        if nota:
            salida.append("C 0x%04X %s" % (pc, nota))
    print("\n".join(salida))
    print("%s: %d notas" % (m, len(salida)), file=sys.stderr)


if __name__ == "__main__":
    main()
