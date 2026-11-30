# Accord's Timeline Alterer (ATA)

ATA is a mod manager for NieR:Automata for both Linux and Windows.
The backend is written in Rust and can be used as both CLI and API.

## Features

* Install mods
* Uninstall mods
* Enabling/Disabling mods
* List mods you have installed
* Managing some settings/preferences

All outputs are returned via JSON.

## Installation/Usage

1. Copy the repo `git clone https://github.com/AccordDev/Accord-Timeline-Alterer.git`
2. cd into the repo `cd Accord-Timeline-Alterer`

Decide which features you need:

* cli(default): run a command from terminal with flags and get back output on stdout
* specta: has specta type and functions marked
* discord: has discord rich presence implementation for each feature

### Usage

#### CLI

* --install /path/to/mod/archive NAME  => Installs mod in archive with name NAME
* --uninstall NAME  => Uninstalls the mod with the name NAME
* --list  => Lists all installed mods
* --enable NAME  => Enables the mod with the name NAME
* --disable NAME  => Disables the mod with the name NAME
* --settings NAME VALUE  => Sets the setting NAME to VALUE

If you don't remember flags just run `ata --help`.
If you want more details about usage run `cargo doc --no-deps --open`
