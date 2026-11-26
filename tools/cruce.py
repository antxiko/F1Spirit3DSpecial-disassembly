#!/usr/bin/env python3
"""Trazado cruzado: cada modulo llama a los otros por direccion absoluta.

Traza cada modulo de tools/modulos.py con z80trace (entradas de src/comun.entries +
src/<m>.entries + las que le dan los otros), mira sus llamadas y saltos fuera de el
y, si caen dentro de otro modulo que este EN MEMORIA A LA VEZ, las apunta como
entradas de ese otro (work/<m>.todas.entries). Repite hasta que no sale ninguna nueva.

Dos modulos se ven si son del mismo mundo (cargador del disco 1 o del disco 2) y el
destino es fijo (grupo None: cargador y musica) o del mismo grupo. Los saltos de un modulo a otro de distinto grupo solo cuentan si estan en
ASIGNADAS (el banco o la carga estan comprobados en el codigo). Los destinos que no
caen en ningun modulo visible se listan al final: son los que faltan por situar.

Uso: cruce.py            (deja work/<m>.trace.json y work/<m>.blocks de cada modulo)
"""
import json
import os
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from modulos import MODULOS   # noqa: E402

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
os.chdir(RAIZ)

# modulo destino -> {(modulo que llama, direccion de la llamada)}: comprobado en el codigo
ASIGNADAS = {
    # la primera pantalla: C000=0, subtabla 0x8B32 / 0x8C27 (0 lee los sectores 2-3, 1 jp 0x4000 cada cuadro);
    # medido en work/vivo (bytes 1024-2047 del disco 1 y del 2 ejecutados)
    "pre1": {("carg1", 0x8B43)},
    "pre2": {("carg2", 0x8C38)},
    # carg1: titulo = subtabla 0x8E54 (C000=1: 0 lee 1424x3, 1 call 0x0200 cada cuadro)
    "tit1": {("carg1", 0x8E60)},
    # carg1 tabla 0x8AC0 (C001 con C000=4): 1 = 0x8AED corre la introduccion hasta C018=0,
    # 3 = 0x8B18 corre la demostracion (leida por 2 = 0x8B01); medido en work/vivo/d1.json
    "intro1": {("carg1", 0x8AED)},
    "demo1a": {("carg1", 0x8B18)},
    # carg2: titulo = subtabla 0x8F7B; tabla 0x8BAC (C001 con C000=4): 1 = 0x8BD9 los menus
    # (C001=1 en todas las pasadas de menus) y 3 = 0x8C07 la carrera (C001=3 con 0x0200 = disco 3 sector 24)
    "tit2": {("carg2", 0x8F87)},
    "juego2": {("carg2", 0x8BD9)},
    "carr3a": {("carg2", 0x8C07)},
}


def duenos_de(m, desde, a):
    """Los modulos donde cae el destino `a` de la llamada de `m` en `desde`: los que
    estan en memoria con `m` (fijos o de su grupo) o los comprobados en ASIGNADAS."""
    g, mundo = MODULOS[m][5], MODULOS[m][4]
    asignados = [m2 for m2, s2 in ASIGNADAS.items() if (m, desde) in s2]
    r = []
    for m2, (dk2, s2, n2, org2, mundo2, g2, _) in MODULOS.items():
        if m2 == m or mundo2 != mundo or not org2 <= a < org2 + n2 * 512:
            continue
        if asignados and m2 not in asignados:
            continue      # la llamada tiene dueno comprobado: solo va a el
        if (g2 is not None and g != g2) and (m, desde) not in ASIGNADAS.get(m2, ()):
            continue
        r.append(m2)
    return r


def lee_entradas(p):
    s = set()
    if os.path.exists(p):
        for ln in open(p):
            ln = ln.split("#")[0].strip()
            if ln and not ln.startswith("!"):
                s.add(int(ln.split()[0], 0))
    return s


def traza(m, extra):
    org, mundo = MODULOS[m][3], MODULOS[m][4]
    ent = "work/%s.todas.entries" % m
    with open(ent, "w") as f:
        f.write(open("src/comun%d.entries" % mundo).read() + "\n")
        if os.path.exists("src/%s.entries" % m):
            f.write(open("src/%s.entries" % m).read() + "\n")
        if os.path.exists("src/%s.vivo" % m):      # lo medido en f1run (tools/vivo.py escribe)
            f.write(open("src/%s.vivo" % m).read() + "\n")
        for a in sorted(extra):
            f.write("0x%04X   # cruce\n" % a)
    subprocess.run([sys.executable, "tools/z80trace.py", "work/%s.bin" % m, hex(org), ent, "work/" + m,
                    "src/%s.nocode" % m], check=True, stdout=subprocess.DEVNULL)
    return json.load(open("work/%s.trace.json" % m))["externos"]


def main():
    subprocess.run([sys.executable, "tools/modulos.py", "corta"], check=True)
    extra = {m: set() for m in MODULOS}
    vuelta = 0
    while True:
        vuelta += 1
        nuevos = 0
        externos = {m: traza(m, extra[m]) for m in MODULOS}
        sinsitio = {}
        for m, ex in externos.items():
            for desde, a in ex:
                hecho = False
                for m2 in duenos_de(m, desde, a):
                    hecho = True
                    if a not in extra[m2]:
                        extra[m2].add(a)
                        nuevos += 1
                if not hecho and a >= 0x0100:
                    sinsitio.setdefault(a, []).append("%s@%04X" % (m, desde))
        print("vuelta %d: %d entradas nuevas" % (vuelta, nuevos))
        if not nuevos:
            break
    tot_c = tot = 0
    for m in MODULOS:
        r = json.load(open("work/%s.trace.json" % m))["report"]
        tot_c += r["code_bytes"]
        tot += r["code_bytes"] + r["data_bytes"]
        print("%-4s codigo %5d de %5d (%5.1f %%), ciegos %d" % (m, r["code_bytes"], r["code_bytes"] + r["data_bytes"],
                                                             100 * r["coverage"], r["blind_jumps"]))
    print("total codigo %d de %d" % (tot_c, tot))
    subprocess.run([sys.executable, "tools/externos.py"], check=True)
    print("destinos sin modulo:")
    for a in sorted(sinsitio):
        print("  %04X <- %s" % (a, " ".join(sinsitio[a][:6])))


if __name__ == "__main__":
    main()
