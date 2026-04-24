# PHP Service

- Runtime: PHP 8.3 CLI + ReactPHP
- Package manager: Composer
- Dependencies file: `composer.json`
- Source code: `index.php`

## Environment variables

- `DATABASE_URI`
- `REDIS_ENDPOINT`
- `PORT` (default `8080`)

## Run locally

```bash
composer install
DATABASE_URI="postgres://local" REDIS_ENDPOINT="redis://local" php index.php
```

## Automation

```bash
chmod +x script.bash
DATABASE_URI="postgres://local" REDIS_ENDPOINT="redis://local" ./script.bash
```
