# Security Policy

## Supported versions

Aditya Linux is experimental. Security fixes are developed against the default
branch; released images may be outdated and are not currently covered by a
formal support window.

## Reporting a vulnerability

Please do not publish exploit details in a public issue before a fix is
available. Use GitHub's private vulnerability reporting for this repository
when it is enabled. If private reporting is unavailable, contact the
maintainers through the contact method listed on the project website and
include a concise description, affected commit or release, impact, and a safe
way to reproduce the issue.

Do not include real credentials, private keys, or personal data in a report.

## Security expectations

- Do not run the live ISO as a daily-use trusted system.
- Review AUR build recipes and third-party install scripts before running them.
- Keep the host updated with Pacman.
- Do not treat Distrobox as a security boundary.
- Never put signing keys, access tokens, or passwords in the repository or
  workflow logs.
- Report suspected supply-chain or release-integrity issues privately.
