# rust

A Docker image for building Rust applications in Forgejo/Gitea Actions CI. The
bundled tool set and the image tags are in [README.md](README.md); the
contributor workflow is in [CONTRIBUTING.md](CONTRIBUTING.md).

## Working in this repository

- Tool versions are discovered by the `docker` workflow on every build (Rust,
  rustup, Node.js, Prettier, protoc) and passed as build args; the `ARG`
  defaults in the `Dockerfile` only apply to local builds.
- The `Smoke test image` step of `.github/workflows/docker.yml` runs every
  bundled tool in the pushed image; keep `make smoke` in step with it.

## Checks

- `make check` verifies the Markdown formatting and needs the prettier CLI (3.x)
  on `PATH`. Format changed Markdown files with `make format` and changed YAML
  files with `npx prettier --write .github/`.
- `make build` and `make smoke` build `ghcr.io/micromaniacs/rust:local` and run
  every bundled tool in it; both need Docker and the build pulls base images.

## Git boundaries

- Commit, push, and tag only on the user's explicit request. There are no
  releases: image tags come from the `docker` workflow, never from git tags.
