CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4980-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4980 demo
grafico:
	./bin/ara4980 grafico assets/grafico.svg
serve:
	./bin/ara4980 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4980 demo
	./bin/ara4980 grafico /tmp/ara4980-grafico.svg
	diff assets/grafico.svg /tmp/ara4980-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4980-bin
clean:
	rm -f bin/ara4980-bin
