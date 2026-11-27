#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de F-1 Spirit 3D Special.

jekyll.py y make_web.py son la maquinaria y no llevan dentro el nombre de ningun juego: lo leen de aqui.

Cifras medidas sobre los listados (2026-11-26): MODULOS = tools/modulos.py; CODIGO y DATOS = bytes de
codigo trazado y el resto de los 19 modulos (work/<m>.trace.json, report); RUTINAS, INSTRUCCIONES y
COMENTARIOS = tools/cifras.py (tools/densidad.py sobre los 19 listados). SECTORES = 3 discos x 1.440.
"""

NOMBRE = "F-1 Spirit 3D Special"
EDITOR = "Konami"
ANIO = 1988
REPOSITORIO = "https://github.com/antxiko/F1Spirit3DSpecial-disassembly"
SHA1 = ("155702d3d41b8f8b3d4659d42aa474ce12f4d3c9", "9877150e691d41b615683684cf0b78fc84649d37",
        "9ab94b449cb3b2c7ea7f87c2f03eebfacddc4019")

SECTORES = 4320
MODULOS = 19
CODIGO = 77378
DATOS = 67518
RUTINAS = 5011
INSTRUCCIONES = 39025
COMENTARIOS = 23330
CIRCUITOS = 16


def mil(n, idioma):
    return f"{n:,}".replace(",", "." if idioma == "es" else ",")


def densidad(idioma):
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


SOPORTE = {"es": ("Los tres discos", "de los discos"), "en": ("The three disks", "disk")}

CIFRAS = {
    "es": [(mil(SECTORES, "es"), "sectores en tres discos, sin sistema de ficheros"),
           (str(MODULOS), "m&oacute;dulos de c&oacute;digo, reensamblados byte a byte"),
           (mil(CODIGO, "es"), "bytes de c&oacute;digo"),
           (mil(DATOS, "es"), "bytes de datos"),
           (str(CIRCUITOS), "circuitos, con su plano sacado del disco"),
           (densidad("es") + " %", "del listado comentado")],
    "en": [(mil(SECTORES, "en"), "sectors on three disks, with no file system"),
           (str(MODULOS), "code modules, reassembled byte for byte"),
           (mil(CODIGO, "en"), "bytes of code"),
           (mil(DATOS, "en"), "bytes of data"),
           (str(CIRCUITOS), "circuits, with their map taken from the disk"),
           (densidad("en") + "%", "of the listing commented")],
}

PIE_LEGAL = {
    "es": "<em>F-1 Spirit 3D Special</em> es un juego de Konami y Panasoft para MSX2+, de 1988, en tres discos de 720 KB. "
          "Todos los derechos siguen siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y "
          "documentaci&oacute;n, y las im&aacute;genes de los discos no se distribuyen.",
    "en": "<em>F-1 Spirit 3D Special</em> is a 1988 Konami and Panasoft game for the MSX2+, on three 720 KB disks. All rights "
          "remain with their holders. This is preservation, study and documentation work, and the disk images "
          "are not distributed.",
}

PORTADA = {
    "es": dict(
        titulo="F-1 Spirit 3D Special - desensamblado comentado",
        claim="F&oacute;rmula 1 en tres dimensiones para MSX2+: los 16 circuitos del campeonato de 1988, un coche "
              "que se ajusta pieza a pieza y una carrera para dos con dos MSX unidos por un cable. La carretera "
              "se curva cambiando el desplazamiento horizontal del V9958 en cada l&iacute;nea de la pantalla, y "
              "el disco de apertura trae un dibujo del coche en SCREEN 12. Tres discos sin sistema de ficheros, "
              "le&iacute;dos por sectores con un cargador propio de Konami.",
        ficha=["Konami - <b>(c) 1988</b>", "<b>3 discos</b> de 720 KB", "<b>MSX2+</b> (V9958)",
               "Volcados <b>155702d3 / 9877150e / 9ab94b44</b>"],
        aviso="<b>Aqu&iacute; no hay capturas.</b> Cada imagen sale de <b>ejecutar el juego</b> desde los discos "
              "en un Z80 y un V9958 escritos para esto (tools/f1run.py), y <b>c&oacute;digo nuestro la "
              "pinta</b> desde la VRAM y los registros de cada l&iacute;nea (tools/foto.py); los planos y el "
              "dibujo del coche, directamente desde los sectores.",
    ),
    "en": dict(
        titulo="F-1 Spirit 3D Special - commented disassembly",
        claim="Three-dimensional Formula One for the MSX2+: the 16 circuits of the 1988 championship, a car that "
              "is tuned part by part and a two-player race with two MSX joined by a cable. The road bends by "
              "changing the V9958's horizontal scroll on every line of the screen, and the opening disk carries "
              "a SCREEN 12 picture of the car. Three disks with no file system, read by sectors with Konami's own "
              "loader.",
        ficha=["Konami - <b>(c) 1988</b>", "<b>3 disks</b> of 720 KB", "<b>MSX2+</b> (V9958)",
               "Dumps <b>155702d3 / 9877150e / 9ab94b44</b>"],
        aviso="<b>There are no screenshots here.</b> Every image comes from <b>running the game</b> from the disks "
              "on a Z80 and a V9958 written for this (tools/f1run.py), and <b>our own code paints it</b> from the "
              "VRAM and the registers of each line (tools/foto.py); the circuit maps and the picture of the car, "
              "straight from the sectors.",
    ),
}

BLOQUES = {"es": ["El juego", "Curiosidades", "Por dentro"], "en": ["The game", "Curiosities", "Under the hood"]}

PAGINAS = [
    [("THE-GAME.html", "EL-JUEGO.html", "The game", "El juego",
      "the opening disk, the modes, the car and its settings, the race and the pits",
      "el disco de apertura, los modos, el coche y sus ajustes, la carrera y los boxes"),
     ("THE-CIRCUITS.html", "LOS-CIRCUITOS.html", "The circuits", "Los circuitos",
      "the 16 circuits of 1988, each with its map, its starting grid, its length, its record and its laps",
      "los 16 circuitos de 1988, cada uno con su plano, su parrilla, su longitud, su r&eacute;cord y sus vueltas"),
     ("THE-MUSIC.html", "LA-MUSICA.html", "The music", "La m&uacute;sica",
      "every tune on the three disks, with MSX-MUSIC and without it, recorded from openMSX",
      "todas las m&uacute;sicas de los tres discos, con MSX-MUSIC y sin ella, grabadas de openMSX"),
     ("THE-TEXTS.html", "LOS-TEXTOS.html", "The texts", "Los textos",
      "every text the game writes, screen by screen, with the instruction that writes it",
      "todos los textos que escribe el juego, pantalla a pantalla, traducidos y con la instrucci&oacute;n que los escribe"),
     ("THE-PICTURES.html", "LOS-DIBUJOS.html", "The pictures", "Los dibujos",
      "the four pages of video memory on each screen, every disk read with who does it, and the sprites",
      "las cuatro p&aacute;ginas de la memoria de v&iacute;deo de cada pantalla, cada lectura del disco con qui&eacute;n la hace, y los sprites")],
    [("CURIOSITIES.html", "CURIOSIDADES.html", "Curiosities", "Curiosidades",
      "a disk check that always passes, a hidden one that changes the car, a brake that looks at the wrong "
      "wear and what is still not known",
      "una comprobaci&oacute;n del disco que siempre pasa, otra escondida que cambia el coche, un freno que "
      "mira el desgaste equivocado y lo que a&uacute;n no se sabe")],
    [("UNDER-THE-HOOD.html", "POR-DENTRO.html", "Under the hood", "Por dentro",
      "rebuilding the three disks, the loaders, the 19 modules, the split screen and the tools",
      "rehacer los tres discos, los cargadores, los 19 m&oacute;dulos, la pantalla partida y las herramientas")],
]

VIEJAS = {}

LOGOTIPO = "titulo.png"
