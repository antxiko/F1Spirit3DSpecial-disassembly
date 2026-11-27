#!/usr/bin/env python3
"""La seccion de los sprites de la pagina de los dibujos (tools/dibujos_web.py la mete tal cual).

Lee work/sprites_uso.json (tools/sprites_uso.py: patrones vistos en pantalla en cada partida) y pinta las hojas
(tools/sprites_hoja.py) de cada juego de patrones desde una partida en la que esta activo. Quien pone cada grupo
sale de medir en que casilla de la tabla de atributos aparece (work/sprites_casillas.py) y de la rutina del
listado que escribe esa casilla. Escribe tools/sprites_datos.json = {"es": [lineas], "en": [lineas]}.
"""
import json
import os
import pickle
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from sprites_hoja import hoja  # noqa: E402

RAIZ = os.path.join(AQUI, "..")

# base de patrones, partida donde esta activa, titulo es/en, grupos (patrones, quien es, quien en)
JUEGOS = [
    (0xF800, "_spr_conduce", "La carretera (mitad de arriba de la carrera), en un momento con rivales cerca",
     "The road (top half of the race), at a moment with rivals nearby", [
        ((0, 8), "los rivales (pon_sprites, carr3a 0x14F6, con las listas de carr3b 0x48F5); el 7 y el 8, también "
                 "el coche del jugador (casillas 0 y 1: coche_sprites, carr3a 0x1945, tablas 0x1990 y 0x1994)",
         "the rivals (pon_sprites, carr3a 0x14F6, with the lists at carr3b 0x48F5); 7 and 8 also the player's "
         "car (slots 0 and 1: coche_sprites, carr3a 0x1945, tables 0x1990 and 0x1994)"),
        ((16, 22), "los rivales y, el 16, 17 y 20-22, el coche del jugador en otras posturas",
         "the rivals and, 16, 17 and 20-22, the player's car in other postures"),
        ((32, 38), "los rivales (pon_sprites)", "the rivals (pon_sprites)"),
        ((48, 53), "las flechas de las señales de curva, tres grandes y tres pequeñas: las copia de 0x3845 a la VRAM "
                   "0xFE00 la rutina que el listado llama semaforo_dibujos (carr3a 0x3761)",
         "the arrows of the curve signs, three big and three small: copied from 0x3845 to VRAM 0xFE00 by the "
         "routine the listing calls semaforo_dibujos (carr3a 0x3761)")]),
    (0x1F800, "carrera4540", "La cabina (mitad de abajo), de los sectores 1104-1105",
     "The cockpit (bottom half), from sectors 1104-1105", [
        ((8, 32), "la aguja del cuentarrevoluciones, casilla 0 (prepara_aguja, carr3a 0x3F61; un patrón por posición)",
         "the rev counter needle, slot 0 (prepara_aguja, carr3a 0x3F61; one pattern per position)"),
        ((7, 7), "el indicador de la gasolina, casilla 1 (prepara_gasolina, carr3a 0x1F19; el patrón lo escribe 0x1F58)",
         "the fuel gauge, slot 1 (prepara_gasolina, carr3a 0x1F19; the pattern is written at 0x1F58)"),
        ((35, 35), "el punto del jugador en el plano, casilla 2 (sprites_plano, carr3a 0x1EED: el patrón 0x8C)",
         "the player's dot on the map, slot 2 (sprites_plano, carr3a 0x1EED: pattern 0x8C)")]),
]

