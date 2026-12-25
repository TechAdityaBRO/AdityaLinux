# Package management and developer tools

Aditya Linux is Arch-based. **Pacman is the native host package manager** and remains responsible for the OS, drivers, desktop and system libraries. The other tools below serve distinct package ecosystems; they are not interchangeable and should not be mixed into the host package database.

## Pacman (native host)

```sh
sudo pacman -Syu
sudo pacman -S package-name
sudo pacman -Rns package-name
```

Avoid partial upgrades. Update the system with `sudo pacman -Syu`.

## AUR with paru (optional)

The Arch User Repository contains community-maintained PKGBUILDs, not official binary packages. Install the optional helper as your normal user:

```sh
bash scripts/install-paru.sh
paru -S package-name
paru -Syu
```

The installer pauses so you can inspect the PKGBUILD and sources before building. AUR packages are unofficial, may be malicious or break after upstream changes, and are not audited by Aditya Linux. Never run `makepkg` as root.

## APT compatibility (Debian container)

The desktop setup installs Distrobox and Podman and registers an `apt` command. The first use creates a persistent Debian stable container:

```sh
apt update
apt search package-name
apt install package-name
apt remove package-name
apt shell
```

APT runs inside the Debian container. It does not install .deb packages into the Arch host, register them with Pacman, or manage host drivers and system libraries. Distrobox is designed for host integration, not as a security boundary; do not run untrusted software in it.

## Python: pip and pipx

Python, pip and pipx are included in the desktop package set. Use a virtual environment for project dependencies:

```sh
python -m venv .venv
source .venv/bin/activate
python -m pip install package-name
```

Use pipx for standalone Python command-line applications:

```sh
pipx install application-name
pipx upgrade-all
```

Do not use `sudo pip` or install project dependencies into the system Python. Keep each project's dependencies in its own virtual environment.

## JavaScript: npm and pnpm

Node.js, npm and pnpm are included:

```sh
node --version
npm --version
pnpm --version

# npm project
npm install
npm run dev

# pnpm project
pnpm install
pnpm run dev
```

Use one package manager per project and commit its matching lockfile (`package-lock.json` for npm or `pnpm-lock.yaml` for pnpm). Do not mix lockfiles in the same project unless the project explicitly documents that workflow.

## Homebrew (optional Linuxbrew)

Homebrew supports Linux, including Arch-based systems, but it is an additional user-managed package ecosystem—not a replacement for Pacman. Install it only if you need formulae unavailable or unsuitable in the native repositories:

```sh
bash scripts/install-homebrew.sh
brew doctor
brew install package-name
```

The script downloads and runs Homebrew's official installer as the normal user. Homebrew uses `/home/linuxbrew/.linuxbrew` by default and adds its shell environment to Bash and Zsh configuration. Do not run `brew` with sudo. Avoid using Homebrew to replace core OS libraries or system packages managed by Pacman.

## Chocolatey (Windows only)

Chocolatey is a Windows package manager, not a native Linux package manager. It is **not installed in Aditya Linux** and cannot manage Arch packages. Use it on a separate Windows installation or in the Windows environment of a future Oreboot project. For Aditya Linux, use Pacman/AUR or the optional Linux-compatible tools above.

## Troubleshooting

- **Pacman dependency issues:** update the complete host with `sudo pacman -Syu`; do not add Debian repositories to `/etc/pacman.conf`.
- **APT command missing:** run `sudo bash scripts/install-apt-compat.sh` from the repository.
- **Podman/Distrobox startup failure:** inspect `podman info` and `distrobox list`; rootless Podman requires working user namespaces and subordinate UID/GID configuration.
- **pip says externally managed:** create and activate a project virtual environment, then use `python -m pip` inside it.
- **AUR build failure:** review the PKGBUILD, package comments and upstream sources; build as a normal user.
- **Homebrew PATH issue:** open a new terminal or run `eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"`, then `brew doctor`.
