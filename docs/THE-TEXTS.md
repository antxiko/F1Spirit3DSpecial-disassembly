# The texts

Everything the game writes with letters, taken from the disks (tools/textos.py): each list is read from the instruction that uses it (an `ld` in the listing or a table of pointers) with the format of the game's letter routines: x, y, letters, 0xFE for another line and 0xFF to end. The logo and the captions that are part of a picture are not letters: they are in the images.

Two lists are used by no instruction in the listing: YES / NO on Game Disk A and CONTINUE / END in the demonstration. Whether something reads them another way has not been measured.

## The title

Both disks with a title screen (the opening one and A) write the same. The font's colon is the ©.

| Text | Where | Who writes it |
|---|---|---|
| © 1988 KONAMI | tit1 0x0321 | 0x031A |
| PUSH SPACE KEY | tit1 0x0321 | 0x031A |
| © 1988 KONAMI · PUSH SPACE KEY | tit2 0x03E7 | 0x03E0 |

## The disks

What the game asks for when the disks are swapped. The first one is written by sector 0 of Game Disk B, if you boot from it.

| Text | Where | Who writes it |
|---|---|---|
| PLEASE SET DISK A / AND PUSH SPACE KEY | arr3 0xC06D | 0xC025, 0xC039 |
| PLEASE SET DISK B / AND PUSH SPACE KEY | juego2 0x04AC | 0x04A3, 0x04EF |
| PLEASE SET DISK A / AND PUSH SPACE KEY | carr3b 0x435C | 0x4303, 0x431F |
| PLEASE SET DISK A / AND PUSH SPACE KEY | res3 0x0A44 | 0x0952, 0x0A3D |
| WRITE PROTECTED / PLEASE CORRECT DISK / AND PUSH SPACE KEY | res3 0x09DD | 0x09D1 |
| LOADING | juego2 0x0503 | 0x04F8 |
| LOADING (×4) | juego2 0x17A1 | 0x179A |
| LOADING | juego2 0x17D4 | 0x17CD |
| LOADING | carr3b 0x4352 | 0x422D, 0x4325 |
| LOADING | res3 0x16F9 | 0x16ED |

## The menus

From Game Disk A (juego2). The opening disk (intro1) has copies of almost all of them for its tour of the menus.

| Text | Where | Who writes it |
|---|---|---|
| FREE RUN A / FREE RUN B / GRAND PRIX | juego2 0x0D9A | 0x0CEF |
| BATTLE MODE | juego2 0x0DC4 | 0x0D05 |
| NEW SEASON / CONTINUE | juego2 0x0608 | 0x059F |
| SELECT ENTRY NUMBER / 1 R. P. … 4 R. P. | juego2 0x07CF | 0x06C7 |
| NO ENTRY | juego2 0x082A | 0x07B2 |
| ENTRY YOUR NAME / A … Z / END | juego2 0x0EFF | 0x0DE8 |
| CHANGE SETTING / NO CHANGE | juego2 0x0622 | 0x056F |
| PRACTICE / RACE | juego2 0x0641 | 0x0546 |
| LENGTH  .  KM / COURSE RECORD | juego2 0x10E7 | 0x109E |
| LENGTH / RACE DISTANCE … LAPS / RACE WEATHER | juego2 0x12B8 | 0x127E |
| YES / NO | juego2 0x0655 | nobody in the listing |

## The circuits

Twice: a list with its place on the screen (0x1371) and a table of 16 pointers to the names (0x1426).

| Text | Where | Who writes it |
|---|---|---|
| BRAZIL / SAN MARINO / MONACO / MEXICO / CANADA / U.S.A. / FRANCE / GREAT BRITAIN | juego2 0x1371 | 0x1007 |
| WEST GERMANY / HUNGARY / BELGIUM / ITALY / PORTUGAL / SPAIN / JAPAN / AUSTRALIA | juego2 0x1371 | 0x1007 |
| BRAZIL … AUSTRALIA | juego2 0x1446 | table 0x1426 |

## The race

In BATTLE both MSX greet each other through a cable in the joystick port before racing; the first one waits for the other.

| Text | Where | Who writes it |
|---|---|---|
| WAITING / CANCEL: STOP KEY | carr3b 0x4336 | 0x4233, 0x42FD |

## The results

| Text | Where | Who writes it |
|---|---|---|
| RESULT / BEST LAP / TOTAL TIME | res3 0x23A5 | 0x1F6D |
| RETIRE | res3 0x21A8 | 0x1F97 |
| WORLD CHAMPIONSHIP | res3 0x23D4 | 0x208E |
| RANKING / POINT / 1 … 6 / 9 6 4 3 2 1 | res3 0x2410 | 0x1F73, 0x2094 |
| NEXT RACE / GAME END | res3 0x23EC | 0x207E |
| PUSH SPACE | res3 0x2403 | 0x2088 |
| YOU WON THE BATTLE | res3 0x1FAC | 0x1F88 |
| YOU ARE DEFEATED | res3 0x1FC1 | 0x1F8D |
| YOUR RESULT / TIME / BEST LAP / OPPONENT / TIME / BEST LAP | res3 0x1FD4 | 0x1F9D |
| FULL ENTRY / DELETE ANY ENTRY NUMBER | res3 0x1D1B | 0x1BFF |

## The drivers

The 16 in the standings, in a table of pointers (res3 0x25A6).

| Text | Where | Who writes it |
|---|---|---|
| S.SILVER / P.FROST / D.PIKE / M.NANINA / G.BELGAR / T.BOUTEN / K.AOBA / I.KAPELI | res3 0x25C6 | table 0x25A6 |
| N.NONSEL / M.ALBRET / E.CEEBAR / J.PARMAR / L.SOLO / R.ALNOU / C.FOSS / S.NAKAYA | res3 0x2609 | table 0x25B6 |

## The demonstration

The opening disk's demonstration race (demo1b) has its own results table, with nameless drivers.

| Text | Where | Who writes it |
|---|---|---|
| KONAMI | demo1a 0x1EF6 | 0x1EE4 |
| RESULT | demo1b 0x4B20 | 0x4972 |
| WORLD CHAMPIONSHIP | demo1b 0x4B29 | 0x498E |
| RANKING / POINT | demo1b 0x4B41 | 0x4978 |
| DRIVER 1 … DRIVER 16 | demo1b 0x4CDA | table 0x4CBA |
| CONTINUE / END | demo1b 0x7D6D | nobody in the listing |
