# Nuclear Bowls (Diabolic / Zigurat, 1986, MSX) - desensamblado
#
# La cinta lleva un cargador en BASIC guardado como texto y ocho ficheros BIN: la pantalla de carga (NB1), la voz
# (NB2), la busqueda de la RAM de la pagina 0 (NB3), la musica (NBMUSC), los dibujos y las salas (MOVDEC), el juego
# (MPDBPP), el arranque, el menu y los textos (STINPR) y el que lo coloca todo en su sitio (NB4).
#
# `make` extrae los bloques, traza el codigo, genera los listados y comprueba que al ensamblarlos y montar la cinta
# sale EXACTAMENTE la original, byte a byte.
#
# La cinta no se distribuye: hace falta en la raiz como nuclearbowls.tsx.

TSX   := nuclearbowls.tsx
SHA   := 5d806a966eee158ade85138bd282d3e581095d1285df87fda80e1a591ae1a3fb
SYMS  := work/msx.sym
PY    ?= python3
PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
MODS  := nb1 nb2 nb3 musica movdec mpdbpp stinpr nb4
# La BIOS de la maquina del emulador (tools/nb_run.py): la ROM de un Philips VG-8020 que trae openMSX.
NB_BIOS ?= C:/Users/Antxiko/Documents/openMSX/share/systemroms/vg8020_basic-bios1.rom
export NB_BIOS

.PHONY: all cinta extract trazado listados notas verify sanity test densidad clean imagenes musica gif web

all: verify sanity test

cinta:
	@if [ ! -f "$(TSX)" ]; then \
	  echo ""; echo "  Falta la cinta $(TSX), que este repositorio NO distribuye."; \
	  echo "  Es Nuclear Bowls (Diabolic / Zigurat, 1986) para MSX, en TSX; sha256:"; \
	  echo "      $(SHA)"; echo ""; exit 1; fi; \
	echo "$(SHA)  $(TSX)" | shasum -a 256 -c - >/dev/null 2>&1 || echo "  AVISO: $(TSX) no da el sha256 esperado"

extract: work/.extraido
work/.extraido: tools/tsx_parse.py tools/prepara.py | cinta
	@mkdir -p work
	$(PY) tools/tsx_parse.py $(TSX) extracted >/dev/null
	$(PY) tools/prepara.py
	@touch $@

# El juego se traza entero, como queda en memoria (src/juego.entries), y se reparte por modulos (tools/traza.py).
trazado: work/.trazado
work/.trazado: src/juego.entries $(wildcard src/*.nocode) $(wildcard src/nb*.entries) tools/traza.py tools/z80trace.py work/.extraido
	$(PY) tools/traza.py
	@touch $@

ORG_nb1    := 0x9088
ORG_nb2    := 0xC52C
ORG_nb3    := 0x8700
ORG_musica := 0x2000
ORG_movdec := 0x5BD0
ORG_mpdbpp := 0xA88B
ORG_stinpr := 0xDC00
ORG_nb4    := 0xF97F

TIT_nb1    := NUCLEAR BOWLS - MSX - NB1: la pantalla de carga y la voz (BLOAD en 0x9088)
TIT_nb2    := NUCLEAR BOWLS - MSX - NB2: la rutina que dice la voz (0xC52C)
TIT_nb3    := NUCLEAR BOWLS - MSX - NB3: la RAM de la pagina 0 y las dos copias (0x8700)
TIT_musica := NUCLEAR BOWLS - MSX - NBMUSC: la musica (se ejecuta en 0x2000)
TIT_movdec := NUCLEAR BOWLS - MSX - MOVDEC: los dibujos (en 0x5BD0)
TIT_mpdbpp := NUCLEAR BOWLS - MSX - MPDBPP: las salas y el juego (en 0xA88B)
TIT_stinpr := NUCLEAR BOWLS - MSX - STINPR: arranque, menu, musica y textos (en 0xDC00)
TIT_nb4    := NUCLEAR BOWLS - MSX - NB4: coloca los ficheros y arranca el juego (0xF97F)

src/%.asm: work/.trazado src/%.notes tools/mkasm.py
	$(PY) tools/mkasm.py work/$*.raw $(ORG_$*) work/$*.trace.json src/$*.notes $(SYMS) $@ "$(TIT_$*)"

listados: $(foreach m,$(MODS),src/$(m).asm)

notas:
	$(PY) tools/datos.py
	$(PY) tools/anota.py

verify: listados
	@for m in $(MODS); do sh tools/verify_build.sh src/$$m.asm work/$$m.raw 0 || exit 1; done
	$(PY) tools/monta_cinta.py

sanity: trazado
	@echo "=================================================================="
	@echo " ningun byte declarado como datos puede salir como codigo"
	@echo "=================================================================="
	@$(PY) tools/check_datos_como_codigo.py work src
	@echo "=================================================================="
	@echo " ni un byte de la cinta sin asignar"
	@echo "=================================================================="
	@$(PY) tools/presupuesto.py work src

densidad:
	@for m in nb1 nb2 nb3 nb4 mpdbpp stinpr; do echo "== $$m"; $(PY) tools/densidad.py src/$$m.asm; done

test:
	@$(PY) -m unittest discover -s tests -v

clean:
	rm -rf extracted work/*.trace.json work/*.blocks work/*.raw work/.extraido work/.trazado

imagenes: work/.extraido
	$(PYIMG) tools/imagenes.py docs/imagenes

gif: work/.extraido
	$(PYIMG) tools/gifs.py docs/imagenes

musica: work/.extraido
	$(PYIMG) tools/musica.py docs/musica

JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf work/_site
	$(JEKYLL) build -s docs -d work/_site
	python3 tools/check_enlaces.py work/_site
