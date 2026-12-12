# Contributing

## Proposing a change

Open a pull request against `master` that explains the purpose and scope of the
change and lists the verification you ran.

## Branch naming

- Never push to `master`.
- Use `type/<kebab-desc>` for branch names, with a type of `feat`, `fix`,
  `docs`, `refactor`, `test`, or `chore`.

## Commit messages

No conventional prefixes (`feat:`, `fix:`, …). Write the subject in the past
tense, for example `Added rustfmt to the image`. Keep the subject under 72
characters and write no description body.

## Validation

- `make check` verifies the Markdown formatting and needs the prettier CLI (3.x)
  on `PATH`.
- A change to the image is verified with `make build` and `make smoke`, which
  build `ghcr.io/micromaniacs/rust:local` and run every bundled tool in it. Both
  need Docker; the build uses the `ARG` defaults, while CI uses the newest
  stable tool versions.

## Development

- Tool versions: CI discovers the newest stable Rust, rustup, Node.js, Prettier
  and protoc releases; the `ARG` defaults in the `Dockerfile` only apply to
  local builds.
- Format changed Markdown files with `make format` and changed YAML files with
  `npx prettier --write .github/`.
- CI rebuilds and pushes the image to GHCR daily at 03:00 UTC (also manually
  triggerable); no releases, tags are `latest` plus the Rust version: `1`,
  `1.98`, `1.98.1`.
