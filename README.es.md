# F-1 Spirit 3D Special - desensamblado

*(Also [in English](README.md).)*

El desensamblado de **F-1 Spirit 3D Special** (Konami y Panasoft, 1988; RA005 / SW-M007) para MSX2+: tres discos de 720 KB (Opening Disk,
Game Disk A y Game Disk B) con un cargador propio de Konami, sin MSX-DOS.

- Los **19 módulos** de código se reensamblan byte a byte y con ellos salen **los tres discos enteros**
  (`make verify`, sha1).
- **39.025 instrucciones**, el 59,8 % comentadas; ningún módulo por debajo del 40 % ni ninguna rutina floja.
- La carrera, los menús, los resultados y la grabación de la temporada en el Game Disk A (sector 1088), leídos
  del código; la carrera de demostración del disco de apertura, con el ordenador al volante.
- Las imágenes de la web, sacadas del juego ejecutándose desde los discos.

## Las páginas

- [El juego](docs/es/EL-JUEGO.md) · [Los circuitos](docs/es/LOS-CIRCUITOS.md)
- [Curiosidades](docs/es/CURIOSIDADES.md)
- [Por dentro](docs/es/POR-DENTRO.md)

## Reproducirlo

Las imágenes de los discos no se distribuyen. Pon las tuyas en `disk/` como `disco1.dsk`, `disco2.dsk` y
`disco3.dsk` (sha1 en `tools/discos.sha1`) y ejecuta `make`. El detalle, en [Por dentro](docs/es/POR-DENTRO.md).

## Legal

El juego es de Konami y de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios,
el análisis y la documentación de aquí.
