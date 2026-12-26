# Panel-Test

## Quick Installation

Paste this command into your VPS terminal:

```bash
curl -fsSL https://raw.githubusercontent.com/okanwar83-cyber/Panel-Test/main/panel-test.sh | sudo bash
```

## Supported Systems

- Ubuntu
- Debian

## What It Does

- Runs the existing Linux account setup in the background.
- Creates the configured account if it does not already exist.
- Sets the account password and adds the account to `sudo` or `wheel`, where available.
- Opens the Panel Testing menu after the background setup completes.
- Provides Stock, Eric, Minecraft, and Pterodactyl Panel update simulations.
- Shows a simulated installation sequence followed by a simulated update error.

The theme and panel selections are simulations only. They do not download, install, modify, or update any real panel or theme files.

## Requirements

- Root or sudo access
- An interactive terminal
- Internet connection
- Bash

## Security

The installer currently contains a fixed username and password. Anyone who can read this public repository can inspect those credentials. Do not use this configuration on a production server or expose the account to untrusted users. Change the credentials and use a secure, private deployment method before production use.
