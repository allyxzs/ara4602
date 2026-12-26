CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4602-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4602 demo
grafico:
	./bin/ara4602 grafico assets/grafico.svg
serve:
	./bin/ara4602 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4602 demo
	./bin/ara4602 grafico /tmp/ara4602-grafico.svg
	diff assets/grafico.svg /tmp/ara4602-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4602-bin
clean:
	rm -f bin/ara4602-bin
