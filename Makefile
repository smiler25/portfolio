PORT ?= 8000

.PHONY: start test

start:
	python3 -m http.server $(PORT)

test:
	jq empty projects.json
	@echo "projects.json OK"
