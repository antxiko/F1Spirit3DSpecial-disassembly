#!/usr/bin/env python3
"""GIF de lo que va tras una carrera del Gran Premio (res3): desde que se lee el modulo (disco 3, sector 960)
hasta 5 segundos despues de la tabla de resultados (paso 4 de 0xC056), hasta que pide el disco A (paso 7)
o hasta TOPE cuadros. Antes se ponen a mano las casillas de
POKES (direccion=valor, hex): por ejemplo C420=02 acaba la carrera (el atajo de work/sigue.py) y C103=01 deja
al jugador primero, para que res3 elija la escena del ganador (rs_primero, 0x0875).
Con DESDE (un paso de 0xC056) se graba solo desde ese paso, y las casillas de MANTEN (direccion=valor) se
vuelven a poner en cada cuadro hasta llegar a el (C140=00: el jugador primero de la clasificacion, para la
escena del campeon, rs_campeon 0x08DB).
Uso: gif_resultados.py partida.pkl salida.gif "C420=02 C103=01" [tope] [cada] [DESDE] ["MANTEN"]"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from gif import carga, guarda  # noqa: E402
from foto import foto  # noqa: E402


def main():
    m = carga(sys.argv[1])
    pokes = [(int(a, 16), int(v, 16)) for a, v in (p.split("=") for p in sys.argv[3].split())]
    tope = int(sys.argv[4]) if len(sys.argv) > 4 else 6000
    cada = int(sys.argv[5]) if len(sys.argv) > 5 else 4
    desde = int(sys.argv[6]) if len(sys.argv) > 6 else 0
    manten = [(int(a, 16), int(v, 16)) for a, v in (p.split("=") for p in sys.argv[7].split())] if len(sys.argv) > 7 else []
    for a, v in pokes:
        m._escribir(a, v)
    n0 = len(m.lecturas)
    c = 0
    while not any(l[1] == 960 for l in m.lecturas[n0:]):       # hasta leer res3
        for a, v in pokes[1:] + manten:  # el puesto (y lo de MANTEN) se mantiene hasta que res3 lo mira
            m._escribir(a, v)
        m.cuadro(1)
        c += 1
        if c > 3000:
            raise SystemExit("no llega a res3")
    for a, v in pokes[1:]:
        m._escribir(a, v)
    while desde and m.ram[0xC056] < desde:                     # hasta el paso DESDE
        for a, v in manten:
            m._escribir(a, v)
        m.maq.teclado[8] = 0xFE if c % 60 < 5 else 0xFF         # la tabla espera PUSH SPACE (res3 0x2403)
        m.cuadro(1)
        c += 1
        if c > 20000:
            raise SystemExit("no llega al paso %d" % desde)
    m.maq.teclado[8] = 0xFF
    fotos = []
    en_tabla = None
    for i in range(tope):
        if i % cada == 0:
            fotos.append(foto(m))
        m.cuadro(1)
        if m.ram[0xC056] >= 7:
            break
        if m.ram[0xC056] >= 4 and en_tabla is None and not desde:     # la tabla de resultados: 5 s mas
            en_tabla = i
        if en_tabla is not None and i - en_tabla >= 300:
            break
    print("cuadros", i + 1, "imagenes", len(fotos), "C056", m.ram[0xC056], "C140", m.ram[0xC140])
    guarda(fotos, sys.argv[2], cada)


if __name__ == "__main__":
    main()
