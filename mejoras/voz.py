#!/usr/bin/env python3
"""La voz de la pantalla de carga: de un audio (MP3, WAV...) a 1 bit por muestra, como la de NB2.
Uso: voz.py [audio] [metodo]   -> out/voz.bin (0x5A0 bytes) y out/voz_<metodo>.wav (como sonaria)
El bucle de NB2 (y el de la ROM) manda un bit cada 553 ciclos al clic del PPI (CHGSND): 6469 Hz, medido en
openMSX. En la cinta solo caben 0x56B bytes (NB1 acaba en 0xD4E4, incluido); los 0x35 ultimos son ceros.
Metodos: 'signo' (el signo de la voz filtrada, con histeresis) y 'ds' (delta-sigma de primer orden).
Hace falta ffmpeg."""
import os, subprocess, sys
import numpy as np

AQUI = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(AQUI, "out")
AUDIO = os.path.join(AQUI, "voz", "nucelar_bowls.mp3")   # "Nucelar Bowls" (ttsmaker)
METODO = "signo"
HZ = 6469
TOTAL = 0x5A0 * 8                 # lo que lee el bucle
CINTA = 0x56B * 8                 # lo que lleva NB1
INICIO = int(0.03 * HZ)           # la voz empieza a los 30 ms


def lee(audio):
    r = subprocess.run(["ffmpeg", "-v", "error", "-i", audio, "-ac", "1",
                        "-af", "highpass=f=200,highpass=f=200,lowpass=f=3000,lowpass=f=3000",
                        "-ar", str(HZ), "-f", "f32le", "-"], capture_output=True, check=True)
    x = np.frombuffer(r.stdout, np.float32).astype(np.float64)
    # sin el silencio de delante y de detras (-40 dB del pico, en ventanas de 10 ms)
    v = max(1, HZ // 100)
    e = np.array([np.abs(x[i:i + v]).max() for i in range(0, len(x), v)])
    voz = np.flatnonzero(e > e.max() * 0.01)
    x = x[voz[0] * v:(voz[-1] + 1) * v]
    return x / np.abs(x).max()


def signo(x):
    x = np.append(x[0], x[1:] - 0.85 * x[:-1])   # preenfasis: las consonantes se oyen mejor
    x /= np.abs(x).max()
    b, s = np.empty(len(x), np.uint8), 1
    for i, v in enumerate(x):
        if v > 0.03:
            s = 1
        elif v < -0.03:
            s = 0
        b[i] = s
    return b


def ds(x):
    b, acc, y = np.empty(len(x), np.uint8), 0.0, 0.0
    for i, v in enumerate(x * 0.8):
        acc += v - y
        y = 1.0 if acc > 0 else -1.0
        b[i] = y > 0
    return b


def escucha(bits, nombre):
    """Como sonaria: el clic, un paso bajo de 3,5 kHz y 44100 Hz."""
    y = bits.astype(np.float64) * 2 - 1
    y -= np.convolve(y, np.ones(256) / 256, "same")        # sin continua
    r = subprocess.run(["ffmpeg", "-v", "error", "-f", "f64le", "-ar", str(HZ), "-ac", "1", "-i", "-",
                        "-af", "lowpass=f=3500,volume=0.5", "-ar", "44100", "-y", nombre],
                       input=y.tobytes(), check=True)


def genera(audio=AUDIO, metodo=METODO):
    """Escribe out/voz.bin y out/voz_<metodo>.wav; devuelve los 0x5A0 bytes."""
    x = lee(audio)
    if INICIO + len(x) > CINTA:
        sys.exit("voz: %.2f s, caben %.2f s" % (len(x) / HZ, (CINTA - INICIO) / HZ))
    b = {"signo": signo, "ds": ds}[metodo](x)
    bits = np.ones(TOTAL, np.uint8)               # en silencio, el clic quieto (como la original)
    bits[INICIO:INICIO + len(b)] = b
    bits[CINTA:] = 0                              # lo que no lleva la cinta
    open(os.path.join(OUT, "voz.bin"), "wb").write(np.packbits(bits).tobytes())
    escucha(bits, os.path.join(OUT, "voz_%s.wav" % metodo))
    print("voz: %.2f s de voz (%s), out/voz.bin y out/voz_%s.wav" % (len(x) / HZ, metodo, metodo))
    return np.packbits(bits).tobytes()


if __name__ == "__main__":
    genera(*sys.argv[1:3])
