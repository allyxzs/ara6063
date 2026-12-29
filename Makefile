CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara6063-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara6063 demo
grafico:
	./bin/ara6063 grafico assets/grafico.svg
serve:
	./bin/ara6063 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara6063 demo
	./bin/ara6063 grafico /tmp/ara6063-grafico.svg
	diff assets/grafico.svg /tmp/ara6063-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara6063-bin
clean:
	rm -f bin/ara6063-bin
