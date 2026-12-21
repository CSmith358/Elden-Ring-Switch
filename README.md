# er-switch

Switch Elden Ring between Vanilla and Seamless Co-op on Linux (Steam + Proton).
Adds a desktop icon that launches the current version, and a switch that changes versions in the right click menu. 

![Elden Ring (Coop) icon](/home/csmith/projects/er-switch-repo/er-switch-icon.png)

![Right-click menu with Switch to Vanilla highlighted](/home/csmith/projects/er-switch-repo/er-switch-menu-highlighted.png)

## Requirements
- Elden Ring on Steam
- [Seamless Co-op](https://www.nexusmods.com/eldenring/mods/510) already installed in the game folder
- bash; zenity is optional (error pop-ups)

## Install
    git clone https://github.com/CSmith358/Elden-Ring-Switch.git
    cd Elden-Ring-Switch
    bash install.sh

Then run `~/.local/bin/er-switch modded` (or `vanilla`), matching what you're on now.

## Use
- Click the icon to play the current version.
- Right-click it to switch, or run `er-switch vanilla` / `er-switch modded`.

## Saves
Switching copies the save from the version you're leaving over the other one.
Both are backed up first in `~/EldenRing_mods_backup/saves`.
Saves with no characters are never copied.

## Warnings
- Taking a modded save online in Vanilla carries a ban risk. Use it at your own risk.
- Back up your saves before first use.
- Tested on Linux Mint. Other distros and Flatpak Steam are untested.
