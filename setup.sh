#!/bin/bash

# 1. Prerequisite Checks
if ! command -v brew &> /dev/null; then 
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

if ! command -v whiptail &> /dev/null; then 
    brew install newt --quiet
fi

# 2. Launch the Menu
choices=$(whiptail --title "Mac Emulation Suite Installer" --checklist "Spacebar to select, Enter to confirm (Cancel to exit):" 18 60 6 \
    "astris" "Astris (Switch) - Direct Git" OFF \
    "azahar" "Azahar (3DS) - Direct Git" OFF \
    "dolphin" "Dolphin (GameCube/Wii)" OFF \
    "pcsx2" "PCSX2 (PlayStation 2)" OFF \
    "retroarch" "RetroArch (Metal API)" OFF \
    "rpcs3" "RPCS3 (PlayStation 3)" OFF 3>&1 1>&2 2>&3)

# 3. Process choices
for choice in $choices; do
  clean=$(echo $choice | tr -d '"')
  case $clean in
    astris) 
      echo "Downloading Astris Switch..."
      curl -L -o ~/Downloads/astris.tar.gz $(curl -s https://api.github.com/repos/V380-Ori/Astris.Binaries/releases/latest | grep "browser_download_url.*macos-arm64.tar.gz" | cut -d '"' -f 4)
      tar -xzf ~/Downloads/astris.tar.gz -C /Applications/ ;;
    azahar) 
      echo "Downloading Azahar 3DS..."
      curl -L -o ~/Downloads/azahar.zip $(curl -s https://api.github.com/repos/azahar-emu/azahar/releases/latest | grep "browser_download_url.*macos-universal.zip" | cut -d '"' -f 4)
      unzip -q ~/Downloads/azahar.zip -d /Applications/ ;;
    retroarch) 
      brew install --cask retroarch-metal ;;
    *) 
      brew install --cask $clean ;;
  esac
done
