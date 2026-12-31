# Password-manager compatibility data

Aditya Linux can provide a local, read-only copy of the public [Apple Password Manager Resources](https://github.com/apple/password-manager-resources) dataset for compatible password-manager applications.

The upstream project publishes website-specific password generation rules, shared-credential relationships, change-password URLs, two-factor authentication quirks, and browser-extension distribution information. It is compatibility metadata, not a password vault and not a source of user credentials.

## Update the local dataset

Run as root:

```sh
sudo bash scripts/update-password-manager-resources.sh
```

The updater downloads the selected JSON resources over HTTPS, validates that each file is a JSON object, and atomically replaces the previous dataset under:

```
/usr/share/aditya/password-manager-resources/
```

## Safety and scope

- The dataset is public metadata; it does not contain account passwords.
- Shared-credential mappings must never cause credentials to be released automatically to another site. A password manager must keep origin scoping and require explicit user review.
- Password rules are website-specific compatibility hints. They do not replace a website's current requirements or the standard password-rules attribute.
- This integration does not install a password manager, store secrets, or enable automatic form filling.
- Upstream changes should be reviewed before using this data in a credential provider or browser.

The resource data remains under its upstream license and attribution. See the upstream repository for its current license and contribution rules.
