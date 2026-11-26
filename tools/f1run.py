#!/usr/bin/env python3
"""F-1 Spirit 3D Special ejecutado desde el arranque, para saber QUE lee de los discos.

La maquina (la que se monta aqui, no una concreta): slot 0 la BIOS (atrapada por su
direccion, tools/msx2run.py), slot 3 la RAM de 64 KB, ningun slot expandido. El puerto
0xA8 y ENASLT eligen el slot de cada pagina. Con la RAM en la pagina 0, la interrupcion
va a 0x0038 de la RAM (el cargador pone alli la suya); con la BIOS, a los ganchos
H.KEYI (0xFD9A) y H.TIMI (0xFD9F) como hace la BIOS.

El disco: BDOS (0xF37D) 0x1A pone el DTA (DE) y 0x2F lee H sectores desde el DE al DTA;
PHYDIO (0x0144) lee B sectores desde DE a HL (carry a 0 si la escritura no se pide).
Cada lectura se apunta en self.lecturas como (disco, sector, cuantos, destino, pc del
que llama). El disquete metido es self.disco (1-3); cambiarlo es cosa del guion.

Uso: m = F1(); m.arranca(); m.cuadro(600); print(m.lecturas)
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from msx2run import Msx, ParadaZ80   # noqa: E402

RAIZ = os.path.join(AQUI, "..")
SECTOR = 512
RAM, BIOS = 3, 0
BDOS = 0xF37D
# Con la RAM en la pagina 0 (MSX-DOS) quedan ahi los saltos de RDSLT, WRSLT, CALSLT y ENASLT
DOS_ENTRADAS = (0x000C, 0x0014, 0x001C, 0x0024)


def discos():
    return {n: open(os.path.join(RAIZ, "disk", "disco%d.dsk" % n), "rb").read() for n in (1, 2, 3)}


class F1(Msx):
    REGS = ("a", "f", "b", "c", "d", "e", "h", "l", "ix", "iy", "af_", "bc_", "de_", "hl_")
    POR_CUADRO = 8000
    # Bytes de la ROM de la BIOS que se leen con RDSLT: los puertos del VDP (0x0006/7),
    # 0x002B (frecuencia e idioma: 0x11, japones a 60 Hz) y 0x002D (version: 0 MSX1,
    # 1 MSX2, 2 MSX2+). Un MSX2 por defecto; el guion puede cambiarlo.
    BIOS_BYTES = {0x0006: 0x98, 0x0007: 0x98, 0x002B: 0x11, 0x002C: 0x00, 0x002D: 1}

    def __init__(self, disco=1):
        self.D = discos()
        self.disco = disco
        self.ram = bytearray(0x10000)
        self.slot = [RAM, RAM, RAM, RAM]        # el entorno de MSX-DOS: openMSX da A8=FF en cada lectura
        self.lecturas = []
        self.bdos_otros = []
        self.escrituras = []
        self.dueno = {}
        self.vivo = set() if os.environ.get("VIVO") else None
        self.tablas_vivas = {}
        self.iff = 0
        self.esperando = False
        self.reloj = 0
        self.cuadros = 0
        self.dta = 0x0080
        self.rdslt = []
        self.calslt = []
        super().__init__(bytes(0x8000), msx2=True)
        self.tolera_bios = True
        self.maq.escribe = self._puerto_escribe
        self.maq.lee = self._puerto_lee
        self._vista_todo()
        for a in range(0xFCC1, 0xFCC5):
            self._escribir(a, 0)
        for a in range(0xF341, 0xF345):
            self._escribir(a, RAM)
        for a in (0xFD9A, 0xFD9F):
            self._escribir(a, 0xC9)
        self._escribir(0xF342, RAM)

    # ----------------------------------------------------------- memoria
    def pon_banco(self, ventana, banco):
        pass

    def _vista(self, pag):
        a = pag * 0x4000
        if self.slot[pag] == RAM:
            self.mem[a:a + 0x4000] = self.ram[a:a + 0x4000]
        else:
            self.mem[a:a + 0x4000] = bytes(0x4000)
            if pag == 0:
                self.mem[0x0006] = self.mem[0x0007] = 0x98
                self.mem[0x002B] = 0x11

    def _vista_todo(self):
        for p in range(4):
            self._vista(p)

    def _escribir(self, d, v):
        d &= 0xFFFF
        if self.slot[d >> 14] == RAM:
            self.ram[d] = v & 0xFF
            self.mem[d] = v & 0xFF

    def _puerto_escribe(self, p, v):
        p &= 0xFF
        if p == 0xA8:
            self.slot = [(v >> (2 * i)) & 3 for i in range(4)]
            self._vista_todo()
            return
        type(self.maq).escribe(self.maq, p, v)

    def _puerto_lee(self, p):
        p &= 0xFF
        if p == 0xA8:
            return sum(s << (2 * i) for i, s in enumerate(self.slot))
        return type(self.maq).lee(self.maq, p)

    # ----------------------------------------------------------- disco
    def _lee(self, sector, n, dest, pc):
        d = self.D[self.disco]
        datos = d[sector * SECTOR:(sector + n) * SECTOR]
        for i, x in enumerate(datos):
            self._escribir(dest + i, x)
        self.lecturas.append((self.disco, sector, n, dest, pc))
        if dest % SECTOR == 0:      # de que disco y sector sale cada bloque de 512 bytes (para vivo)
            for i in range(n):
                self.dueno[((dest >> 9) + i) & 127] = (self.disco, sector + i)

    def _graba(self, sector, n, origen, pc):
        """Escribe en la copia en memoria del disco metido (los .dsk no se tocan) y lo apunta."""
        d = bytearray(self.D[self.disco])
        datos = bytes(self.mem[(origen + i) & 0xFFFF] for i in range(n * SECTOR))
        d[sector * SECTOR:(sector + n) * SECTOR] = datos
        self.D[self.disco] = bytes(d)
        if not hasattr(self, "escrituras"):          # pickles de antes de la 0x30
            self.escrituras = []
        self.escrituras.append((self.disco, sector, n, origen, pc))

    def bios(self, pc):
        if pc == 0x0024:                                  # ENASLT
            self.iff = 0
            pag = (self.h >> 6) & 3
            self.slot[pag] = self.a & 3
            self._vista(pag)
            return
        if pc == 0x000C and self.a & 3 == BIOS:          # RDSLT de la BIOS
            self.rdslt.append(self.hl)
            self.a = self.BIOS_BYTES.get(self.hl, 0)
            return
        if pc == 0x001C:                                  # CALSLT: IX en el slot de IY alto
            self.calslt.append((self.iy >> 8, self.ix))
            if self.ix < 0x4000:
                self.bios(self.ix)
            return
        if pc == 0x0144:                                  # PHYDIO
            self._lee(self.de, self.b, self.hl, self._leer16(self.sp))
            self.f &= ~1
            return
        Msx.bios(self, pc)

    def bdos(self):
        c = self.c
        if c == 0x1A:
            self.dta = self.de
        elif c == 0x2F:
            self._lee(self.de, self.h, self.dta, self._leer16(self.sp))
            self.a = 0
        elif c == 0x30:                                   # escritura absoluta: DE sector, H cuantos, desde el DTA
            self._graba(self.de, self.h, self.dta, self._leer16(self.sp))
            self.a = 0
        else:
            self.bdos_otros.append((c, self._leer16(self.sp)))

    # ----------------------------------------------------------- ejecucion
    def _vivo(self, pc):
        """Lo ejecutado, como posicion en el disco: vivo = {(disco, byte)}; y cada entrada al
        despachador del cargador (0x807E en el del disco 1, 0x8075 en el del disco 2):
        tablas_vivas = {(disco, byte de la tabla): {indices}}."""
        b = self.dueno.get(pc >> 9)
        if b is None:
            return
        pos = b[1] * SECTOR + (pc & 511)
        if self.D[b[0]][pos] != self.mem[pc]:
            return
        self.vivo.add((b[0], pos))
        c = self.dueno.get(0x8000 >> 9)
        if c and ((c[0] == 1 and pc == 0x807E) or (c[0] == 2 and pc == 0x8075)):
            r = self.mem[self.sp] | self.mem[(self.sp + 1) & 0xFFFF] << 8
            t = self.dueno.get(r >> 9)
            if t:
                self.tablas_vivas.setdefault((t[0], t[1] * SECTOR + (r & 511)), set()).add(self.a)

    def _una(self):
        if getattr(self, "vivo", None) is not None:
            self._vivo(self.pc)
        op = self.mem[self.pc]
        if op == 0xF3:
            self.iff = 0
        elif op == 0xFB:
            self.iff = 1
        elif op == 0x76:
            self.esperando = True
            return
        if op & 0xC7 == 0xC7 and self.slot[0] == BIOS:   # rst a la BIOS: como un call
            self._push((self.pc + 1) & 0xFFFF)
            self.pc = op & 0x38
            return
        Msx._una(self)

    def interrupcion(self):
        self.vdp.f = 0x80
        self.cuadros += 1
        self.iff = 0
        if self.slot[0] == RAM:
            self._push(self.pc)
            self.pc = 0x0038
            return
        guarda = [getattr(self, r) for r in self.REGS]
        for gancho in (0xFD9A, 0xFD9F):
            self._sub(gancho)
        for r, v in zip(self.REGS, guarda):
            setattr(self, r, v)
        self.iff = 1

    def _sub(self, donde):
        self._push(self.pc)
        self._push(0xFFFD)
        self.pc = donde
        n = 0
        while self.pc != 0xFFFD:
            n += 1
            if n > 5_000_000:
                raise ParadaZ80("gancho 0x%04X sin volver (pc=0x%04X)" % (donde, self.pc))
            self._paso(False)
        self.pc = self._pop()

    def _paso(self, con_int=True):
        pc = self.pc
        if con_int:
            self.reloj += 1
            # interrupcion de linea (R#0 bit 4 = IE1, linea en R#19): el VBLANK (reloj 0) cae
            # en la linea 212; la linea L llega ((L - 212) mod 262) / 262 del cuadro despues
            if (self.vdp.r[0] & 0x10 and self.iff and getattr(self, "linea_cuadro", -1) != self.cuadros
                    and (self.esperando or self.reloj >= ((self.vdp.r[19] - 212) % 262) * self.POR_CUADRO // 262)):
                self.linea_cuadro = self.cuadros
                if self.slot[0] == RAM:
                    self.esperando = False
                    if self.mem[pc] == 0x76:
                        self.pc = (pc + 1) & 0xFFFF
                    self.vdp.fh = 1
                    self.iff = 0
                    self._push(self.pc)
                    self.pc = 0x0038
                    return
            if self.reloj >= self.POR_CUADRO or self.esperando:
                if self.iff:
                    self.reloj = 0
                    self.esperando = False
                    if self.mem[pc] == 0x76:
                        self.pc = (pc + 1) & 0xFFFF
                    self.interrupcion()
                    return
                if self.esperando:
                    raise ParadaZ80("halt con di en 0x%04X" % pc)
        if pc == BDOS and self.slot[3] == RAM:
            self.bdos()
            self.pc = self._pop()
            return
        if (pc < 0x4000 and self.slot[0] == BIOS) or pc in DOS_ENTRADAS:
            self.bios(pc)
            self.pc = self._pop()
            return
        self._una()

    def pon_vivo(self):
        """Para seguir desde un pickle: el registro de lo ejecutado, con los duenos de cada
        bloque rehechos desde las lecturas apuntadas."""
        self.vivo, self.tablas_vivas, self.dueno = set(), {}, {}
        for dk, sector, n, dest, pc in self.lecturas:
            if dest % SECTOR == 0:
                for i in range(n):
                    self.dueno[((dest >> 9) + i) & 127] = (dk, sector + i)

    def guarda_vivo(self, fichero):
        import json
        json.dump({"vivo": sorted(self.vivo),
                   "tablas": sorted([k[0], k[1], sorted(v)] for k, v in self.tablas_vivas.items())},
                  open(fichero, "w"))

    def arranca(self):
        """Lo que hace el sector 0 de los discos 1 y 2: lee los sectores 4-11 en 0x8000 y salta."""
        self._lee(4, 8, 0x8000, 0xC02C)
        self.sp = 0xF000
        self.pc = 0x8000

    def cuadro(self, n=1, tope=2_000_000):
        # tope = pasos sin que llegue un cuadro (no el total: con 8000 pasos por cuadro,
        # un tope total de 50 M cortaba en el cuadro 6249 como si faltaran las interrupciones)
        fin = self.cuadros + n
        k = 0
        ultimo = self.cuadros
        while self.cuadros < fin:
            k += 1
            if self.cuadros != ultimo:
                ultimo, k = self.cuadros, 0
            if k > tope:
                raise ParadaZ80("sin interrupciones (pc=0x%04X)" % self.pc)
            self._paso()


if __name__ == "__main__":
    m = F1(int(sys.argv[1]) if len(sys.argv) > 1 else 1)
    m.arranca()
    n = int(sys.argv[2]) if len(sys.argv) > 2 else 300
    try:
        m.cuadro(n)
    except ParadaZ80 as e:
        print("PARADA:", e)
    print("cuadros", m.cuadros, "pc %04X" % m.pc, "slots", m.slot)
    for x in m.lecturas:
        print("disco %d sector %4d x%3d -> %04X  (desde %04X)" % x)
    print("BDOS otros", m.bdos_otros[:20])
    print("BIOS rara", sorted(set(m.bios_rara))[:30])
