#!/usr/bin/env python3
"""El esquema del cable de BATTLE (docs/imagenes/cable_es.svg y cable_en.svg): el puerto 2 de cada MSX, sus 9
patillas y los hilos que cruza el cable segun tools/battle.py (6 -> 1, 7 -> 2, 8 -> 3 en los dos sentidos). La
masa (9 con 9) no sale del protocolo: la necesita cualquier cable, y se dibuja a trazos."""
import os

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")

PATILLAS = {
    "es": {1: "1 arriba · R#14 bit 0", 2: "2 abajo · R#14 bit 1", 3: "3 izquierda · R#14 bit 2", 4: "4 derecha",
           5: "5 +5 V", 6: "6 disparo 1 · R#15 bit 2", 7: "7 disparo 2 · R#15 bit 3", 8: "8 salida · R#15 bit 5",
           9: "9 masa"},
    "en": {1: "1 up · R#14 bit 0", 2: "2 down · R#14 bit 1", 3: "3 left · R#14 bit 2", 4: "4 right",
           5: "5 +5 V", 6: "6 trigger 1 · R#15 bit 2", 7: "7 trigger 2 · R#15 bit 3", 8: "8 output · R#15 bit 5",
           9: "9 ground"},
}
TIT = {"es": ("MSX A · puerto 2", "MSX B · puerto 2", "entra", "sale", "masa (no sale del protocolo)"),
       "en": ("MSX A · port 2", "MSX B · port 2", "in", "out", "ground (not from the protocol)")}
# (de, a, color, para que): 6 -> 1 aviso, 7 -> 2 acuse, 8 -> 3 dato
HILOS = [(6, 1, "#d9480f"), (7, 2, "#1971c2"), (8, 3, "#2f9e44")]
ORDEN = [1, 2, 3, 4, 5, 6, 7, 8, 9]


def svg(idioma):
    W, H, PY, DY = 760, 470, 70, 42
    xa, xb = 200, 560          # donde estan las patillas de A (derecha de su caja) y de B (izquierda de la suya)
    p = PATILLAS[idioma]
    t = TIT[idioma]
    y = {n: PY + 20 + i * DY for i, n in enumerate(ORDEN)}
    o = ['<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 %d %d" font-family="Verdana,sans-serif">' % (W, H),
         '<rect width="%d" height="%d" fill="#fbfaf6"/>' % (W, H)]
    for x0, x1, nom, ancla, xt in ((10, xa, t[0], "end", xa - 16), (xb, W - 10, t[1], "start", xb + 16)):
        o.append('<rect x="%d" y="%d" width="%d" height="%d" rx="10" fill="#eef0f3" stroke="#495057"/>'
                 % (x0, PY - 10, x1 - x0, 9 * DY + 20))
        o.append('<text x="%d" y="%d" font-size="17" font-weight="bold" text-anchor="middle" fill="#212529">%s</text>'
                 % ((x0 + x1) // 2, PY - 22, nom))
        for n in ORDEN:
            gris = n in (4, 5)
            o.append('<text x="%d" y="%d" font-size="13" text-anchor="%s" fill="%s">%s</text>'
                     % (xt, y[n] + 5, ancla, "#adb5bd" if gris else "#212529", p[n]))
            xc = xa if x0 == 10 else xb
            o.append('<circle cx="%d" cy="%d" r="6" fill="%s" stroke="#495057"/>'
                     % (xc, y[n], "#dee2e6" if gris else "#fff"))
    for de, a, col in HILOS:          # de A a B y de B a A
        for (y1, y2) in ((y[de], y[a]), (y[a], y[de])):
            o.append('<path d="M %d %d C %d %d, %d %d, %d %d" fill="none" stroke="%s" stroke-width="3"/>'
                     % (xa + 6, y1, xa + 150, y1, xb - 150, y2, xb - 6, y2, col))
    o.append('<line x1="%d" y1="%d" x2="%d" y2="%d" stroke="#495057" stroke-width="2" stroke-dasharray="6 5"/>'
             % (xa + 6, y[9], xb - 6, y[9]))
    o.append('<text x="%d" y="%d" font-size="12" text-anchor="middle" fill="#495057">%s</text>'
             % ((xa + xb) // 2, y[9] - 8, t[4]))
    o.append("</svg>")
    return "\n".join(o)


def main():
    for idioma in ("es", "en"):
        open(os.path.join(RAIZ, "docs", "imagenes", "cable_%s.svg" % idioma), "w", encoding="utf-8").write(svg(idioma))


if __name__ == "__main__":
    main()
