# Working on fluxpro

This Linux daemon drives the Antec Flux Pro temperature display. Run Cargo
directly from the repository root. The package and binary are named `fluxpro`.

## Rust builds

- Use `cargo check --locked` for quick feedback and `cargo build --locked` for a development binary.
- Use `cargo build --locked --profile fast` for an incremental optimized build without LTO in `target/fast/`.
- Use `cargo build --locked --release` for production. Packaging instructions are in the README.

Keep CPU and linker flags in Cargo configuration. Switching `RUSTFLAGS`
between commands can force a rebuild. For slow builds, start with
`cargo build --timings` and check `sccache --show-stats` when available.

In the shared checkout, local dev and test builds use incremental compilation.
The 20 GiB limit applies only to `sccache`. Weekly cleanup removes
incremental state after 7 days without writes and other intermediates after
30 days. Avoid routine `cargo clean` calls so the next build can reuse work.

## Validation

```sh
cargo fmt --all -- --check
cargo clippy --locked --all-targets -- -D warnings
cargo test --locked --all-targets
cargo run --locked -- --config packaging/fluxpro.toml --check-config
```

Use `--read-once` for a separate sensor check. Leave the running USB service
alone during ordinary build and config checks.
