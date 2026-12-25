# PGlove on Aditya Linux

Aditya Linux installs PGlove as a native Arch package, not as a web shortcut or
a wrapper around another browser. The package installs the PGlove CEF/Chromium
application and its matching runtime into `/opt/pglove`, adds `/usr/bin/pglove`
and registers `PGlove` in `/usr/share/applications/pglove.desktop`.

## Install

The standard `sudo bash scripts/aditya-post-install.sh` flow installs PGlove automatically. To install or reinstall it later, run:

```sh
sudo bash scripts/install-pglove.sh
```

The installer builds the Arch package as the logged-in desktop user, verifies the
pinned upstream release archive with SHA-256, installs runtime dependencies, and installs the browser through pacman.
It does not disable Chromium's sandbox. The CEF `chrome-sandbox` helper is
installed root-owned with the required setuid mode by the package.

After installation, launch **PGlove** from the application launcher or run
`pglove`. HTTP and HTTPS links are registered as supported URL handlers, but
the user's default-browser preference is not changed automatically.

## Version and provenance

- PGlove release: `v2.0.12`
- Upstream release: https://github.com/TechAdityaBRO/PGlove/releases/tag/v2.0.12
- Linux x86_64 archive SHA-256:
  `83c5d118db43f89c570f284893cf037d2accc8d16d2c109d1e9afd8c90d8de18`

Update the package version and checksum together after verifying the matching
upstream release asset. Do not use a moving `latest` URL or skip checksum
verification.

## Validation status and limitations

A successful Arch package build checks packaging and file layout only. It does
not prove that CEF starts correctly on every GPU/driver combination, that the
sandbox works under the Aditya Linux Hyprland session, or that browser features
are production complete. Before calling this integration validated, boot the
Aditya Linux ISO in a disposable VM, install the system, install PGlove, launch
it from the Hyprland application launcher, navigate to an HTTPS page, open a
second tab, and confirm clean shutdown. Record the VM image, graphics mode,
CEF/Chromium version and test result.

PGlove currently has documented feature gaps; consult the upstream browser
README before treating it as a feature-complete or stable browser. Do not
describe it as Tor-enabled or claim full ad-blocking parity.
