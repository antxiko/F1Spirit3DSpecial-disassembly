#!/usr/bin/env python3
"""Las musicas: el motor de sonido del juego EJECUTADO tal cual (tools/z80run.py), cuadro a cuadro.

Por cada musica (disco, motor, bloque A, numero) se cargan, como hace el cargador:
  - el cargador del disco (sectores 4-11 en 0x8000: el motor llama a su escribe_psg);
  - el motor (son1 912-927, son2fm 768-783 o son2 800-812) en 0x9000;
  - el bloque A de la tabla de lee_extra: 6 sectores en 0xB000 y los 256 primeros bytes del
    septimo en 0xBC00 (con FM); sin FM, (sector, cuantos) en 0xAA00.
Luego: entrada_inicia (0x9000), entrada_pide (0x9003) con el numero y, cada cuadro,
entrada_cuadro (0x9006). Se apunta cada escritura al PSG (0xA0/0xA1) y al OPLL (0x7C/0x7D).

La vuelta: el estado ENTERO del motor (0xBD00-0xBFFF, contadores incluidos) se repite.
El final: todos los canales parados (el estado deja de cambiar y no suena nada).

Uso: musicas.py mide            (tabla de duraciones y vueltas)
     musicas.py vgm DIR          (un .vgm por musica, para escucharlo o cotejarlo)
"""
import hashlib
import os
import struct
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from z80run import Z80, Maquina, ParadaZ80   # noqa: E402

RAIZ = os.path.join(AQUI, "..")
S = 512

# (clave, disco, motor, sector del bloque A o None, numero, nombre en, nombre es)
# Sacadas del codigo: quien llama a lee_extra y luego a entrada_pide (ver docs, Las musicas).
MOTOR = {"son1": (1, 912, 16), "son2fm": (2, 768, 16), "son2": (2, 800, 13)}
MUSICAS = [
    # disco de apertura (son1; lee_extra de carg1: 2 = 928, 3 = 935, 5 = 942)
    ("d1_titulo", 1, "son1", 928, 0x03),
    ("d1_intro_a", 1, "son1", 935, 0x85),
    ("d1_intro_b", 1, "son1", 935, 0x86),
    ("d1_demo_carrera", 1, "son1", 942, 0x08),
    ("d1_demo_tabla", 1, "son1", 942, 0x06),
    # Game Disk A y B (son2fm; lee_extra de carg2)
    ("titulo", 2, "son2fm", 784, 0x03),
    ("menus", 2, "son2fm", 791, 0x04),
    ("carrera_1", 3, "son2fm", 880, 0x08),
    ("carrera_2", 3, "son2fm", 887, 0x09),
    ("carrera_3", 3, "son2fm", 894, 0x0A),
    ("carrera_4", 3, "son2fm", 901, 0x0B),
    ("tabla", 3, "son2fm", 908, 0x06),
    ("boxes", 3, "son2fm", 922, 0x05),
    ("res_7", 3, "son2fm", 915, 0x07),
    ("res_c", 3, "son2fm", 915, 0x0C),
    ("res_d", 3, "son2fm", 915, 0x0D),
    ("res_e", 3, "son2fm", 915, 0x0E),
    ("res11_7", 3, "son2fm", 934, 0x07),
    ("res11_c", 3, "son2fm", 934, 0x0C),
    ("res11_d", 3, "son2fm", 934, 0x0D),
    ("res11_e", 3, "son2fm", 934, 0x0E),
    # sin MSX-MUSIC (son2; extra_psg de carg2: (sector, cuantos) en 0xAA00)
    ("psg_titulo", 2, "son2", (813, 4), 0x03),
    ("psg_menus", 2, "son2", (817, 9), 0x04),
    ("psg_carrera_1", 3, "son2", None, 0x08),
    ("psg_carrera_2", 3, "son2", None, 0x09),
    ("psg_carrera_3", 3, "son2", None, 0x0A),
    ("psg_carrera_4", 3, "son2", None, 0x0B),
    ("psg_tabla", 3, "son2", (1173, 4), 0x06),
    ("psg_boxes", 3, "son2", None, 0x05),
    ("psg_res_7", 3, "son2", (929, 5), 0x07),
    ("psg_res_c", 3, "son2", (929, 5), 0x0C),
    ("psg_res_d", 3, "son2", (1168, 6), 0x0D),
    ("psg_res_e", 3, "son2", (1168, 6), 0x0E),
    ("fm_pausa", 3, "son2fm", None, 0x02),
]


def discos():
    return {n: open(os.path.join(RAIZ, "disk", "disco%d.dsk" % n), "rb").read() for n in (1, 2, 3)}


