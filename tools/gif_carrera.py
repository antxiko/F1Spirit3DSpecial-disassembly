#!/usr/bin/env python3
"""GIF de una carrera jugada desde la parrilla (una partida de work/run/parrilla_NN.pkl): el semaforo y la
salida, y luego el coche conducido por un piloto automatico hecho con las variables del juego:
  - acelera con el espacio (fila 8 bit 0) siempre;
  - sube de marcha (arriba, fila 8 bit 5) con las revoluciones (0xC11B) altas y la marcha (0xC11E) < 4;
  - gira (derecha bit 7, izquierda bit 4) hacia un carril que se adelanta a la curva: objetivo =
    -curva (0xC41C) x GAN + CARRIL, con el lado del coche en 0xC403.
Uso: gif_carrera.py parrilla.pkl salida.gif cuadros [cada]"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from gif import carga, guarda  # noqa: E402
from foto import foto  # noqa: E402

GAN, CARRIL, SUBE = 800, 0, 0x30


def s16(m, a):
    v = m.ram[a] | m.ram[a + 1] << 8
    return v - 65536 if v & 0x8000 else v


def s8(v):
    return v - 256 if v & 0x80 else v


def mando(m, c):
    t = 0xFE
    lado, curva = s16(m, 0xC403), s8(m.ram[0xC41C])
    objetivo = -curva * GAN + CARRIL
    if lado < objetivo - 3000:
        t &= 0x7F
    elif lado > objetivo + 3000:
        t &= 0xEF
    if m.ram[0xC11B] >= SUBE and m.ram[0xC11E] < 4 and c % 8 < 3:
        t &= 0xDF
    return t


def main():
    m = carga(sys.argv[1])
    n = int(sys.argv[3])
    cada = int(sys.argv[4]) if len(sys.argv) > 4 else 4
    fotos = []
    for c in range(n):
        if c % cada == 0:
            fotos.append(foto(m))
        m.maq.teclado[8] = mando(m, c)
        m.cuadro(1)
    print("velocidad", m.ram[0xC115], "marcha", m.ram[0xC11E], "puesto", m.ram[0xC103])
    guarda(fotos, sys.argv[2], cada)


if __name__ == "__main__":
    main()
