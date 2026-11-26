#!/usr/bin/env python3
"""Lo EJECUTADO contra lo trazado: junta las pasadas de f1run con registro (work/vivo/*.json,
VIVO=... en work/guion.py, work/sigue.py y work/vivo_d1.py) y lo reparte por modulo.

  - instrucciones ejecutadas que el trazado estatico no tiene por codigo (faltan entradas);
  - cada tabla del despachador (call 0x807E / 0x8075): entradas que lee el trazado y el
    indice mas alto que se ha usado de verdad.

Uso: vivo.py informe            (tras tools/cruce.py)
     vivo.py escribe            deja src/<m>.vivo: las entradas medidas (una por tramo ejecutado
                                que el trazado no alcanzaba) y !codigo con todo lo ejecutado
                                (z80trace no deja que una tabla pase por encima)
"""
import glob
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from modulos import MODULOS, SECTOR   # noqa: E402

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")


def junta():
    vivo, tablas = set(), {}
    for f in glob.glob(os.path.join(RAIZ, "work", "vivo", "*.json")):
        d = json.load(open(f))
        vivo |= {tuple(x) for x in d["vivo"]}
        for dk, pos, idx in d["tablas"]:
            tablas.setdefault((dk, pos), set()).update(idx)
    return vivo, tablas


def de_modulo(m, conjunto):
    """{direccion: valor} de las posiciones del disco que caen en el modulo m."""
    dk, s, n, org, mundo, g, _ = MODULOS[m]
    a, b = s * SECTOR, (s + n) * SECTOR
    if isinstance(conjunto, dict):
        return {org + pos - a: v for (d, pos), v in conjunto.items() if d == dk and a <= pos < b}
    return {org + pos - a for (d, pos) in conjunto if d == dk and a <= pos < b}


def codigo(t):
    c = set()
    for k, x, y in t["blocks"]:
        if k == "c":
            c.update(range(x, y + 1))
    return c


def main():
    vivo, tablas = junta()
    escribe = sys.argv[1:] == ["escribe"]
    for m in MODULOS:
        t = json.load(open(os.path.join(RAIZ, "work", m + ".trace.json")))
        ej = de_modulo(m, vivo)
        tv = de_modulo(m, tablas)
        cod = codigo(t)
        falta = sorted(a for a in ej if a not in cod)
        # tramos: una entrada por instruccion ejecutada cuyo anterior byte no es codigo ejecutado
        # una semilla por tramo: la instruccion ejecutada que falta y cuyo byte anterior no es de otra que falta
        import z80trace
        tr = z80trace.Tracer(open(os.path.join(RAIZ, "work", m + ".bin"), "rb").read(), MODULOS[m][3])
        tapado = set()
        for a in falta:
            tapado.update(range(a, a + tr._ilen_bruto(a)))
        semillas = [a for a in falta if a - 1 not in tapado]
        print("%-7s ejecutadas %5d, fuera del trazado %4d (%d tramos)" % (m, len(ej), len(falta), len(semillas)))
        lineas = []
        previo = os.path.join(RAIZ, "src", m + ".vivo")   # las de antes se quedan (ya no "faltan")
        if os.path.exists(previo):
            for ln in open(previo):
                if ln.startswith("0x"):
                    semillas.append(int(ln.split()[0], 0))
        semillas = sorted(set(semillas))
        for a in semillas:
            print("    falta 0x%04X" % a)
            lineas.append("0x%04X   # ejecutado en f1run" % a)
        for pc, dests in t["tablas"]:
            ini = pc + 3
            usados = tv.get(ini)
            n_vivo = max(usados) + 1 if usados else 0
            marca = "  <-- CORTA: SE USA MAS" if n_vivo > len(dests) else ""
            print("    tabla 0x%04X: trazado %2d entradas, usado hasta el indice %s%s" % (
                ini, len(dests), max(usados) if usados else "-", marca))
        sin_traza = sorted(set(tv) - {pc + 3 for pc, _ in t["tablas"]})
        for ini in sin_traza:
            print("    tabla 0x%04X usada en f1run y NO trazada (indices %s)" % (ini, sorted(tv[ini])))
        orden = sorted(ej)
        for i in range(0, len(orden), 12):
            lineas.append("!codigo " + " ".join("0x%04X" % a for a in orden[i:i + 12]))
        if escribe:
            open(os.path.join(RAIZ, "src", m + ".vivo"), "w").write(
                "# GENERADO por tools/vivo.py escribe con las pasadas de work/vivo (no tocar a mano)\n"
                + "".join(x + "\n" for x in lineas))


if __name__ == "__main__":
    main()
