#!/bin/bash
# ATA dev installer — Linux
# Usage: ./dev_installer.sh [GAME_PATH]
#   GAME_PATH  Optional. NieR:Automata installation folder.
#              Defaults to the normal Steam installation path.

game_path="${1:-$HOME/.local/share/Steam/steamapps/common/NieRAutomata}"

# Iterations over arrays of paths are done to chekc if thigs exist
# Without it the stderr would polluted with warnings

# Remove folders for mod files (will be recreated by ATA if necessary)
# This doesn't affect a working installation of the game
rm -rf "$game_path/data/pl"
rm -rf "$game_path/data/wp"
rm -rf "$game_path/data/bg"
rm -rf "$game_path/data/wax"



# Create folders strictly necessary for development testing
# With these, development testing is possible even if the game isn't installed
for mod_path in "$game_path/data" "$game_path/wax/mods"; do
    if [ ! -d "$mod_path" ]; then
        mkdir -p "$mod_path"
    fi
done



# Directories used by ATA
exe="$HOME/.local/bin/ATA"
data="$HOME/.local/share/ATA"
settings="$HOME/.config/ATA"
uis="$HOME/.local/share/UIs"
apps="$HOME/.local/share/Apps"

ata_dirs=(
    "$exe" "$data" "$settings" "$uis" "$apps"
)
for dir in "${ata_dirs[@]}"; do
    if [ ! -d "$dir" ]; then
        mkdir -p "$dir"
    fi
done



# Insert default content inside data and settings

# data.json
cat << 'JSON' > "$data/data.json"
{
    "mods": []
}
JSON

# settings.json
# The heredoc is NOT quoted here so that $game_path gets expanded
cat << JSON > "$settings/settings.json"
{
  "style": "ShellUI",
  "palette": "Automata",
  "sortingOrder": "ModType",
  "filesConflictResolution": "Warn",
  "keepExtractedFolders": true,
  "extractedFoldersLocation": "$HOME/Downloads",
  "gamePath": "$game_path",
  "discordRichPresence": "Altering NieRAutomata's timelines"
}
JSON



echo "ATA dev environment ready (game path: $game_path)."
