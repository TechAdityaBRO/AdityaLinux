# Package management in Aditya Linux

Aditya Linux is Arch-based. The host package database and system updates are managed by **Pacman**. AUR support and Debian APT compatibility are separate workflows; they do not replace Pacman.

## Pacman (native host)

Use Pacman for the operating system, desktop, drivers and packages from configured Arch repositories:

```sh
sudo pacman -Syu
sudo pacman -S package-name
sudo pacman -Rns package-name
```

Avoid running partial upgrades. Update the system with `sudo pacman -Syu`.

## AUR with paru (optional)

The Arch User Repository contains community-maintained PKGBUILDs, not official binary packages. The Aditya Linux post-install process does **not** execute an AUR recipe automatically.

Install the optional helper as your normal user:

```sh
bash scripts/install-paru.sh
```

The script clones the `paru` AUR recipe, pauses so you can inspect its PKGBUILD and sources, and then invokes `makepkg` as the unprivileged user. Do not approve a recipe you have not reviewed. AUR packages are unofficial, can be malicious or break after upstream updates, and are used at your own risk.

After installation:

```sh
paru -S package-name
paru -Syu
```

## APT compatibility (Debian container)

The desktop setup installs Distrobox and Podman and registers an `apt` command. The first use creates a persistent Debian stable container:

```sh
apt update
apt search package-name
apt install package-name
apt remove package-name
apt shell
```

These commands run inside the Debian container. They do not install .deb packages into the Arch host, do not register Debian packages in Pacman, and do not provide host driver or system-library management. Use this for Debian userland applications and tools that work in a container.

Distrobox shares selected host resources, including the user's home directory, and is designed for integration rather than strong isolation. **Do not treat this container as a security boundary or run untrusted software in it.** Applications that need direct hardware access, special kernel features, system services, or full desktop integration may not work as expected.

## Troubleshooting

- **Pacman database / dependency issues:** use the Arch package manager and update the host with `sudo pacman -Syu`; do not mix Debian repositories into `/etc/pacman.conf`.
- **APT command missing:** rerun `sudo bash scripts/install-apt-compat.sh` from a checked-out Aditya Linux repository.
- **Podman/Distrobox startup failure:** check `podman info` and `distrobox list`; rootless Podman requires user-namespace support and valid subordinate UID/GID configuration on the host.
- **AUR build failure:** read the package comments and PKGBUILD, verify dependencies and upstream changes, and retry as a normal user. Never run `makepkg` as root.