class Puertos(Maquina):
    def __init__(self, z):
        super().__init__()
        self.z = z
        self.log = []          # (cuadro, chip, registro, valor)
        self.cuadro = 0
        self.opll_reg = 0

    def escribe(self, p, v):
        p &= 0xFF
        if p == 0xA1:
            self.log.append((self.cuadro, "psg", self.psg_reg, v))
        elif p == 0x7C:
            self.opll_reg = v
        elif p == 0x7D:
            self.log.append((self.cuadro, "opll", self.opll_reg, v))
        super().escribe(p, v)


class Motor(Z80):
    def __init__(self):
        super().__init__()
        self.maq = Puertos(self)
        self.vdp = self.maq.vdp

    def _una(self):
        if self.pc == 0x0024:          # ENASLT: la ranura no cambia nada aqui
            self.pc = self._leer16(self.sp)
            self.sp = (self.sp + 2) & 0xFFFF
            return
        if self.pc < 0x4000:
            raise ParadaZ80("BIOS 0x%04X sin atrapar" % self.pc)
        super()._una()


def prepara(D, disco, motor, bloque, numero):
    z = Motor()
    dk, s, n = MOTOR[motor]
    carg = 1 if dk == 1 else 2
    z.carga(D[carg][4 * S:12 * S], 0x8000)
    z.carga(D[dk][s * S:(s + n) * S], 0x9000)
    if isinstance(bloque, tuple):
        z.carga(D[disco][bloque[0] * S:(bloque[0] + bloque[1]) * S], 0xAA00)
    elif bloque:
        z.carga(D[disco][bloque * S:(bloque + 6) * S], 0xB000)
        z.carga(D[disco][(bloque + 6) * S:(bloque + 6) * S + 256], 0xBC00)
    z.mem[0xC062] = 1               # FM interno: sin abrir ranura
    z.sp = 0xD800
    z.corre(0x9000)
    z.a = numero
    z.corre(0x9003)
    return z


def estado(z):
    return hashlib.sha1(bytes(z.mem[0xBD00:0xC000]) + bytes(z.mem[0xC091:0xC099])).hexdigest()


def mide(D, disco, motor, bloque, numero, tope=60 * 60 * 12):
    z = prepara(D, disco, motor, bloque, numero)
    visto = {}
    for c in range(tope):
        z.maq.cuadro = c
        z.corre(0x9006)
        h = estado(z)
        if h in visto:
            return z, visto[h], c - visto[h]
        visto[h] = c
    return z, None, None


GRABAR = ["titulo", "menus", "carrera_1", "carrera_2", "carrera_3", "carrera_4", "tabla", "boxes",
          "res_7", "res_c", "res11_d", "res11_e",
          "psg_titulo", "psg_menus", "psg_tabla", "psg_res_7", "psg_res_c", "psg_res_d", "psg_res_e"]
TOPE = 60 * 150       # 2,5 minutos como mucho


def lista(D, fichero):
    """Lo que graba tools/omsx_musica.tcl: clave disco sector cuantos destino numero cuadros.
    Con vuelta: la entrada, una vuelta y 3 s; sin vuelta (la musica se acaba): hasta el final y 1 s."""
    with open(fichero, "w") as f:
        for clave, disco, motor, bloque, numero in MUSICAS:
            if clave not in GRABAR:
                continue
            z, ini, vuelta = mide(D, disco, motor, bloque, numero)
            if ini is None:
                cuadros = TOPE
            elif vuelta <= 1 or vuelta in (256, 512) and ini > 200:
                cuadros = ini + 60          # acabada: el estado queda quieto (o solo cuenta)
            else:
                cuadros = min(ini + vuelta + 180, TOPE)
            if isinstance(bloque, tuple):
                sec, n, dest = bloque[0], bloque[1], "AA00"
            elif bloque:
                sec, n, dest = bloque, 7, "B000"
            else:
                sec, n, dest = 0, 0, "-"
            f.write("%s %d %d %d %s %d %d\n" % (clave, disco, sec, n, dest, numero, cuadros))
            print(clave, ini, vuelta, cuadros)


def main():
    D = discos()
    if sys.argv[1:2] == ["lista"]:
        lista(D, sys.argv[2])
        return
    if sys.argv[1:2] == ["mide"]:
        for clave, disco, motor, bloque, numero in MUSICAS:
            if sys.argv[2:] and not any(clave.startswith(x) for x in sys.argv[2:]):
                continue
            try:
                z, ini, vuelta = mide(D, disco, motor, bloque, numero)
                n = len(z.maq.log)
                notas = sum(1 for _, ch, r, v in z.maq.log if ch == "opll" and 0x20 <= r <= 0x28 and v & 0x10)
                print("%-16s d%d %-6s %10s %02X  empieza la vuelta en %5s, dura %5s cuadros, %6d escrituras, %5d notas FM"
                      % (clave, disco, motor, str(bloque), numero, ini, vuelta, n, notas))
            except ParadaZ80 as e:
                print("%-16s PARADA %s" % (clave, e))


if __name__ == "__main__":
    main()
