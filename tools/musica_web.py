#!/usr/bin/env python3
"""Escribe docs/es/LA-MUSICA.md y docs/THE-MUSIC.md desde los MP3 de docs/audio (tools/mp3.py).

Cada pieza: (clave, titulo es, titulo en, texto es, texto en). La duracion se lee del MP3 (lo que
se grabo) y cada enlace lleva ?v= con 8 cifras del MP3 para que nadie oiga uno viejo de la cache.
"""
import hashlib
import os

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")

GRUPOS = [
    ("El disco de apertura", "The opening disk",
     "El *Opening Disk* trae su propio programa de música (son1) y una sola pieza: la pide el título "
     "y sigue sonando durante el recorrido por los menús. Las dos peticiones que hace la presentación "
     "entre escena y escena (0x85 y 0x86) **no hacen nada** en son1.",
     "The *Opening Disk* has its own music program (son1) and a single piece: the title asks for it "
     "and it keeps playing while the menus are shown. The two requests the presentation makes between "
     "scenes (0x85 and 0x86) **do nothing** in son1.",
     [("d1_titulo", "El título y la presentación", "The title and the presentation",
       "La música 3, con las partituras del sector 928.", "Music 3, with the scores of sector 928.")]),
    ("Con MSX-MUSIC", "With MSX-MUSIC",
     "Con MSX-MUSIC suenan a la vez los 3 canales del PSG, 6 de FM y la batería del chip FM.",
     "With MSX-MUSIC, the 3 PSG channels, 6 FM channels and the FM chip's drums play together.",
     [("titulo", "El título", "The title",
       "La música 3 del Game Disk A (sector 784).", "Music 3 of Game Disk A (sector 784)."),
      ("menus", "Los menús", "The menus",
       "La 4 (sector 791): los modos, los circuitos, la carrocería, los ajustes y la temporada.",
       "Music 4 (sector 791): the modes, the circuits, the body, the settings and the season."),
      ("carrera_1", "La carrera, 1", "The race, 1",
       "Hay cuatro músicas de carrera y **se turnan**: al acabar cada carrera, 0xC090 sube uno (de 0 a 3 "
       "y vuelta a empezar), y la siguiente lee el bloque 5 + 0xC090 y pide la música 8 + 0xC090. Esta es "
       "la primera, y también la de la carrera de demostración del disco de apertura.",
       "There are four race tunes and **they take turns**: after each race 0xC090 goes up by one (0 to 3 "
       "and back), and the next race reads block 5 + 0xC090 and asks for music 8 + 0xC090. This is the "
       "first one, and also the one of the demonstration race on the opening disk."),
      ("carrera_2", "La carrera, 2", "The race, 2", "La 9 (sector 887 del Game Disk B).",
       "Music 9 (sector 887 of Game Disk B)."),
      ("carrera_3", "La carrera, 3", "The race, 3", "La 10 (sector 894).", "Music 10 (sector 894)."),
      ("carrera_4", "La carrera, 4", "The race, 4", "La 11 (sector 901).", "Music 11 (sector 901)."),
      ("boxes", "Los boxes", "The pits", "La 5 (sector 922).", "Music 5 (sector 922)."),
      ("res11_d", "El podio: el ganador", "The podium: the winner",
       "La 13 (sector 934), en la escena del primero tras una carrera del Gran Premio.",
       "Music 13 (sector 934), in the winner's scene after a Grand Prix race."),
      ("res11_e", "El podio: el segundo y el tercero", "The podium: second and third",
       "La 14 (sector 934).", "Music 14 (sector 934)."),
      ("tabla", "La tabla de resultados", "The results table", "La 6 (sector 908).", "Music 6 (sector 908)."),
      ("res_7", "Campeón del mundo", "World champion",
       "La 7 (sector 915): al acabar la temporada primero de la clasificación.",
       "Music 7 (sector 915): when the season ends with the player at the top of the standings."),
      ("res_c", "El fin de la temporada", "The end of the season",
       "La 12 (sector 915): al acabarla sin ser el primero.",
       "Music 12 (sector 915): when it ends without being first.")]),
    ("Sin MSX-MUSIC", "Without MSX-MUSIC",
     "Sin MSX-MUSIC el cargador lee el otro programa (son2), que solo usa el PSG, y otras partituras. "
     "Para **la carrera y los boxes no lee ninguna** (extra_psg, 0x89C3, solo tiene bloques para el título, "
     "los menús y los resultados): sin MSX-MUSIC se corre sin música.",
     "Without MSX-MUSIC the loader reads the other program (son2), which only uses the PSG, and other "
     "scores. For **the race and the pits it reads none** (extra_psg, 0x89C3, only has blocks for the "
     "title, the menus and the results): without MSX-MUSIC you race with no music.",
     [("psg_titulo", "El título", "The title", "Sectores 813-816.", "Sectors 813-816."),
      ("psg_menus", "Los menús", "The menus",
       "Sectores 817-825. El estado del programa de música no se repite ni en 12 horas de música "
       "ejecutada, así que no hay un punto de vuelta: aquí van 2 minutos y medio.",
       "Sectors 817-825. The music program's state does not repeat even in 12 hours of executed music, "
       "so there is no loop point: here are two and a half minutes."),
      ("psg_res_d", "El podio: el ganador", "The podium: the winner", "Sectores 1168-1173.", "Sectors 1168-1173."),
      ("psg_res_e", "El podio: el segundo y el tercero", "The podium: second and third", "Los mismos sectores.",
       "The same sectors."),
      ("psg_tabla", "La tabla de resultados", "The results table", "Sectores 1173-1176.", "Sectors 1173-1176."),
      ("psg_res_7", "Campeón del mundo", "World champion", "Sectores 929-933.", "Sectors 929-933."),
      ("psg_res_c", "El fin de la temporada", "The end of the season", "Los mismos sectores.",
       "The same sectors.")]),
]

