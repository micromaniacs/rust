# rust

Docker image for building Rust applications in Forgejo/Gitea Actions CI.

Bundled tools:

- rust (with rustfmt and clippy)
- rustup
- protoc (installed from the upstream `protocolbuffers/protobuf` release rather
  than Debian's `protobuf-compiler`, with `include/google/protobuf` well-known
  types)
- cargo
- pkg-config + libssl-dev (OpenSSL headers for building crates like `openssl`)
- make
- node (npm, npx included)
- prettier
- git

## Image

Published to GHCR as `ghcr.io/micromaniacs/rust`:

- Tags: `latest`, major (e.g. `1`), major.minor (e.g. `1.99`) and the full
  version (e.g. `1.99.0`); all track the newest build, so an exact build is
  identified by its digest rather than by a tag
- Multi-arch: `linux/amd64` and `linux/arm64`
- Debian trixie slim based; CI always builds with the newest stable Rust,
  rustup, Node.js, Prettier and protoc releases; the `ARG` defaults in the
  `Dockerfile` only apply to local builds
- A daily CI build at 03:00 UTC (also manually triggerable) discovers the newest
  stable Rust, rustup, Node.js, Prettier and protoc releases and rebuilds and
  pushes the image. Untagged leftover image versions are deleted automatically
  by the workflow
- The `debian:trixie-slim` base image and the apt-installed packages (gcc,
  libc6-dev, libssl-dev, make, pkg-config, git, curl, unzip, ca-certificates)
  still track Debian trixie at build time

## Development

Run `make build` to build `ghcr.io/micromaniacs/rust:local` and `make smoke` to
run every bundled tool in it; `make check` verifies the Markdown formatting. See
[CONTRIBUTING.md](CONTRIBUTING.md).

## License

[MIT](LICENSE)
