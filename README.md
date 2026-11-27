# F-1 Spirit 3D Special - disassembly

*(También [en castellano](README.es.md).)*

The disassembly of **F-1 Spirit 3D Special** (Konami and Panasoft, 1988; RA005 / SW-M007) for the MSX2+: three 720 KB disks (Opening Disk,
Game Disk A and Game Disk B) with Konami's own loader, no MSX-DOS.

- The **19 code modules** reassemble byte for byte, and from them the **three whole disks** are rebuilt
  (`make verify`, sha1).
- **39,025 instructions**, 59.8 % commented; no module under 40 % and no thin routine.
- The race, the menus, the results and the season save on Game Disk A (sector 1088), read from the code; the
  demonstration race on the opening disk, with the computer at the wheel.
- The pictures on the web pages were taken from the game running from the disks.

## The pages

- [The game](docs/THE-GAME.md) · [The circuits](docs/THE-CIRCUITS.md)
- [Curiosities](docs/CURIOSITIES.md)
- [Under the hood](docs/UNDER-THE-HOOD.md)

## Rebuilding it

The disk images are not distributed. Put yours in `disk/` as `disco1.dsk`, `disco2.dsk` and `disco3.dsk`
(sha1 in `tools/discos.sha1`) and run `make`. Details in [Under the hood](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to Konami and its rights holders. The licence in `LICENSE` covers only the tools, comments,
analysis and documentation here.
