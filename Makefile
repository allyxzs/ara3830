CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3830-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3830 demo
grafico:
	./bin/ara3830 grafico assets/grafico.svg
serve:
	./bin/ara3830 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3830 demo
	./bin/ara3830 grafico /tmp/ara3830-grafico.svg
	diff assets/grafico.svg /tmp/ara3830-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3830-bin
clean:
	rm -f bin/ara3830-bin
