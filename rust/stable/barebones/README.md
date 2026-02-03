# Rust Stable Barebones

Minimal Rust stable environment with Cargo.

## What's Included

- Rust stable toolchain
- Cargo package manager
- rustc compiler

## VS Code Extensions

- rust-analyzer (Language server)
- CodeLLDB (Debugger)
- crates (Cargo.toml support)

## Usage

### New Project

```bash
cargo new my-project
cd my-project
cargo run
```

### New Library

```bash
cargo new my-lib --lib
```

### Build Commands

```bash
cargo build          # Debug build
cargo build --release # Release build
cargo test           # Run tests
cargo check          # Fast compile check
cargo doc --open     # Generate and open docs
```

## Adding Dependencies

Edit `Cargo.toml` or use:

```bash
cargo add serde
cargo add tokio --features full
```

## Installing Tools

```bash
rustup component add rustfmt clippy
cargo install cargo-watch
```
