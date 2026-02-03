# Rust Nightly Barebones

Rust nightly toolchain for bleeding-edge features.

## What's Included

- Rust nightly toolchain
- Cargo package manager

## When to Use Nightly

- Using unstable features (`#![feature(...)]`)
- Testing upcoming language changes
- Using nightly-only crates
- Contributing to Rust itself

## Usage

Enable unstable features in `main.rs` or `lib.rs`:

```rust
#![feature(async_closure)]
#![feature(generic_const_exprs)]
```

## Updating Nightly

```bash
rustup update nightly
```

## Note

For production code, prefer the stable toolchain. Nightly features may change or be removed.
