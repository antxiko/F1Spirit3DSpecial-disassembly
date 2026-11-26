"""Cobertura de los tres discos: que sectores lee el juego y que son los que no.

Lecturas = las de todas las pasadas de f1run (work/run/*.pkl, work/est*.txt)
         + las formulas leidas en el codigo (no hace falta recorrerlas todas).
Cada sector no leido y no vacio se clasifica:
  DUP  = igual byte a byte a un sector leido (de cualquier disco)
  B32  = igual al sector s-32 (resto de un bufer de 16 KB reescrito)
  PRE  = prefijo nuevo y cola igual a s-32
  ?    = sin explicar
Uso: python tools/cobertura.py [-v]
"""
import glob, os, pickle, re, sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, 'tools'))
D = {n: open(os.path.join(RAIZ, f'disk/disco{n}.dsk'), 'rb').read() for n in (1, 2, 3)}
S = lambda n, s: D[n][s * 512:(s + 1) * 512]
NSEC = 1440

leidos = {1: set(), 2: set(), 3: set()}
def lee(n, s, k):
    leidos[n].update(range(s, s + k))

# pasadas
for f in glob.glob(os.path.join(RAIZ, 'work/run/*.pkl')):
    m = pickle.load(open(f, 'rb'))
    for (n, s, k, dest, pc) in m.lecturas:
        lee(n, s, k)
for f in glob.glob(os.path.join(RAIZ, 'work/est*.txt')):
    for l in open(f, encoding='utf-8', errors='replace'):
        r = re.search(r'disco (\d) sector +(\d+) x +(\d+)', l)
        if r:
            lee(*map(int, r.groups()))

# formulas del codigo
for n in (1, 2, 3):
    lee(n, 0, 1)                                    # sector de arranque
for n in (1, 2):
    lee(n, 4, 8)                                    # cargador (el disco 3 lo toma del disco A)
TAB_11B7 = [0,1,3,5,6,7,9,10,11,13,14,16,17,18,19,20,21,22,23,24,25,27,28,29,30,31,
            32,33,34,36,37,38,39,41,42,44,45,46,47,48,49,51,53,54,56,57,58,59]
for e in TAB_11B7:                                  # disco 2, 11A5: dibujos por circuito
    lee(2, 0x70 + e, 2)
for c in range(16):                                 # disco 3, carrera, por circuito
    lee(3, 88 + 32 * c, 32); lee(3, 648 + 2 * c, 2); lee(3, 768 + 2 * c, 2); lee(3, 740 + c, 1)
    lee(2, 1104 + 2 * c, 2)                         # disco 2, 0FDC: planos
# disco 1, cargador 8B01 (C001=3): SEGUNDO PROGRAMA 1040 x31 -> 0200 y 1071 x32 -> 4000 (work/fin_d1.asm)
lee(1, 1040, 31); lee(1, 1071, 32)
for c in range(16):
    lee(1, 752 + 2 * c, 2); lee(1, 1104 + 2 * c, 2)  # 15CE (-> CC00) y 177E (-> D000)
for s in (1136, 1168, 1200):                        # 214C tabla 2190[C039] x32
    lee(1, s, 32)
lee(1, 976, 16)                                     # 1F31
for k in range(6):
    lee(1, 1232 + 2 * k, 2); lee(1, 1248 + 2 * k, 2)   # 17A8/17B0: 17DD x6 de 2 en 2
for k in range(4):
    lee(1, 1264 + 2 * k, 2)                         # 17BB x4
lee(1, 1296, 20); lee(1, 1314, 2); lee(1, 1328, 6); lee(1, 1334, 6)   # registros 0397/039D/03AB/03B1
lee(1, 1340, 8); lee(1, 1372, 8); lee(1, 1388, 22); lee(1, 1410, 10)  # 13F7: registros 1434/143A/1440/1446
for s in (336, 352): lee(1, s, 16)                # listas 03EA.. (0444)
for s in (336, 368): lee(1, s, 32)                  # listas 03BD/03CF (048F)
for s in (928, 935, 942):                           # disco 1, 8940 tabla 8980: 6 -> B000 + 1 -> D000
    lee(1, s, 7)
