# F-1 Spirit 3D Special (Konami, 1988, MSX2+) - desensamblado de los tres discos
#
# El orden de las cosas: sacar los modulos de codigo de los discos (tools/modulos.py:
# los discos no tienen ficheros, cada modulo es un tramo de sectores que el cargador lee
# a una direccion fija) -> trazar el flujo de todos a la vez, cruzando las llamadas de uno
# a otro y sembrando lo que se vio ejecutarse (tools/cruce.py, src/*.vivo) -> generar el
# listado de cada modulo -> comprobar que cada uno vuelve a dar sus bytes y que con ellos
# salen los tres discos enteros (sha1).
#
# Los discos no se distribuyen. Hacen falta como disk/disco1.dsk (Opening Disk),
# disk/disco2.dsk (Game Disk A) y disk/disco3.dsk (Game Disk B); `make comprueba`
# verifica los sha1.

SRC      = src
WORK     = work
TITULO   = F-1 Spirit 3D Special - Konami (1988) - MSX2+ - tres discos de 720 KB

MODULOS  = arr1 carg1 pre1 son1 tit1 intro1 demo1a demo1b arr2 arr3 carg2 pre2 son2fm son2 tit2 juego2 carr3a carr3b res3

# Donde se ejecuta cada modulo: la misma tabla que `python3 tools/modulos.py lista`
# (un test lo comprueba); copiada aqui para no lanzar python 19 veces.
ORG_arr1   = 0xC000
ORG_carg1  = 0x8000
ORG_pre1   = 0x4000
ORG_son1   = 0x9000
ORG_tit1   = 0x0200
ORG_intro1 = 0x0200
ORG_demo1a = 0x0200
ORG_demo1b = 0x4000
ORG_arr2   = 0xC000
ORG_arr3   = 0xC000
ORG_carg2  = 0x8000
ORG_pre2   = 0x4000
ORG_son2fm = 0x9000
ORG_son2   = 0x9000
ORG_tit2   = 0x0200
ORG_juego2 = 0x0200
ORG_carr3a = 0x0200
ORG_carr3b = 0x4000
ORG_res3   = 0x0800
ORG      = $(ORG_$(1))

all: listado verify test

comprueba:
	@sha1sum -c tools/discos.sha1

trace: $(WORK)/.trazado
$(WORK)/.trazado: tools/cruce.py tools/modulos.py tools/z80trace.py \
                  $(wildcard $(SRC)/*.nocode) $(wildcard $(SRC)/*.entries) $(wildcard $(SRC)/*.vivo) \
                  disk/disco1.dsk disk/disco2.dsk disk/disco3.dsk
	python3 tools/cruce.py
	@touch $@
$(foreach m,$(MODULOS),$(WORK)/$(m).trace.json $(WORK)/$(m).bin): $(WORK)/.trazado ;

huecos:
	@python3 tools/huecos.py --min 4

define REGLA_LISTADO
$(SRC)/f1_$(1).asm: $(WORK)/$(1).trace.json $(SRC)/$(1).notes tools/mkasm.py
	python3 tools/mkasm.py $(WORK)/$(1).bin $(call ORG,$(1)) $(WORK)/$(1).trace.json \
	        $(SRC)/$(1).notes $(WORK)/msx.sym $(SRC)/f1_$(1).asm \
	        "$(TITULO) - $(1) (se ejecuta en $(call ORG,$(1)))"
endef
$(foreach m,$(MODULOS),$(eval $(call REGLA_LISTADO,$(m))))

listado: $(foreach m,$(MODULOS),$(SRC)/f1_$(m).asm)

# La prueba que decide si el desensamblado es fiable: cada modulo reensambla a sus
# bytes, y con ellos salen los tres discos enteros (sha1).
verify:
	@for m in $(MODULOS); do \
	  sh tools/verify_build.sh $(SRC)/f1_$$m.asm $(WORK)/$$m.bin \
	     `python3 tools/modulos.py org $$m` $(WORK)/$$m.out.bin > $(WORK)/verify_$$m.log 2>&1 \
	     || { cat $(WORK)/verify_$$m.log; exit 1; }; \
	done
	@echo "OK: los $(words $(MODULOS)) modulos reensamblan byte a byte"
	@python3 tools/rehace_dsk.py $(WORK)

sanity:
	@for m in $(MODULOS); do \
	  python3 tools/check_trace.py $(WORK)/$$m.trace.json $(SRC)/$$m.nocode | tail -1 || exit 1; \
	done

densidad:
	@for m in $(MODULOS); do \
	  echo "-- $$m"; python3 tools/densidad.py $(SRC)/f1_$$m.asm | tail -2; \
	done

test:
	@python3 -m unittest discover -s tests -v

# La web: las paginas son .md (docs/ y docs/es/) que GitHub Pages pasa por Jekyll; aqui se escriben
# la configuracion y las plantillas (tools/jekyll.py), la portada (tools/make_web.py) y se prueba
# la conversion en local con los enlaces comprobados. Las imagenes de docs/imagenes salen de
# tools/gif.py, foto.py, yjk.py, circuitos.py y boxes_gif.py sobre partidas de tools/f1run.py.
JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll

web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

clean:
	rm -f $(WORK)/.trazado $(WORK)/*.trace.json $(WORK)/*.blocks $(WORK)/*.out.bin $(WORK)/verify_*.log \
	      $(WORK)/reensamblado*.dsk $(WORK)/pasmo.err

.PHONY: all comprueba trace huecos listado verify sanity densidad test clean web
