PORT ?= 8000

.PHONY: start build test

start:
	python3 -m http.server $(PORT)

build:
	./scripts/build.sh
	@echo "index.html rebuilt from projects.json"

test:
	@jq empty projects.json && echo "projects.json OK"
	@tmp=$$(mktemp); ./scripts/build.sh $$tmp; \
	if diff -q index.html $$tmp >/dev/null; then \
		rm -f $$tmp; echo "index.html in sync with projects.json"; \
	else \
		diff index.html $$tmp; rm -f $$tmp; \
		echo "index.html is stale — run 'make build'"; exit 1; \
	fi
