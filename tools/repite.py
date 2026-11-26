#!/usr/bin/env python3
"""Dentro de un modulo, copia los comentarios de linea de una rutina a los sitios donde esta el MISMO
codigo (instrucciones iguales con las direcciones del modulo igualadas: el canal 4 y el 5 del sonido,
por ejemplo). Cada rutina comentada se busca entera, como secuencia, en todo el modulo. Solo se copian
los comentarios que no nombran nada propio de un caso (sin "0x", "R#", "canal" ni cifras), y solo en
instrucciones sin comentario. Escribe notas C para tools/anota.py.

Uso: repite.py <modulo> > notas
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import traslada                     # noqa: E402

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")


def main():
    m = sys.argv[1]
    ins = traslada.instrucciones(m)
    comentario = {}
    rutinas, cur = [], None
    for ln in open(os.path.join(RAIZ, "src", "f1_%s.asm" % m), encoding="utf-8"):
        if re.match(r"^[A-Za-z_]\w*:", ln):
            cur = []
            rutinas.append(cur)
            continue
        r = re.match(r"^\t([^;\t][^;]*?)\s*;([0-9a-f]{4})(.*)$", ln.rstrip("\n"))
        if r and not r.group(1).startswith("def") and cur is not None:
            pc = int(r.group(2), 16)
            cur.append(pc)
            c = r.group(3).strip().lstrip(";").strip()
            if c and not c.startswith("->") and "BIOS" not in c:
                comentario[pc] = c
    pcs = [p for p, _ in ins]
    sk = [re.sub(r"^(bit|res|set) [0-7],", r"\1 @,", re.sub(r"\b0[0-9a-f]{4}h\b", "@", e))
          for _, e in ins]          # tambien las direcciones de RAM y el numero de bit
    sk = [re.sub(r"^(bit|res|set) @,\(ix\+0[0-9a-f]+h\)", "\\1 @,(ix+@)", e) for e in sk]   # bit de una tabla de bits
    pos = {p: k for k, p in enumerate(pcs)}
    salida, puestas = [], set()
    for rt in rutinas:
        rt = [p for p in rt if p in pos]
        if len(rt) < 3 or not any(p in comentario for p in rt):
            continue
        seq = [sk[pos[p]] for p in rt]
        n = len(seq)
        for k in range(len(sk) - n + 1):
            if pcs[k] == rt[0] or sk[k:k + n] != seq:
                continue
            for j in range(n):
                t = comentario.get(rt[j])
                dst = pcs[k + j]
                if (t and not re.search(r"0x|R#|canal|\d", t) and dst not in comentario
                        and dst not in puestas):
                    salida.append("C 0x%04X %s" % (dst, t))
                    puestas.add(dst)
    print("\n".join(salida))
    print("%s: %d notas" % (m, len(salida)), file=sys.stderr)


if __name__ == "__main__":
    main()
