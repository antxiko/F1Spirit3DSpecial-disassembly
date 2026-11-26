#!/usr/bin/env python3
"""Pasa las notas de un modulo a otro donde el codigo es el MISMO: cada rutina con nombre
del origen (de su L a la siguiente L) se busca en el destino como secuencia de instrucciones
iguales, con las direcciones de dentro de cada modulo igualadas (etiquetas y numeros que caen
en el modulo). Solo se pasa si la secuencia sale UNA vez en el destino y la rutina tiene
al menos `minimo` instrucciones. Las direcciones del origen citadas en el texto (0x8xxx) se
cambian por las del destino cuando son el principio de una rutina trasladada; las que no, se
avisan para mirarlas a mano.

No pisa nada: lo que ya tenga nota en el destino se deja. Escribe las notas nuevas por la
salida, para pasarlas por tools/anota.py <destino>.

Uso: traslada.py <origen> <destino> [minimo=4] > notas
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from modulos import MODULOS, SECTOR   # noqa: E402

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")


INSTRUCCIONES_CRUDAS = {}


def operandos(ins, dir_et, org, fin):
    """Las direcciones de dentro del modulo que cita una instruccion (numeros o etiquetas), en orden."""
    r = []
    for t in re.finditer(r"\b0*([0-9a-f]{1,5})h\b|\b([A-Za-z_]\w*)\b", ins):
        if t.group(1):
            v = int(t.group(1), 16)
        elif t.group(2) in dir_et:
            v = dir_et[t.group(2)]
        else:
            continue
        if org <= v < fin:
            r.append(v)
    return r


def instrucciones(m):
    org = MODULOS[m][3]
    fin = org + MODULOS[m][2] * SECTOR
    lineas = open(os.path.join(RAIZ, "src", "f1_%s.asm" % m), encoding="utf-8").read().splitlines()
    etiquetas = {re.match(r"^([A-Za-z_]\w*):", ln).group(1) for ln in lineas if re.match(r"^[A-Za-z_]\w*:", ln)}
    r = []
    dir_et, pend = {}, []          # cada etiqueta con su direccion (la de la primera linea que la sigue)
    for ln in lineas:
        e = re.match(r"^([A-Za-z_]\w*):", ln)
        if e:
            pend.append(e.group(1))
            continue
        d = re.search(r";\s*([0-9a-f]{4})\b", ln)
        if d and pend:
            for n in pend:
                dir_et[n] = int(d.group(1), 16)
            pend = []
    INSTRUCCIONES_CRUDAS[m] = {}
    for ln in lineas:
        x = re.match(r"^\t([^;\t][^;]*?)\s*;([0-9a-f]{4})", ln)
        if not x or x.group(1).startswith("def"):
            continue
        ins = x.group(1)
        INSTRUCCIONES_CRUDAS[m][int(x.group(2), 16)] = operandos(ins, dir_et, org, fin)
        ins = re.sub(r"\b[A-Za-z_]\w*\b", lambda t: "@" if t.group(0) in etiquetas else t.group(0), ins)

        def num(t):
            v = int(t.group(1), 16)
            return "@" if org <= v < fin else t.group(0)
        ins = re.sub(r"\b0*([0-9a-f]{1,5})h\b", num, ins)
        r.append((int(x.group(2), 16), ins))
    return r


def notas(m):
    p = os.path.join(RAIZ, "src", m + ".notes")
    L, C = {}, {}
    if os.path.exists(p):
        for ln in open(p, encoding="utf-8"):
            if ln.startswith("# --- explica.py:"):
                break
            t = ln.rstrip("\n").split(None, 2)
            if len(t) >= 2 and t[0] in ("L", "C"):
                (L if t[0] == "L" else C)[int(t[1], 0)] = t[2] if len(t) > 2 else ""
    return L, C


def main():
    src, dst = sys.argv[1], sys.argv[2]
    minimo = int(sys.argv[3]) if len(sys.argv) > 3 else 4
    a, b = instrucciones(src), instrucciones(dst)
    sa = [i for _, i in a]
    sb = [i for _, i in b]
    pos_a = {x: k for k, (x, _) in enumerate(a)}
    La, Ca = notas(src)
    Lb, Cb = notas(dst)
    starts = sorted(x for x in La if x in pos_a)
    mapa, salida = {}, []
    if "--alinea" in sys.argv:
        # alineado de las dos listas enteras (difflib): solo cuentan las instrucciones de los
        # tramos iguales, y una rutina se nombra si al menos el 70 % de las suyas lo son
        import difflib
        par = {}
        for blq in difflib.SequenceMatcher(None, sa, sb, autojunk=False).get_matching_blocks():
            if blq.size >= 3:
                for j in range(blq.size):
                    par[blq.a + j] = blq.b + j
        for n, x in enumerate(starts):
            i0 = pos_a[x]
            i1 = pos_a[starts[n + 1]] if n + 1 < len(starts) else len(a)
            iguales = [i for i in range(i0, i1) if i in par]
            if i0 not in par or len(iguales) * 10 < (i1 - i0) * 7:
                continue
            for i in iguales:
                mapa[a[i][0]] = b[par[i]][0]
        starts = []
    for n, x in enumerate(starts):
        i0 = pos_a[x]
        i1 = pos_a[starts[n + 1]] if n + 1 < len(starts) else len(a)
        seq = sa[i0:i1]
        if len(seq) < minimo:
            continue
        hits = [k for k in range(len(sb) - len(seq) + 1) if sb[k:k + len(seq)] == seq]
        if len(hits) != 1:
            continue
        k = hits[0]
        for j in range(i1 - i0):
            mapa[a[i0 + j][0]] = b[k + j][0]
    ops = {}
    for x, y in mapa.items():
        oa, ob = INSTRUCCIONES_CRUDAS[src].get(x, []), INSTRUCCIONES_CRUDAS[dst].get(y, [])
        if len(oa) == len(ob):
            for u, w in zip(oa, ob):
                ops.setdefault(u, set()).add(w)
    ops = {u: w.pop() for u, w in ops.items() if len(w) == 1}
    usados = {v.split()[0] for v in Lb.values()}

    def cambia(texto):
        def f(t):
            v = int(t.group(1), 16)
            if v in mapa:
                return "0x%04X" % mapa[v]
            if v in ops:
                return "0x%04X" % ops[v]
            # una tabla leida por puntero calculado: los mismos 12 bytes, UNA sola vez en el destino
            from modulos import bytes_de
            ba, bb = bytes_de(src), bytes_de(dst)
            oa, ob = MODULOS[src][3], MODULOS[dst][3]
            if oa <= v < oa + len(ba) - 12:
                trozo = ba[v - oa:v - oa + 12]
                k = bb.find(trozo)
                if k >= 0 and bb.find(trozo, k + 1) < 0 and len(set(trozo)) > 2:
                    return "0x%04X" % (ob + k)
            org = MODULOS[src][3]
            if org <= v < org + MODULOS[src][2] * SECTOR:
                print("AVISO %s: 0x%04X sin pareja en %s" % (dst, v, texto[:60]), file=sys.stderr)
            return t.group(0)
        return re.sub(r"0x([0-9A-Fa-f]{4})\b", f, texto)

    nl = nc = 0
    for x in sorted(mapa):
        y = mapa[x]
        if x in La and y not in Lb:
            nombre = La[x].split()[0]
            if nombre in usados:
                print("AVISO %s: el nombre %s ya esta en 0x%04X" % (dst, nombre, y), file=sys.stderr)
            else:
                salida.append("L 0x%04X %s" % (y, cambia(La[x])))
                usados.add(nombre)
                nl += 1
        if x in Ca and y not in Cb:
            salida.append("C 0x%04X %s" % (y, cambia(Ca[x])))
            nc += 1
    print("\n".join(salida))
    print("%s -> %s: %d instrucciones emparejadas, %d nombres y %d comentarios nuevos"
          % (src, dst, len(mapa), nl, nc), file=sys.stderr)


if __name__ == "__main__":
    main()
