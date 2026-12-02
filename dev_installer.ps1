# ATA dev installer — Windows
# Usage: .\dev_installer.ps1 [-GamePath "D:\Games\Steam\steamapps\common\NieRAutomata"]
#   GamePath  Optional. NieR:Automata installation folder.
#             Defaults to the normal Steam installation path.
param(
    [string]$GamePath = "C:/Program Files (x86)/Steam/steamapps/common/NieRAutomata"
)

# Iterations over arrays of paths are done to chekc if thigs exist
# Without it the stderr would polluted with warnings 

# Remove folders for mod files (will be recreated by ATA if necessary)
# This doesn't affect a working installation of the game
$modPaths = @(
    "$GamePath/data/pl",
    "$GamePath/data/wp",
    "$GamePath/data/bg",
    "$GamePath/data/wax"
)

foreach ($path in $modPaths) {
    if (Test-Path $path) {
        rm -r -Force $path
    }
}



# Create folders strictly necessary for development testing
$required_mod_paths = "$GamePath/data", "$GamePath/wax/mods"
foreach ($rmp in $required_mod_paths) {
    if (-not(Test-Path -Path $rmp)) {
        mkdir $rmp -Force | Out-Null
    }
}



# Directories used by ATA
$exe      = "$env:LOCALAPPDATA\Programs\ATA"
$data     = "$env:LOCALAPPDATA\ATA"
$settings = "$env:APPDATA\ATA"
$uis      = "$env:LOCALAPPDATA\ATA\UIs"
$apps     = "$env:LOCALAPPDATA\ATA\Apps"

$ata_dirs = $exe, $data, $settings, $uis, $apps
foreach ($dir in $ata_dirs) {
    if (-not(Test-Path -Path $dir)) {
        mkdir $dir -Force | Out-Null
    }
}



# Insert default content inside data and settings

# data.json
[System.IO.File]::WriteAllText("$data\data.json", @'
{
    "mods": []
}
'@, [System.Text.UTF8Encoding]::new($false))
 
# settings.json
# Pre-escape the paths so they retain double backslashes in the JSON
$escapedHome = $HOME -replace '\\', '\\\\'
# Normalise to backslashes first so forward-slash input (like the default) gives the same result
$escapedGamePath = ($GamePath -replace '/', '\') -replace '\\', '\\\\'
 
[System.IO.File]::WriteAllText("$settings\settings.json", @"
{
  "style": "ShellUI",
  "palette": "Automata",
  "sortingOrder": "ModType",
  "filesConflictResolution": "Warn",
  "keepExtractedFolders": true,
  "extractedFoldersLocation": "${escapedHome}\\\\Downloads",
  "gamePath": "${escapedGamePath}",
  "discordRichPresence": "Altering NieRAutomata's timelines"
}
"@, [System.Text.UTF8Encoding]::new($false))


Write-Host "ATA dev environment ready (game path: $GamePath)." -ForegroundColor Green
