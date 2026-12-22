CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3849-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3849 demo
grafico:
	./bin/ara3849 grafico assets/grafico.svg
serve:
	./bin/ara3849 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3849 demo
	./bin/ara3849 grafico /tmp/ara3849-grafico.svg
	diff assets/grafico.svg /tmp/ara3849-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3849-bin
clean:
	rm -f bin/ara3849-bin
