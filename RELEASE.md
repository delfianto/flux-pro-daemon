# fluxpro 0.1.1-1

Initial proper Arch Linux package release.

## Install

```bash
sudo pacman -U fluxpro-0.1.1-1-x86_64.pkg.tar.zst
```

## Package

- Package: `fluxpro`
- Version: `0.1.1-1`
- Architecture: `x86_64`
- Installs: /usr/bin/fluxpro
- Package group: `tc`

The package belongs to the `tc` group. To hold these locally built packages at their
installed version, add this to `/etc/pacman.conf`:

```ini
IgnoreGroup = tc
```

## Contents

- Registers the `fluxpro` systemd service and udev rule for the Antec Flux Pro display.
- Preserves local edits to `/etc/fluxpro.toml` across upgrades.
- Replaces the old `antec-flux-pro-daemon` / `flux-pro-daemon` packages; pacman prompts to remove them.

## Notes

If you have `antec-flux-pro-daemon` or `flux-pro-daemon` installed, save your settings before installing and copy them into `/etc/fluxpro.toml` afterwards.
