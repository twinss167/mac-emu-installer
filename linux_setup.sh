#!/bin/bash

# 1. Linux Prerequisite Checks
if ! command -v whiptail &> /dev/null; then 
    sudo apt update && sudo apt install -y newt
fi

if ! command -v flatpak &> /dev/null; then 
    sudo apt update && sudo apt install -y flatpak
    sudo flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
fi

# 2. Launch the Master Menu (Using 0 0 0 auto-scaling, completely flat syntax)
choices=$(whiptail --title "Master Linux Emulation Suite" --checklist "Spacebar to select, Enter to confirm (Cancel to exit):" 0 0 0 "azahar" "[TIER 1] Azahar (3DS)" OFF "cemu" "[TIER 1] Cemu (Wii U)" OFF "dolphin" "[TIER 1] Dolphin (GameCube & Wii)" OFF "duckstation" "[TIER 1] DuckStation (PlayStation 1)" OFF "flycast" "[TIER 1] Flycast (SEGA Dreamcast)" OFF "melonds" "[TIER 1] MelonDS (Nintendo DS)" OFF "mesen" "[TIER 1] Mesen (NES)" OFF "mgba" "[TIER 1] mGBA (Game Boy / GBC / GBA)" OFF "pcsx2" "[TIER 1] PCSX2 (PlayStation 2)" OFF "ppsspp" "[TIER 1] PPSSPP (PlayStation Portable)" OFF "retroarch" "[TIER 1] RetroArch (All-In-One Frontend)" OFF "rpcs3" "[TIER 1] RPCS3 (PlayStation 3)" OFF "simple64" "[TIER 1] Simple64 (Nintendo 64)" OFF "snes9x" "[TIER 1] Snes9x (Super Nintendo)" OFF "ryujinx" "[TIER 1] Ryujinx (Switch)" OFF "ares" "[TIER 2] Ares (Alternative: Nintendo 64 & PlayStation 2)" OFF "blastem" "[TIER 2] BlastEm (Alternative: SEGA Genesis)" OFF "bsnes" "[TIER 2] bsnes (Alternative: Super Nintendo)" OFF "desmume" "[TIER 2] DeSmuME (Alternative: Nintendo DS)" OFF "nestopia" "[TIER 2] Nestopia UE (Alternative: NES)" OFF "redream" "[TIER 2] Redream (Alternative: SEGA Dreamcast)" OFF "suyu" "[TIER 2] Suyu (Alternative: Switch)" OFF "visualboyadvance-m" "[TIER 2] VisualBoyAdvance-M (Alternative: Game Boy Advance)" OFF 3>&1 1>&2 2>&3)

# 3. Process choices
for choice in $choices; do
  clean=$(echo $choice | tr -d '"')
  case $clean in
    azahar)
      flatpak install -y flathub io.github.lime3ds.Azahar ;;
    cemu)
      flatpak install -y flathub info.cemu.Cemu ;;
    dolphin)
      flatpak install -y flathub org.DolphinEmu.dolphin-emu ;;
    duckstation)
      flatpak install -y flathub org.duckstation.DuckStation ;;
    flycast)
      flatpak install -y flathub org.flycast.Flycast ;;
    melonds)
      flatpak install -y flathub net.melonds.melonDS ;;
    mesen)
      flatpak install -y flathub org.mesen.Mesen ;;
    mgba)
      flatpak install -y flathub io.mgba.mGBA ;;
    pcsx2)
      flatpak install -y flathub org.pcsx2.PCSX2 ;;
    ppsspp)
      flatpak install -y flathub org.ppsspp.PPSSPP ;;
    retroarch)
      flatpak install -y flathub org.libretro.RetroArch ;;
    rpcs3)
      flatpak install -y flathub net.rpcs3.RPCS3 ;;
    simple64)
      flatpak install -y flathub com.github.mupen64plus ;;
    snes9x)
      flatpak install -y flathub com.snes9x.Snes9x ;;
    ryujinx)
      flatpak install -y flathub org.ryujinx.Ryujinx ;;
    ares)
      flatpak install -y flathub dev.ares.ares ;;
    blastem)
      flatpak install -y flathub com.retrodev.BlastEm ;;
    bsnes)
      flatpak install -y flathub dev.bsnes.bsnes ;;
    desmume)
      flatpak install -y flathub org.desmume.DeSmuME ;;
    nestopia)
      flatpak install -y flathub ca.brossard.Nestopia ;;
    suyu)
      flatpak install -y flathub org.suyu.suyu ;;
    redream)
      echo "Downloading standalone Redream build..."
      curl -L -o ~/Downloads/redream.tar.gz https://redream.io/download/redream.x86_64-linux-gnu.tar.gz
      tar -xzf ~/Downloads/redream.tar.gz -C ~/ ;;
    visualboyadvance-m)
      flatpak install -y flathub info.vbam.VBA-M ;;
  esac
done
