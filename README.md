# Arch Linux Setup

A personal Arch Linux setup automation project built with Bash to simplify restoring my Arch Linux + Hyprland development environment.

It automates package installation, configuration deployment, configuration backups, MariaDB initialization, and wallpaper management.

## Features

- **System Update** – Updates the Arch Linux system using Pacman.
- **Package Installation** – Installs official repository packages from a maintained package list.
- **AUR Support** – Installs AUR packages using `yay` or `paru`.
- **Configuration Deployment** – Deploys application configurations from the repository into `~/.config/`.
- **Automatic Backups** – Backs up existing configurations before deploying repository files.
- **Merge-Based Deployment** – Updates matching files and adds new files without deleting existing files that are not in the repository.
- **MariaDB Setup** – Initializes MariaDB when needed and enables its system service.
- **Wallpaper Deployment** – Copies wallpapers into `~/Pictures/Wallpapers/` without overwriting existing files.
- **Configuration-Only Mode** – Deploys configurations and wallpapers without updating the system or installing packages.

## Repository Structure

```text
arch-setup/
├── configs/
│   ├── hypr/
│   ├── kitty/
│   ├── fish/
│   ├── foot/
│   └── ...
├── packages/
│   ├── pacman.txt
│   └── aur.txt
├── wallpapers/
│   ├── wallpaper-1.jpg
│   └── wallpaper-2.png
├── scripts/
├── install.sh
└── README.md
```

## Software & Development Environment

The package lists include tools for desktop usage and software development.

| Category | Software |
|---|---|
| Desktop Environment | Hyprland |
| Code Editor | Visual Studio Code |
| Java IDE | IntelliJ IDEA Community |
| Java Development | OpenJDK 21 |
| Database | MariaDB |
| Database CLI | MariaDB Clients |
| Version Control | Git |
| Terminal | Kitty, Foot |
| Shell | Fish |

Additional desktop utilities, applications, fonts, and themes are maintained in the package lists.

## Requirements

- Arch Linux
- Bash
- Git
- Internet connection
- `sudo` privileges
- An installed AUR helper (`yay` or `paru`)

## Installation

Clone the repository:

```bash
git clone https://github.com/Vishnu19091/arch-setup.git
```

Navigate into the project directory:

```bash
cd arch-setup
```

Make the installer executable:

```bash
chmod +x install.sh
```

## Usage

### Full Installation

Run the installer:

```bash
./install.sh
```

This performs the following operations:

1. Updates the system.
2. Installs official Pacman packages.
3. Installs AUR packages.
4. Initializes and enables MariaDB.
5. Deploys application configurations.
6. Deploys wallpapers.

### Configuration-Only Mode

To deploy configurations and wallpapers without updating the system or installing packages:

```bash
./install.sh --configs-only
```

## Package Management

Package lists are maintained separately inside the `packages/` directory.

| File | Description |
|---|---|
| `pacman.txt` | Official Arch Linux repository packages |
| `aur.txt` | AUR packages |

Add or remove package names in these files to customize the software installed by the script.

## Configuration Management

Application configurations are stored inside the `configs/` directory.

During deployment:

1. Existing configuration directories are backed up to `~/.config-backups/`.
2. Repository configuration files are copied into `~/.config/`.
3. Matching files are updated with repository versions.
4. New files are added.
5. Existing destination files that are not present in the repository are preserved.

The installer uses merge-based deployment rather than completely replacing application configuration directories.

## Wallpaper Management

Wallpapers are maintained inside the `wallpapers/` directory.

During deployment, they are copied to:

```text
~/Pictures/Wallpapers/
```

Existing files are preserved. The installer does not overwrite files that already exist at the destination.

## MariaDB Setup

During a full installation, the script:

- Initializes the MariaDB data directory if it has not already been initialized.
- Enables the MariaDB systemd service.
- Starts the service immediately.

Database initialization and service startup are skipped in configuration-only mode.

## Important Notes

- Run the installer as a normal user, not as root.
- Review package lists before running the full installer.
- Ensure `yay` or `paru` is installed before installing AUR packages.
- Review your existing configurations and backups before making major changes.
- The installer is designed for my Arch Linux environment; review the package lists and configurations before using it on another machine.

## Purpose

This project makes my Arch Linux environment easier to maintain and restore.

Instead of manually reinstalling applications, configuring the desktop, and setting up development tools after a fresh installation, I can maintain everything in one Git repository and automate the process.

---

**Built for Arch Linux + Hyprland.**
