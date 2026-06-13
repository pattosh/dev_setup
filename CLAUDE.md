# Project Rules

## Installing dependencies

When a script needs to install a package, use this priority order:

1. `apt` / `apt-get`
2. Install from source (e.g. `git clone` + build)

Do not use any other package manager (brew, dnf, snap, etc.) unless explicitly requested.
