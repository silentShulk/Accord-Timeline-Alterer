# Accord's Timeline Alterer (ATA)

ATA is a mod manager for NieR:Automata on Linux and Windows. The backend is
written in Rust and can be used both as a CLI and as a library.

## Features

* Install and uninstall mods (`.zip`, `.7z`, `.rar`)
* Enable/disable (toggle) mods without uninstalling them
* List installed mods
* Manage settings and preferences
* Launch the game via Steam

## Building

Requires a recent Rust toolchain and a C compiler (needed by `unrar`).

    git clone https://github.com/silentShulk/Accord-Timeline-Alterer.git
    cd Accord-Timeline-Alterer
    cargo build --release

The binary is `target/release/ATA`.

### Cargo features

| Feature   | Default | Description                                        |
|-----------|---------|----------------------------------------------------|
| `cli`     | yes     | Builds the `ATA` command line binary               |
| `specta`  | no      | Derives `specta::Type` on public types             |
| `discord` | no      | Discord Rich Presence (planned)                    |

To use only the library: `cargo build --no-default-features`.

## First run

ATA reads `data.json` and `settings.json` from your OS data/config dirs.
Run `ATA --paths` to see where, or use `dev_installer.sh` / `dev_installer.ps1`
to create defaults.

## CLI usage

| Flag                        | Short | Description                    |
|-----------------------------|-------|--------------------------------|
| `--install <PATH> <NAME>`   | `-i`  | Install a mod from an archive  |
| `--overwrite`               | `-o`  | Overwrite conflicting files    |
| `--uninstall <NAME>`        | `-u`  | Uninstall a mod                |
| `--toggle <NAME>`           | `-t`  | Enable/disable a mod           |
| `--list-mods`               | `-m`  | List installed mods            |
| `--settings <NAME> <VALUE>` | `-s`  | Update a setting               |
| `--list-settings`           | `-l`  | Show all settings              |
| `--automata`                | `-a`  | Launch NieR:Automata via Steam |
| `--paths`                   | `-p`  | Show ATA's file paths          |

Results are printed to stdout as JSON; errors go to stderr.
Run `ATA --help` for details, or `cargo doc --no-deps --open` for the API docs.

## License

MIT
