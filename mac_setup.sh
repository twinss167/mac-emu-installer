#!/bin/bash

# 1. Prerequisite Checks
if ! command -v brew &> /dev/null; then 
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

if ! command -v whiptail &> /dev/null; then 
    brew install newt
fi

# 2. Launch the Master Menu (Using 0 0 0 auto-scaling, completely flat syntax)
choices=$(whiptail --title "Master Mac Emulation Suite" --checklist "Spacebar to select, Enter to confirm (Cancel to exit):" 0 0 0 "astris" "[TIER 1] Astris (Switch)" OFF "azahar" "[TIER 1] Azahar (3DS)" OFF "cemu" "[TIER 1] Cemu (Wii U)" OFF "dolphin" "[TIER 1] Dolphin (GameCube & Wii)" OFF "duckstation" "[TIER 1] DuckStation (PlayStation 1)" OFF "flycast" "[TIER 1] Flycast (SEGA Dreamcast)" OFF "melonds" "[TIER 1] MelonDS (Nintendo DS)" OFF "mesen" "[TIER 1] Mesen (NES)" OFF "mgba" "[TIER 1] mGBA (Game Boy / GBC / GBA)" OFF "pcsx2" "[TIER 1] PCSX2 (PlayStation 2)" OFF "ppsspp" "[TIER 1] PPSSPP (PlayStation Portable)" OFF "retroarch" "[TIER 1] RetroArch (All-In-One Frontend)" OFF "rpcs3" "[TIER 1] RPCS3 (PlayStation 3)" OFF "simple64" "[TIER 1] Simple64 (Nintendo 64)" OFF "snes9x" "[TIER 1] Snes9x (Super Nintendo)" OFF "ares" "[TIER 2] Ares (Alternative: Nintendo 64 & PlayStation 2)" OFF "blastem" "[TIER 2] BlastEm (Alternative: SEGA Genesis)" OFF "bsnes" "[TIER 2] bsnes (Alternative: Super Nintendo)" OFF "desmume" "[TIER 2] DeSmuME (Alternative: Nintendo DS)" OFF "nestopia" "[TIER 2] Nestopia UE (Alternative: NES)" OFF "redream" "[TIER 2] Redream (Alternative: SEGA Dreamcast)" OFF "visualboyadvance-m" "[TIER 2] VisualBoyAdvance-M (Alternative: Game Boy Advance)" OFF 3>&1 1>&2 2>&3)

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
