.DEFAULT_GOAL := help

# build and smoke need Docker and pull base images from registries. The
# format targets require the prettier CLI (3.x) on PATH; printWidth and
# proseWrap come from .prettierrc.
IMAGE := ghcr.io/micromaniacs/rust
SMOKE := rustc --version && cargo --version && rustfmt --version \
	&& cargo clippy --version && protoc --version \
	&& node --version && npm --version && npx --version \
	&& prettier --version && git --version && make --version \
	&& pkg-config --version

.PHONY: help
help: ## Show available targets
	@awk 'BEGIN { FS = "## " } /^[a-zA-Z0-9_-]+:.* ##/ \
	{ sub(/:.*/, "", $$1); printf "  %-16s %s\n", $$1, $$2 }' $(MAKEFILE_LIST)

.PHONY: build
build: ## Build the local image tagged local
	docker build -t $(IMAGE):local .

.PHONY: smoke
smoke: ## Run every bundled tool in the local image
	docker run --rm $(IMAGE):local sh -c '$(SMOKE)'

.PHONY: format
format: ## Rewrite every Markdown file with Prettier
	prettier --write "**/*.md"

.PHONY: format-check
format-check: ## Verify Markdown formatting without changing files
	prettier --check "**/*.md"

.PHONY: check
check: format-check ## Run every gate that needs no Docker: format-check
