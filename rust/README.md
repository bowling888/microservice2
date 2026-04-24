# Rust Service

- Runtime: Rust binary (Actix Web)
- Package manager: Cargo
- Dependencies file: `Cargo.toml`
- Source code: `src/main.rs`

## Environment variables

- `DATABASE_URI`
- `REDIS_ENDPOINT`
- `PORT` (default `8080`)

## Run locally

```bash
DATABASE_URI="postgres://local" REDIS_ENDPOINT="redis://local" cargo run
```

## Automation

```bash
chmod +x script.bash
DATABASE_URI="postgres://local" REDIS_ENDPOINT="redis://local" ./script.bash
```
