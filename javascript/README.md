# JavaScript Service

## Runtime / Package manager / Dependencies / Source

- Runtime: Node.js 22
- Package manager: npm
- Dependencies file: `package.json`
- Source code: `src/index.js`

## Environment variables

- `DATABASE_URI`
- `REDIS_ENDPOINT`
- `PORT` (default `8080`)

## Run locally

```bash
npm install
DATABASE_URI="postgres://local" REDIS_ENDPOINT="redis://local" npm start
```

## Build and run container

```bash
docker build -t js-config-service:latest .
docker run --rm -p 8080:8080 \
  -e DATABASE_URI="postgres://local" \
  -e REDIS_ENDPOINT="redis://local" \
  js-config-service:latest
```

## Automation script

```bash
chmod +x script.bash
DATABASE_URI="postgres://local" REDIS_ENDPOINT="redis://local" ./script.bash
```

## Docs

- `docs/dockerfile-diagram.md`
- `docs/script-diagram.md`
- `docs/architecture-diagram.md`
