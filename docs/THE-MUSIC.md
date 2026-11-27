# The music

The game has **two versions of each tune**: one for MSX-MUSIC, the FM sound chip built into almost every Japanese MSX2+, and one for the PSG, the sound chip every MSX has. At start-up the loader looks for MSX-MUSIC in the slots and reads one or the other. Besides, each screen reads **the scores of its music** from the disk (lee_extra, at 0xB000), so the music is spread over the three disks.

## How it was recorded

Each MP3 is **openMSX's sound** (Panasonic FS-A1GT, which has MSX-MUSIC built in) playing the scores on the disks with the game's own music program. A probe (tools/omsx_musica.tcl) leaves the game on the title screen and, for each tune, puts in memory the scores the game would read and asks for the number the game asks for on that screen. For the version without MSX-MUSIC, the probe tells the loader there is none.

What the music program sends to the FM chip and the PSG has been compared, frame by frame, with the same program run in Python (tools/musicas.py): on the title with MSX-MUSIC (560 frames), on the title without it (1,970) and on the opening disk (1,770), both chips end up the same in **every frame**. That also measures where each tune starts over: each MP3 is the whole piece up to there, one more loop and 3 seconds fading out; the ones that end, up to the end.

## The opening disk

The *Opening Disk* has its own music program (son1) and a single piece: the title asks for it and it keeps playing while the menus are shown. The two requests the presentation makes between scenes (0x85 and 0x86) **do nothing** in son1.

### The title and the presentation (0:31)

Music 3, with the scores of sector 928.

<audio controls preload="none" src="audio/d1_titulo.mp3?v=1a89e3e4"></audio>

## With MSX-MUSIC

With MSX-MUSIC, the 3 PSG channels, 6 FM channels and the FM chip's drums play together.

### The title (0:35)

Music 3 of Game Disk A (sector 784).

<audio controls preload="none" src="audio/titulo.mp3?v=702cc61a"></audio>

### The menus (0:28)

Music 4 (sector 791): the modes, the circuits, the body, the settings and the season.

<audio controls preload="none" src="audio/menus.mp3?v=6409a387"></audio>

### The race, 1 (1:29)

There are four race tunes and **they take turns**: after each race 0xC090 goes up by one (0 to 3 and back), and the next race reads block 5 + 0xC090 and asks for music 8 + 0xC090. This is the first one, and also the one of the demonstration race on the opening disk.

<audio controls preload="none" src="audio/carrera_1.mp3?v=456b3df2"></audio>

### The race, 2 (1:33)

Music 9 (sector 887 of Game Disk B).

<audio controls preload="none" src="audio/carrera_2.mp3?v=20074177"></audio>

### The race, 3 (1:05)

Music 10 (sector 894).

<audio controls preload="none" src="audio/carrera_3.mp3?v=717d5820"></audio>

### The race, 4 (0:41)

Music 11 (sector 901).

<audio controls preload="none" src="audio/carrera_4.mp3?v=55bfc5e7"></audio>

### The pits (0:34)

Music 5 (sector 922).

<audio controls preload="none" src="audio/boxes.mp3?v=668108e8"></audio>

### The podium: the winner (0:32)

Music 13 (sector 934), in the winner's scene after a Grand Prix race.

<audio controls preload="none" src="audio/res11_d.mp3?v=bdafedd6"></audio>

### The podium: second and third (0:13)

Music 14 (sector 934).

<audio controls preload="none" src="audio/res11_e.mp3?v=f8be1d58"></audio>

### The results table (0:50)

Music 6 (sector 908).

<audio controls preload="none" src="audio/tabla.mp3?v=a087c4e9"></audio>

### World champion (1:07)

Music 7 (sector 915): when the season ends with the player at the top of the standings.

<audio controls preload="none" src="audio/res_7.mp3?v=822fa8a7"></audio>

### The end of the season (0:43)

Music 12 (sector 915): when it ends without being first.

<audio controls preload="none" src="audio/res_c.mp3?v=54f7781d"></audio>

## Without MSX-MUSIC

Without MSX-MUSIC the loader reads the other program (son2), which only uses the PSG, and other scores. For **the race and the pits it reads none** (extra_psg, 0x89C3, only has blocks for the title, the menus and the results): without MSX-MUSIC you race with no music.

### The title (1:34)

Sectors 813-816.

<audio controls preload="none" src="audio/psg_titulo.mp3?v=7d046e50"></audio>

### The menus (2:30)

Sectors 817-825. The music program's state does not repeat even in 12 hours of executed music, so there is no loop point: here are two and a half minutes.

<audio controls preload="none" src="audio/psg_menus.mp3?v=2410675c"></audio>

### The podium: the winner (0:31)

Sectors 1168-1173.

<audio controls preload="none" src="audio/psg_res_d.mp3?v=ddf8c82a"></audio>

### The podium: second and third (0:12)

The same sectors.

<audio controls preload="none" src="audio/psg_res_e.mp3?v=75c3d594"></audio>

### The results table (1:03)

Sectors 1173-1176.

<audio controls preload="none" src="audio/psg_tabla.mp3?v=d21d7c71"></audio>

### World champion (1:06)

Sectors 929-933.

<audio controls preload="none" src="audio/psg_res_7.mp3?v=f8c15f9b"></audio>

### The end of the season (0:43)

The same sectors.

<audio controls preload="none" src="audio/psg_res_c.mp3?v=0d5d0653"></audio>
