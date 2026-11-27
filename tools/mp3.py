#!/usr/bin/env python3
"""Los WAV que graba openMSX (tools/omsx_musica.tcl, omsx_musica_d1.tcl) a MP3 de docs/audio.
Las que dan la vuelta (work/musica/lista.txt: entrada + vuelta + 3 s) acaban con 3 s de fundido;
las que se acaban, tal cual. 64 kbps, mono. Uso: mp3.py work/musica/wav"""
import os
import sys
import wave

import lameenc
import numpy as np

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
ACABAN = {"res_7", "res_c", "res11_d", "res11_e", "psg_res_7", "psg_res_c", "psg_res_d", "psg_res_e"}


def a_mp3(wav, mp3, fundido):
    w = wave.open(wav)
    r, n = w.getframerate(), w.getnchannels()
    a = np.frombuffer(w.readframes(w.getnframes()), dtype=np.int16).astype(np.float64)
    if n == 2:
        a = a.reshape(-1, 2).mean(1)
    if fundido:
        k = 3 * r
        a[-k:] *= np.linspace(1, 0, k)
    e = lameenc.Encoder()
    e.set_bit_rate(64)
    e.set_in_sample_rate(r)
    e.set_channels(1)
    e.set_quality(2)
    datos = e.encode(np.clip(a, -32768, 32767).astype(np.int16).tobytes()) + e.flush()
    open(mp3, "wb").write(datos)
    return len(a) / r


def main():
    origen = sys.argv[1]
    destino = os.path.join(RAIZ, "docs", "audio")
    os.makedirs(destino, exist_ok=True)
    dur = {}
    for f in sorted(os.listdir(origen)):
        if f.endswith(".wav"):
            clave = f[:-4]
            s = a_mp3(os.path.join(origen, f), os.path.join(destino, clave + ".mp3"), clave not in ACABAN)
            print("%-14s %6.1f s" % (clave, s))
            dur[clave] = round(s, 2)
    import json
    json.dump(dur, open(os.path.join(RAIZ, "tools", "musica_duraciones.json"), "w"), indent=1, sort_keys=True)


if __name__ == "__main__":
    main()