TEXTO = {
    "es": ("La música",
           "El juego trae **dos versiones de cada música**: una para MSX-MUSIC, el chip de sonido FM que llevan "
           "dentro casi todos los MSX2+ japoneses, y otra para el PSG, el chip de sonido de todos los MSX. Al "
           "arrancar, el cargador busca MSX-MUSIC en las ranuras y lee una u otra. Además, cada pantalla lee del "
           "disco **las partituras de su música** (lee_extra, en 0xB000), así que las músicas están repartidas "
           "por los tres discos.",
           "Cómo se ha grabado",
           "Cada MP3 es el **sonido de openMSX** (Panasonic FS-A1GT, que lleva MSX-MUSIC de serie) tocando las "
           "partituras de los discos con el programa de música del propio juego. Una sonda (tools/omsx_musica.tcl) "
           "deja el juego en el título y, para cada música, pone en memoria las partituras que leería el juego y "
           "le pide el número que pide el juego en esa pantalla. Para la versión sin MSX-MUSIC, la sonda le dice "
           "al cargador que no la hay.\n\nLo que el programa de música manda al chip FM y al PSG se ha "
           "comparado, cuadro a cuadro, con el mismo programa ejecutado en Python (tools/musicas.py): en el "
           "título con MSX-MUSIC (560 cuadros), en el título sin ella (1.970) y en la del disco de apertura "
           "(1.770), los dos chips quedan igual en **todos los cuadros**. Con eso también se mide dónde vuelve a "
           "empezar cada música: cada MP3 es la pieza entera hasta ahí, una vuelta más y 3 segundos apagándose; "
           "las que se acaban, hasta el final.",
           "min"),
    "en": ("The music",
           "The game has **two versions of each tune**: one for MSX-MUSIC, the FM sound chip built into almost "
           "every Japanese MSX2+, and one for the PSG, the sound chip every MSX has. At start-up the loader looks "
           "for MSX-MUSIC in the slots and reads one or the other. Besides, each screen reads **the scores of its "
           "music** from the disk (lee_extra, at 0xB000), so the music is spread over the three disks.",
           "How it was recorded",
           "Each MP3 is **openMSX's sound** (Panasonic FS-A1GT, which has MSX-MUSIC built in) playing the scores "
           "on the disks with the game's own music program. A probe (tools/omsx_musica.tcl) leaves the game on "
           "the title screen and, for each tune, puts in memory the scores the game would read and asks for the "
           "number the game asks for on that screen. For the version without MSX-MUSIC, the probe tells the "
           "loader there is none.\n\nWhat the music program sends to the FM chip and the PSG has been compared, "
           "frame by frame, with the same program run in Python (tools/musicas.py): on the title with MSX-MUSIC "
           "(560 frames), on the title without it (1,970) and on the opening disk (1,770), both chips end up the "
           "same in **every frame**. That also measures where each tune starts over: each MP3 is the whole piece "
           "up to there, one more loop and 3 seconds fading out; the ones that end, up to the end.",
           "min"),
}


def segundos(clave):
    import json
    return json.load(open(os.path.join(RAIZ, "tools", "musica_duraciones.json")))[clave]


def version(clave):
    return hashlib.sha1(open(os.path.join(RAIZ, "docs", "audio", clave + ".mp3"), "rb").read()).hexdigest()[:8]


def mmss(s, idioma):
    s = int(round(s))
    return "%d:%02d" % (s // 60, s % 60)


def pagina(idioma):
    t = TEXTO[idioma]
    i = 0 if idioma == "es" else 1
    pre = "../" if idioma == "es" else ""
    out = ["# " + t[0], "", t[1], "", "## " + t[2], "", t[3], ""]
    for g in GRUPOS:
        out += ["## " + g[i], "", g[2 + i], ""]
        for clave, tes, ten, xes, xen in g[4]:
            tit, txt = (tes, xes) if idioma == "es" else (ten, xen)
            out += ["### %s (%s)" % (tit, mmss(segundos(clave), idioma)), "", txt, "",
                    '<audio controls preload="none" src="%saudio/%s.mp3?v=%s"></audio>' % (pre, clave, version(clave)), ""]
    return "\n".join(out)


def main():
    open(os.path.join(RAIZ, "docs", "es", "LA-MUSICA.md"), "w", encoding="utf-8").write(pagina("es"))
    open(os.path.join(RAIZ, "docs", "THE-MUSIC.md"), "w", encoding="utf-8").write(pagina("en"))


if __name__ == "__main__":
    main()
