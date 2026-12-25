# Homebrew Tap for Stroke

A [Homebrew](https://brew.sh) tap for [Stroke](https://stroke.click), the free, open source database client for PostgreSQL, MySQL, SQLite, MongoDB, Redis and 23 more.

## Install

```sh
brew install --cask stroke-app/tap/stroke
```

No Gatekeeper warnings and no manual `xattr`. Homebrew handles the quarantine flag for you.

## Update

```sh
brew upgrade --cask stroke
```

(Stroke also updates itself in-app.)

## Uninstall

```sh
brew uninstall --cask stroke
```

---

The cask here is kept in sync with the latest [Stroke release](https://github.com/stroke-app/stroke/releases) automatically by [`update-cask.yml`](.github/workflows/update-cask.yml).