for s in (784, 791, 915, 880, 887, 894, 901, 908, 922, 934):   # disco 2, 897D tabla 89F6 (indices 2-11)
    lee(2, s, 7)
    lee(3, s, 7)                                    # la misma tabla con el disco B metido (carrera, resultados)
for s, k in ((813, 4), (817, 9), (929, 5), (1168, 6), (1173, 4)):   # 89C3 tabla 8A0E -> AA00 (indices 2,3,4,11,9)
    lee(2, s, k); lee(3, s, k)
lee(2, 768, 16); lee(2, 800, 13)                    # disco 2, 894F: driver FM (con OPLL, C05B=1) o sin FM
lee(2, 656, 28); lee(2, 688, 28)
for s in (1280, 1287, 1294, 1301) + tuple(range(1312, 1358, 3)):   # disco 2, 21B8 (C00F=8): tablas 2214/2234 por C060, x8
    lee(2, s, 8)
lee(2, 1360, 32); lee(2, 1392, 16); lee(2, 1408, 7); lee(2, 1415, 2)  # 22CC-22DE fijos                    # disco 2, 0958: lista 0A8A (C351=0) o 0A5E
for s in (0x400, 0x407, 0x40E, 0x415, 0x41C, 0x423, 0x42A, 0x431, 0x438, 0x43F):
    lee(3, s, 7)                                    # carrera 0494, tabla 0519 x7
lee(3, 0x2C0, 16); lee(3, 0x2D0, 16); lee(3, 0x2E0, 4)   # carrera 0473
for s in (1184, 1200, 1216, 1232, 1248, 1264):    # resultados 0AE6.. x16
    lee(3, s, 16)
for s in (1280, 1312, 1344, 1376, 1408):           # resultados 0AA0/0ACD x32
    lee(3, s, 32)
lee(3, 816, 32)                                     # resultados 0ACD: 0B64 lee siempre x32 (ld hl,2000h)
lee(3, 2, 4)                                        # resultados 2452 (estado 4, 1ED2): -> VRAM EA04
for s in (6, 9, 12, 15, 18, 21, 848, 851, 854, 857, 860, 944, 947, 950, 953, 956):
    lee(3, s, 3)                                    # resultados 246B, tabla 248B[C039] x3 -> VRAM EE48

def vacio(b):
    return all(x == b[0] for x in b)

todos_leidos = {}
for n in (1, 2, 3):
    for s in leidos[n]:
        if s < NSEC:
            todos_leidos.setdefault(S(n, s), (n, s))

def clase(n, s):
    b = S(n, s)
    if vacio(b):
        return 'VAC'
    if b in todos_leidos:
        return 'DUP %d:%d' % todos_leidos[b]
    if s >= 32 and b == S(n, s - 32):
        return 'B32'
    if s >= 32:
        a = S(n, s - 32)
        dif = [i for i in range(512) if a[i] != b[i]]
        if dif[-1] < 511 and len(dif) <= dif[-1] + 1:
            return 'PRE %d' % (dif[-1] + 1)
    return '?'

def tramos(lst):
    out = []
    for s in lst:
        if out and out[-1][1] == s - 1:
            out[-1][1] = s
        else:
            out.append([s, s])
    return ','.join(f'{a}' if a == b else f'{a}-{b}' for a, b in out)

if __name__ == '__main__':
    v = '-v' in sys.argv
    for n in (1, 2, 3):
        cls = {}
        for s in range(NSEC):
            if s in leidos[n]:
                continue
            c = clase(n, s)
            cls.setdefault(c.split()[0], []).append(s)
            if v and c not in ('VAC',):
                print(n, s, c)
        print(f'disco {n}: leidos {len(leidos[n] & set(range(NSEC)))}',
              ' '.join(f'{k}={len(x)}' for k, x in sorted(cls.items())))
        print('   sin explicar:', tramos(cls.get('?', [])))