TXT = {
    "es": ("Los sprites",
           "La carrera tiene dos juegos de 64 sprites de 16 × 16, uno por cada mitad de la pantalla partida. Los "
           "de abajo (la cabina) se leen una vez del disco. Los de arriba **cambian mientras se corre**: "
           "anima_rivales (carr3a 0x19E0) copia los dibujos de los rivales en tiras de 32 × 1 a las filas 0xE1 y "
           "0xE2 de la página 1, que caen en la tabla de patrones, y las flechas de las señales de curva se ponen al "
           "empezar; su hoja es la de un momento con rivales cerca. En amarillo, los patrones que ha usado alguna "
           "casilla de la tabla con la Y dentro de la pantalla al hacer correr %d partidas guardadas de los discos A y B, %d cuadros cada una (tools/sprites_uso.py); en "
           "gris, los que no ha usado ninguna. Que no salgan ahí no quiere decir que no se usen.",
           ("Patrones", "Quién los pone"), "No han salido en ninguna partida"),
    "en": ("The sprites",
           "The race has two sets of 64 sprites of 16 × 16, one for each half of the split screen. The bottom ones "
           "(the cockpit) are read once from the disk. The top ones **change while racing**: anima_rivales "
           "(carr3a 0x19E0) copies the rivals' pictures in 32 × 1 strips to rows 0xE1 and 0xE2 of page 1, which "
           "fall in the pattern table, and the arrows of the curve signs are put at the start; their "
           "sheet is a moment with rivals nearby. In yellow, the patterns some slot of the table used with its Y "
           "on screen when running %d saved "
           "games of disks A and B for %d frames each (tools/sprites_uso.py); in grey, the ones that showed up in none. Not showing "
           "up there does not mean they are not used.",
           ("Patterns", "Who puts them"), "Showed up in no saved game"),
}


def rangos(ns):
    ns = sorted(ns)
    out, i = [], 0
    while i < len(ns):
        j = i
        while j + 1 < len(ns) and ns[j + 1] == ns[j] + 1:
            j += 1
        out.append("%d" % ns[i] if i == j else "%d-%d" % (ns[i], ns[j]))
        i = j + 1
    return ", ".join(out)


def main():
    uso = json.load(open(os.path.join(RAIZ, "work", "sprites_uso.json")))
    # las del disco de apertura (la demo, la presentacion) son otro programa con otros patrones en esa VRAM
    uso = {k: v for k, v in uso.items() if not k.startswith(("d1_", "demo_", "intro_"))}
    n_part = len(uso)
    res = {"es": [], "en": []}
    for idioma in ("es", "en"):
        t = TXT[idioma]
        res[idioma] += ["## " + t[0], "", t[1] % (n_part, 400), ""]
    for base, partida, tes, ten, grupos in JUEGOS:
        vistos = set()
        for u in uso.values():
            vistos.update(u.get("%X" % base, []))
        m = pickle.load(open(os.path.join(RAIZ, "work", "run", partida + ".pkl"), "rb"))
        img = "sprites_%X.png" % base
        hoja(m.vdp, base, vistos).save(os.path.join(RAIZ, "docs", "imagenes", img))
        puestos = set()
        for idioma in ("es", "en"):
            t = TXT[idioma]
            pre = "../" if idioma == "es" else ""
            out = res[idioma]
            out += ["### " + (tes if idioma == "es" else ten) + " (0x%X)" % base, "",
                    '<img src="%simagenes/%s" alt="%s" width="496">' % (pre, img, tes if idioma == "es" else ten), "",
                    "<!-- 0x%X -->" % base, "", "| " + " | ".join(t[2]) + " |", "|---|---|"]
            for (a, z), qes, qen in grupos:
                ns = set(range(a, z + 1))
                puestos |= ns
                v = ns & vistos
                nota = "" if v == ns else (" (vistos: %s)" % rangos(v) if idioma == "es" else " (seen: %s)" % rangos(v))
                out.append("| %s | %s%s |" % (rangos(ns), qes if idioma == "es" else qen, nota))
            otros_vistos = vistos - puestos
            if otros_vistos:
                out.append("| %s | %s |" % (rangos(otros_vistos), "vistos en pantalla, sin rutina apuntada aquí" if idioma == "es"
                                            else "seen on screen, no routine noted here"))
            resto = set(range(64)) - puestos - otros_vistos
            if resto:
                out.append("| %s | %s |" % (rangos(resto), t[3]))
            out += ["", "<!-- fin -->", ""]
    json.dump(res, open(os.path.join(RAIZ, "tools", "sprites_datos.json"), "w", encoding="utf-8"),
              ensure_ascii=False, indent=0)
    print({k: len(v) for k, v in res.items()})


if __name__ == "__main__":
    main()
