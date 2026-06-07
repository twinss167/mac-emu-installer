# 1. Ensure the custom emulation install directory exists for standalone builds
$installDir = "C:\Emulators"
if (-not (Test-Path $installDir)) {
    New-Item -ItemType Directory -Path $installDir -Force | Out-Null
}

# 2. Define the Master Cross-Platform Emulator Dataset
$emulators = @(
    [PSCustomObject]@{ ID = "azahar";             Name = "[TIER 1] Azahar (3DS)";              Type = "winget";    Package = "azahar-emu.azahar" }
    [PSCustomObject]@{ ID = "cemu";               Name = "[TIER 1] Cemu (Wii U)";              Type = "winget";    Package = "Cemu.Cemu" }
    [PSCustomObject]@{ ID = "dolphin";            Name = "[TIER 1] Dolphin (GameCube & Wii)";  Type = "winget";    Package = "DolphinEmu.Dolphin" }
    [PSCustomObject]@{ ID = "duckstation";        Name = "[TIER 1] DuckStation (PlayStation 1)";Type = "winget";    Package = "DuckStation.DuckStation" }
    [PSCustomObject]@{ ID = "flycast";            Name = "[TIER 1] Flycast (SEGA Dreamcast)";   Type = "winget";    Package = "Flycast.Flycast" }
    [PSCustomObject]@{ ID = "melonds";            Name = "[TIER 1] MelonDS (Nintendo DS)";     Type = "winget";    Package = "melonDS.melonDS" }
    [PSCustomObject]@{ ID = "mesen";              Name = "[TIER 1] Mesen (NES)";               Type = "winget";    Package = "SourMesen.Mesen" }
    [PSCustomObject]@{ ID = "mgba";               Name = "[TIER 1] mGBA (Game Boy / GBC / GBA)";Type = "winget";    Package = "mGBA.mGBA" }
    [PSCustomObject]@{ ID = "pcsx2";              Name = "[TIER 1] PCSX2 (PlayStation 2)";     Type = "winget";    Package = "PCSX2.PCSX2" }
    [PSCustomObject]@{ ID = "ppsspp";             Name = "[TIER 1] PPSSPP (PlayStation Portable)";Type = "winget";   Package = "M Henrik.PPSSPP" }
    [PSCustomObject]@{ ID = "retroarch";          Name = "[TIER 1] RetroArch (All-In-One)";    Type = "winget";    Package = "Libretro.RetroArch" }
    [PSCustomObject]@{ ID = "rpcs3";              Name = "[TIER 1] RPCS3 (PlayStation 3)";     Type = "winget";    Package = "RPCS3.RPCS3" }
    [PSCustomObject]@{ ID = "simple64";           Name = "[TIER 1] Simple64 (Nintendo 64)";    Type = "winget";    Package = "simple64.simple64" }
    [PSCustomObject]@{ ID = "snes9x";             Name = "[TIER 1] Snes9x (Super Nintendo)";   Type = "winget";    Package = "Snes9x.Snes9x" }
    [PSCustomObject]@{ ID = "ryujinx";            Name = "[TIER 1] Ryujinx (Switch)";          Type = "winget";    Package = "Ryujinx.Ryujinx" }
    [PSCustomObject]@{ ID = "ares";               Name = "[TIER 2] Ares (Alternative: N64 & PS2)";Type = "winget";  Package = "ares-emu.ares" }
    [PSCustomObject]@{ ID = "bsnes";              Name = "[TIER 2] bsnes (Alternative: SNES)";  Type = "winget";    Package = "bsnes.bsnes" }
    [PSCustomObject]@{ ID = "desmume";            Name = "[TIER 2] DeSmuME (Alternative: NDS)"; Type = "winget";    Package = "DeSmuME.DeSmuME" }
    [PSCustomObject]@{ ID = "redream";            Name = "[TIER 2] Redream (Alternative: Dreamcast)";Type = "winget"; Package = "Redream.Redream" }
    [PSCustomObject]@{ ID = "suyu";               Name = "[TIER 2] Suyu (Alternative: Switch)"; Type = "winget";    Package = "suyu.suyu" }
    [PSCustomObject]@{ ID = "vbam";               Name = "[TIER 2] VisualBoyAdvance-M (GBA)";   Type = "winget";    Package = "VisualBoyAdvanceM.VisualBoyAdvanceM" }
    [PSCustomObject]@{ ID = "blastem";            Name = "[TIER 2] BlastEm (Alternative: Genesis)";Type = "standalone"; Url = "https://www.nmrugg.com/blastem/blastem-win64-0.6.2.zip" }
    [PSCustomObject]@{ ID = "nestopia";           Name = "[TIER 2] Nestopia UE (Alternative: NES)";Type = "standalone"; Url = "https://sourceforge.net/projects/nestopiaue/files/latest/download" }
)

# 3. Present the Graphical Clickable Checkbox Grid Menu
$selected = $emulators | Out-GridView -Title "Master Windows Emulation Suite - Hold Ctrl to click multiple items, click OK to process:" -OutputMode Multiple

if (-not $selected) {
    Write-Host "No selections made. Exiting script cleanly." -ForegroundColor Yellow
    Exit
}

# Helper function to generate standard desktop shortcuts for standalone apps
function Create-Shortcut ($targetPath, $shortcutName) {
    $wshShell = New-Object -ComObject WScript.Shell
    $shortcut = $wshShell.CreateShortcut("$env:USERPROFILE\Desktop\$shortcutName.lnk")
    $shortcut.TargetPath = $targetPath
    $shortcut.WorkingDirectory = Split-Path $targetPath
    $shortcut.Save()
}

# 4. Process choices sequentially
foreach ($app in $selected) {
    Write-Host "Processing installation for: $($app.Name)..." -ForegroundColor Cyan

    if ($app.Type -eq "winget") {
        # Execute silent installation via native Windows Package Manager
        winget install --id $app.Package --silent --accept-package-agreements --accept-source-agreements
    } 
    elseif ($app.Type -eq "standalone") {
        # Handle standalone zip deployments cleanly
        $zipPath = "$env:USERPROFILE\Downloads\$($app.ID).zip"
        $targetAppDir = "$installDir\$($app.ID)"
        
        Write-Host "Downloading standalone files directly..." -ForegroundColor Gray
        Invoke-WebRequest -Uri $app.Url -OutFile $zipPath
        
        if (Test-Path $zipPath) {
            if (-not (Test-Path $targetAppDir)) { New-Item -ItemType Directory -Path $targetAppDir -Force | Out-Null }
            Expand-Archive -Path $zipPath -DestinationPath $targetAppDir -Force
            Remove-Item $zipPath -Force
            
            # Dynamically locate the executable inside the extracted folder to build a shortcut
            $exeFile = Get-ChildItem -Path $targetAppDir -Filter "*.exe" -Recurse | Select-Object -First 1
            if ($exeFile) {
                Create-Shortcut -targetPath $exeFile.FullName -shortcutName $app.ID
                Write-Host "Successfully configured standalone build and created Desktop shortcut." -ForegroundColor Green
            }
        }
    }
}

Write-Host "All selected emulators successfully deployed!" -ForegroundColor Green
