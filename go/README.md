# Go Service

- Runtime: Go 1.22
- Package manager: Go modules
- Dependencies file: `go.mod`
- Source code: `main.go`

## Environment variables

- `DATABASE_URI`
- `REDIS_ENDPOINT`
- `PORT` (default `8080`)

## Run locally

```bash
DATABASE_URI="postgres://local" REDIS_ENDPOINT="redis://local" go run main.go
```

## Automation

```bash
chmod +x script.bash
DATABASE_URI="postgres://local" REDIS_ENDPOINT="redis://local" ./script.bash
```
