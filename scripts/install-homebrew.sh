#!/usr/bin/env bash
set -Eeuo pipefail

if [[ "$EUID" -eq 0 ]]; then
  echo "Do not run the Homebrew installer as root. Run it as your normal desktop user." >&2
  exit 1
fi

for command_name in curl git; do
  command -v "$command_name" >/dev/null 2>&1 || {
    echo "Missing prerequisite: $command_name. Install it with: sudo pacman -S --needed $command_name" >&2
    exit 1
  }
done

if [[ -x /home/linuxbrew/.linuxbrew/bin/brew ]]; then
  echo "Homebrew is already installed at /home/linuxbrew/.linuxbrew."
  exit 0
fi

installer="$(mktemp)"
trap 'rm -f -- "$installer"' EXIT

echo "Downloading the official Homebrew installer..."
curl --fail --location --silent --show-error \
  https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh \
  --output "$installer"

echo "Running the official Homebrew installer. Review its prompts carefully."
NONINTERACTIVE=1 /bin/bash "$installer"

brew_bin="/home/linuxbrew/.linuxbrew/bin/brew"
if [[ ! -x "$brew_bin" ]]; then
  echo "Homebrew installer finished without the expected brew executable: $brew_bin" >&2
  exit 1
fi

shell_line='eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"'
for rc_file in "$HOME/.bashrc" "$HOME/.zshrc"; do
  touch "$rc_file"
  if ! grep -Fqx "$shell_line" "$rc_file"; then
    printf '\n# Homebrew environment\n%s\n' "$shell_line" >> "$rc_file"
  fi
done

eval "$("$brew_bin" shellenv)"
echo "Homebrew installed. Open a new terminal or run: brew doctor"
