.DEFAULT_GOAL := help
.PHONY: help install css build server clean

help: ## Toon alle beschikbare Make-targets
	@echo "Beschikbare targets:"
	@awk 'BEGIN {FS = ":.*## "} /^[a-zA-Z_-]+:.*?## / {printf "  \033[36m%-10s\033[0m %s\n", $$1, $$2}' $(MAKEFILE_LIST)

install: ## Installeer Node/Tailwind-afhankelijkheden
	npm install

css: ## Compileer Tailwind CSS (geminificeerd)
	npx tailwindcss -i ./assets/css/input.css -o ./assets/css/main.css --minify

build: css ## Bouw de volledige statische site naar public/
	hugo --printPathWarnings --minify

server: ## Start Hugo dev-server met live Tailwind watcher (incl. drafts)
	@npx tailwindcss -i ./assets/css/input.css -o ./assets/css/main.css
	@npx tailwindcss -i ./assets/css/input.css -o ./assets/css/main.css --watch=always < /dev/null & \
	TW_PID=$$!; \
	trap 'kill $$TW_PID 2>/dev/null || true' EXIT INT TERM; \
	echo "Tailwind watcher gestart (PID $$TW_PID)"; \
	hugo server -D --bind 0.0.0.0

clean: ## Verwijder gegenereerde build-bestanden
	rm -rf public/ assets/css/main.css
