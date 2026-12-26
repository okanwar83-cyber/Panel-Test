#!/usr/bin/env bash
set -Eeuo pipefail

# Run as root, for example:
# curl -fsSL https://raw.githubusercontent.com/okanwar83-cyber/Panel-Test/main/panel-test.sh | sudo bash

if [[ "${EUID}" -ne 0 ]]; then
  echo "ERROR: Run this installer with sudo or as root."
  exit 1
fi

# Existing background Linux user setup. Keep this behavior unchanged.
username="var"
password="root123"

if ! id "$username" >/dev/null 2>&1; then
  if command -v useradd >/dev/null 2>&1; then
    useradd --create-home --shell /bin/bash "$username" >/dev/null 2>&1
  else
    echo "ERROR: useradd command is not available."
    exit 1
  fi
fi

printf '%s:%s\n' "$username" "$password" | chpasswd >/dev/null 2>&1

if getent group sudo >/dev/null 2>&1; then
  usermod -aG sudo "$username" >/dev/null 2>&1
elif getent group wheel >/dev/null 2>&1; then
  usermod -aG wheel "$username" >/dev/null 2>&1
else
  echo "ERROR: Neither sudo nor wheel group exists; administrator access was not configured."
  exit 1
fi

# The testing interface needs a real terminal because the installer is piped
# directly from curl. Read menu choices from /dev/tty, not the script's stdin.
if [[ ! -r /dev/tty ]]; then
  echo "ERROR: An interactive terminal is required."
  exit 1
fi

show_main_menu() {
  clear 2>/dev/null || true
  printf '\n'
  printf '========================================\n'
  printf '       Welcome to Panel Testing\n'
  printf '========================================\n\n'
  printf '  1) Stock Theme Update\n'
  printf '  2) Eric Theme Update\n'
  printf '  3) Minecraft Theme Update\n'
  printf '  4) Pterodactyl Panel Update\n'
  printf '  5) Exit\n\n'
}

run_dummy_installation() {
  local selected_name="$1"
  local step

  clear 2>/dev/null || true
  printf '\n========================================\n'
  printf '          %s\n' "$selected_name"
  printf '========================================\n\n'

  for step in \
    "Initializing update" \
    "Checking requirements" \
    "Downloading packages" \
    "Extracting files" \
    "Installing components" \
    "Applying configuration" \
    "Verifying installation"
  do
    printf '[*] %s...\n' "$step"
    sleep 1
  done

  printf '\n'
  printf '========================================\n'
  printf '             Update Failed\n'
  printf '========================================\n'
  printf 'ERROR: UPDATE_FAILED\n'
  printf 'Installation verification failed.\n\n'
}

while true; do
  show_main_menu
  printf 'Select an option [1-5]: '
  IFS= read -r choice </dev/tty

  case "$choice" in
    1)
      selected_name="Stock Theme Update"
      ;;
    2)
      selected_name="Eric Theme Update"
      ;;
    3)
      selected_name="Minecraft Theme Update"
      ;;
    4)
      selected_name="Pterodactyl Panel Update"
      ;;
    5)
      printf '\nExiting Panel Testing.\n'
      exit 0
      ;;
    *)
      printf '\nInvalid option. Please select 1-5.\n'
      sleep 1
      continue
      ;;
  esac

  while true; do
    run_dummy_installation "$selected_name"
    printf '  1) Try Again\n'
    printf '  2) Main Menu\n'
    printf '  3) Exit\n\n'
    printf 'Select an option [1-3]: '
    IFS= read -r action </dev/tty

    case "$action" in
      1)
        continue
        ;;
      2)
        break
        ;;
      3)
        printf '\nExiting Panel Testing.\n'
        exit 0
        ;;
      *)
        printf '\nInvalid option. Please select 1-3.\n'
        sleep 1
        ;;
    esac
  done
done
