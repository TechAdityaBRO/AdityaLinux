# Aditya Linux security toolkit

Aditya Linux keeps the default live image lean. The optional toolkit is inspired by the defensive, network-analysis and system-auditing utilities commonly found in Kali Linux and BlackArch.

## Install the curated Arch package set

From the repository checkout on an installed Aditya Linux system:

```sh
sudo bash scripts/install-security-tools.sh
```

The profile uses packages from the official Arch Linux repositories:

- **Network visibility:** Nmap, tcpdump, Wireshark, traceroute, mtr and iperf3.
- **Network information:** BIND utilities, whois and ethtool.
- **System hardening and auditing:** AppArmor, Firejail and Lynis.
- **Malware scanning:** ClamAV.

This package set is optional so users can choose their disk usage and update burden. Package availability can change with Arch's rolling repositories; review pacman output before confirming an installation.

## BlackArch compatibility

BlackArch is a separate, unofficial pacman repository for Arch Linux, not a replacement base distribution. It contains a very large collection of separately maintained packages. Aditya Linux does **not** enable that repository automatically and does not install its entire package collection. If you need a specific BlackArch package, review the upstream security, signing and installation guidance first: [BlackArch architecture](https://www.blackarch.org/architecture) and [BlackArch installation guide](https://www.blackarch.org/install).

Kali Linux is Debian-based, so its package repositories are not configured on Aditya Linux. This project adopts selected categories and desktop ideas, not Kali's Debian packages.

## Responsible use

Use network discovery and security-audit tools only on devices, networks and applications you own or where you have explicit permission. Start with local practice environments and documentation. Aditya Linux is an experimental distribution, not a certified or fully audited security platform.
