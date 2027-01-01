# haku-arch

Fábrica oficial de paquetes pacman firmados con GPG para `[haku-arch]`.

## Estructura

- `pkgbuilds/<paquete>/`: un directorio por paquete (`PKGBUILD` y sidecars).
- `bin/`: scripts de publicación (`release`, `pin-omarchy`, `prune-assets`) y utilidades (`bin/lib/`).
- `config/`: manifiesto de sincronización automática (`sync-arch-pkgbuilds.json`).
- `keys/`: clave pública GPG de firma (`haku-arch.pub.asc`, fingerprint `14EDEAC8B295BB30CA6249A9E954119B629B58F6`).
- `test/`: pruebas de regresión de la fábrica.
- `docs/adr/`: decisiones de arquitectura.
- Rama `main`: fuentes (PKGBUILDs, scripts, workflows).
- Rama `gh-pages`: repositorio pacman publicado (`https://haku-os.github.io/haku-arch/stable/$arch`).
- Release `pkg-stable`: assets mayores a 90 MiB (`https://github.com/haku-os/haku-arch/releases/download/pkg-stable`).

## Uso en `/etc/pacman.conf`

```ini
[haku-arch]
SigLevel = Required DatabaseOptional
Server = https://haku-os.github.io/haku-arch/stable/$arch
Server = https://github.com/haku-os/haku-arch/releases/download/pkg-stable
```

## Cómo publicar

- Cambiá un PKGBUILD en `pkgbuilds/` vía PR (CI corre dry-run); al hacer merge a `main`, CI firma y publica `[haku-arch]` de forma 100% idempotente.
- Fallback local: `GPG_KEY_ID=<id> PAGES_DIR=<checkout gh-pages> bin/release --publish` (docker o podman).
