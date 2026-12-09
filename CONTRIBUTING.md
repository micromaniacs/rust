# Contributing

## Branching

- Never push to `master`.
- Branch from `master`: `git checkout -b feat/<topic>`.
- Commit messages: no conventional prefixes (`feat:`, `fix:`, …), past tense —
  e.g. `Added rustfmt to the image`, `Fixed the smoke test`.

## Development

- Tool versions: CI discovers the newest stable rust, rustup, node, prettier
  and protoc releases; the `ARG` defaults in the `Dockerfile` only apply to
  local builds.
- Format changed Markdown and YAML files with Prettier:

  ```sh
  npx prettier --write README.md CONTRIBUTING.md .github/
  ```

- Build and test locally before pushing:

  ```sh
  docker build -t ghcr.io/micromaniacs/rust:local .
  docker run --rm ghcr.io/micromaniacs/rust:local sh -c 'rustc --version && cargo --version && rustfmt --version && cargo clippy --version && protoc --version && node --version && npm --version && npx --version && prettier --version && git --version && make --version && pkg-config --version'
  ```

- CI rebuilds and pushes the image to GHCR daily at 03:00 UTC (also manually
  triggerable); no releases, tags are `latest` plus the rust version:
  `1`, `1.98`, `1.98.1`.
