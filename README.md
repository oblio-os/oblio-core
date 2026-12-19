# oblio-core

Oblio's base system, as Debian packages:

| Package | Is |
|---|---|
| `oblio-core` | the base system: pulls in everything below, plus Oblio's system settings |
| `oblio-update` | `oblio-update`, the update command, and the "updates are waiting" check |
| `oblio-rollback` | `oblio-rollback` and the boot menu's "Go back to before an update": undo an update, even one that doesn't start |
| `oblio-branding` | the system's name: Oblio where people read it, Debian 13 for programs that ask |
| `oblio-keyring` | the Oblio Archive Key, which apt checks Oblio's packages with |
| `oblio-apt-source` | Oblio's package archive as an apt source (`/etc/apt/sources.list.d/oblio.sources`) |
| `oblio-printing`, `oblio-firmware-updates`, `oblio-controllers`, `oblio-tablets`, `oblio-devtools` | groups of Debian packages |

## Building

`tools/deb-build` builds the packages in a fresh Debian 13 container and checks them with lintian; any lintian
error or warning fails. The packages land in `build/`. Needs Docker.

## Releasing

1. Add a `debian/changelog` entry with the new version.
2. Push a tag `v` + that version (`~` written as `_`, `:` as `%`): `git tag v0.2 && git push origin v0.2`.

CI builds the packages and publishes a GitHub release with them. The release notes hold the lines that put them
into a channel of [oblio-archive](https://github.com/oblio-os/oblio-archive).

## License

GPL-3.0-or-later.
