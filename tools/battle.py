#!/usr/bin/env python3
"""BATTLE de verdad: dos tools/f1run.py unidos por el cable de mando a mando, instruccion a instruccion.

El cable (sacado del protocolo de carr3b: manda8 0x447A, recibe8 0x44BD, cable_mira 0x42D2) cruza el puerto 2
de los dos MSX: patilla 6 -> 1, 7 -> 2, 8 -> 3. En registros del PSG: R#14 bit 0 = bit 2 del R#15 del otro,
bit 1 = su bit 3, bit 2 = su bit 5 (con R#15 bit 6 = 1, el puerto 2). Es el cableado mas sencillo que cumple los pasos del
protocolo (se busco por fuerza bruta entre los que mezclan lineas).

A = una partida esperando en WAITING (work/run/battle.pkl); B = otra que llega despues (battle_b.pkl, aun en el
menu del disco A: aqui se le mete el disco B cuando lo pide y se pulsa el espacio, como en work/guion.py). En la
carrera los dos conducen con el piloto de tools/gif_carrera.py. Se graba un GIF con las dos pantallas.
Uso: battle.py salida.gif cuadros_de_carrera [cada]"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from gif import carga, guarda  # noqa: E402
from foto import foto  # noqa: E402
import gif_carrera  # noqa: E402

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")


def une(m, otro):
    """Cambia la lectura de R#14 de m por lo que el otro pone en su R#15 (puerto 2)."""
    base = type(m.maq)

    def lee(self, p):
        if p & 0xFF == 0xA2 and self.psg_reg == 14 and self.psg[15] & 0x40:
            o = otro.maq.psg[15]
            return 0xF8 | ((o >> 2) & 1) | (((o >> 3) & 1) << 1) | (((o >> 5) & 1) << 2)
        return base.lee(self, p)
    m.maq.__class__ = type("MaqCable", (base,), {"lee": lee})


def main():
    a = carga(os.path.join(RAIZ, "work", "run", "battle.pkl"))
    b = carga(os.path.join(RAIZ, "work", "run", "battle_b.pkl"))
    une(a, b)
    une(b, a)
    salida, n = sys.argv[1], int(sys.argv[2])
    cada = int(sys.argv[3]) if len(sys.argv) > 3 else 4
    cambio, carrera, fotos = None, None, []
    ca, cb = a.cuadros, b.cuadros
    pasos = 0
    while True:
        a._paso()
        b._paso()
        pasos += 1
        if pasos > 400_000_000:
            raise SystemExit("demasiados pasos")
        if b.cuadros != cb:                       # un cuadro de B: el disco y el espacio
            cb = b.cuadros
            if b.ram[0xC00F] == 9 and b.disco == 2 and b.ram[0xC000] == 4 and cambio is None:
                b.disco, cambio = 3, cb
                print("B: disco 3 en el cuadro", cb, flush=True)
            b.maq.teclado[8] = 0xFE if cambio and cambio + 20 <= cb < cambio + 25 else 0xFF
            if cb % 300 == 0:
                print("B cuadro", cb, "C00F", b.ram[0xC00F], "C049", b.ram[0xC049], "| A C00F", a.ram[0xC00F],
                      "C049", a.ram[0xC049], "C0A4", a.ram[0xC0A4], flush=True)
        if a.cuadros != ca:                       # un cuadro de A: en la carrera, foto de los dos
            ca = a.cuadros
            if carrera is None and a.ram[0xC000] == 4 and a.disco == 3 and b.disco == 3 and a.ram[0xC00F] == 3 \
                    and b.ram[0xC00F] == 3:
                carrera = ca
                print("los dos en la carrera: A cuadro", ca, "B cuadro", cb, flush=True)
            if carrera is not None:
                k = ca - carrera
                a.maq.teclado[8] = gif_carrera.mando(a, k)
                b.maq.teclado[8] = gif_carrera.mando(b, k)
                if k % cada == 0:
                    from PIL import Image
                    im = Image.new("RGB", (512 + 8, 212))
                    im.paste(foto(a), (0, 0))
                    im.paste(foto(b), (256 + 8, 0))
                    fotos.append(im)
                if k >= n:
                    break
    print("A puesto", a.ram[0xC103], "B puesto", b.ram[0xC103], "imagenes", len(fotos))
    guarda(fotos, salida, cada)


if __name__ == "__main__":
    main()
