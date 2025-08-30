#!/bin/bash

# --- Color Codes for Terminal Output ---
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
NC='\033[0m' # No Color

# --- Log and Animation Functions ---
log() {
  echo -e "${GREEN}[INFO]${NC} $1"
}

warn() {
  echo -e "${YELLOW}[WARN]${NC} $1"
}

error() {
  echo -e "${RED}[ERROR]${NC} $1"
}

# Spinner animation function
spinner() {
  local pid=$1
  local frames=('/' '-' '\' '|')
  local i=0
  tput civis # Hide cursor
  while kill -0 "$pid" &>/dev/null; do
    echo -e -n "\r ${MAGENTA}Running... ${frames[i++ % 4]}${NC}"
    sleep 0.1
  done
  tput cnorm # Show cursor
  echo -e -n "\r" # Clear the spinner line
}

# --- Core Installation Logic ---
install_dnf() {
  local app_name=$1
  log "Processing DNF app: ${CYAN}${app_name}${NC}"

  if dnf list installed "$app_name" &>/dev/null; then
    log "${app_name} is already installed. Skipping..."
    return
  fi

  log "Installing ${app_name}..."
  sudo dnf install -y "$app_name" &
  spinner $!
  wait $!
  if [ $? -eq 0 ]; then
    log "${app_name} installed successfully."
  else
    error "Failed to install ${app_name}."
  fi
}

install_flatpak() {
  local app_name=$1
  log "Processing Flatpak app: ${CYAN}${app_name}${NC}"

  if flatpak list | grep -q "$app_name"; then
    log "${app_name} is already installed. Skipping..."
    return
  fi

  log "Installing ${app_name} from Flathub..."
  flatpak install -y flathub "$app_name" &
  spinner $!
  wait $!
  if [ $? -eq 0 ]; then
    log "${app_name} installed successfully."
  else
    error "Failed to install ${app_name}."
  fi
}

# --- Check for Dependencies ---
if ! command -v dnf &>/dev/null; then
  error "DNF is not installed. This script requires DNF."
  exit 1
fi

if ! command -v flatpak &>/dev/null; then
  warn "Flatpak is not installed. Installing it now..."
  sudo dnf install -y flatpak & spinner $!
  wait $!
  log "Flatpak installed successfully."
  log "Enabling Flathub repository..."
  flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
  log "Flathub repository enabled."
fi

# --- Main Installation Script ---
echo -e "${GREEN}
████████████████████████████████████████████
█                                          █
█  Welcome to the Fedora App Installer!    █
█  This script will install all your       █
█  favorite apps from official repos and   █
█  Flathub. Please be patient.             █
█                                          █
████████████████████████████████████████████
${NC}"

sudo dnf update -y

# Define the default app list file
APP_LIST_FILE="apps.txt"

# Check if a file was provided as a command-line argument
if [ -n "$1" ]; then
    APP_LIST_FILE="$1"
fi

# Check if the app list file exists
if [ ! -f "$APP_LIST_FILE" ]; then
    error "Application list file '${APP_LIST_FILE}' not found."
    exit 1
fi

# Read through the apps listed in the text file
log "Reading apps from ${APP_LIST_FILE}..."
while IFS= read -r app; do
  # Skip empty lines or comments
  if [[ -z "$app" || "$app" =~ ^# ]]; then
    continue
  fi

  # Install based on package type
  if [[ "$app" == *"flatpak"* ]]; then
    install_flatpak "${app%%-flatpak*}"
  else
    install_dnf "$app"
  fi
done < "$APP_LIST_FILE"

echo -e "${GREEN}
████████████████████████████████████████████
█                                          █
█  Installation process complete! 🎉       █
█  Enjoy your new Fedora setup!            █
█                                          █
████████████████████████████████████████████
${NC}"