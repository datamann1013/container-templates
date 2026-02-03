# Rust Stable Full

Complete Rust development environment with common tools.

## What's Included

### Rust Components
- Rust stable toolchain
- rustfmt (code formatter)
- clippy (linter)
- rust-src (for rust-analyzer)
- rust-analyzer (latest)

### Cargo Tools
- cargo-watch (auto-rebuild on file changes)
- cargo-edit (add/remove/upgrade dependencies)
- cargo-expand (macro expansion)

### System Libraries
- OpenSSL development headers
- PostgreSQL client libraries
- SQLite development headers

## VS Code Extensions

- rust-analyzer
- CodeLLDB (Debugger)
- crates (Cargo.toml management)
- Even Better TOML

## Usage

### Development with Auto-Reload

```bash
cargo watch -x run
cargo watch -x test
cargo watch -x "run -- --some-arg"
```

### Managing Dependencies

```bash
cargo add serde --features derive
cargo add tokio --features full
cargo rm unused-crate
cargo upgrade
```

### Macro Expansion

```bash
cargo expand
cargo expand my_module
```

## Common Crate Stacks

### Web Server (Actix)
```bash
cargo add actix-web actix-rt
cargo add serde --features derive
cargo add serde_json
```

### Async Runtime (Tokio)
```bash
cargo add tokio --features full
cargo add async-trait
```

### CLI Application
```bash
cargo add clap --features derive
cargo add anyhow thiserror
```

## Formatting & Linting

```bash
cargo fmt          # Format code
cargo clippy       # Lint code
cargo clippy --fix # Auto-fix warnings
```
