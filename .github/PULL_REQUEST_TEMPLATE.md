## Summary

Describe the change and its motivation.

## Verification

- [ ] `docker build -t image .`
- [ ] `docker run --rm image:latest sh -c 'rustc --version && cargo --version && rustfmt --version && cargo clippy --version && protoc --version && node --version && npm --version && npx --version && prettier --version && git --version && make --version && pkg-config --version'`

Include relevant output and explain any checks that were not run.
