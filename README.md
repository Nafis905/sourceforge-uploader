# SourceForge File Uploader

A simple interactive Bash script to upload Android ROM ZIP files to SourceForge using `rsync` and `sshpass`.

## Requirements

- Linux / WSL
- Bash
- rsync
- sshpass

## Installation

Install the required dependencies:

**Ubuntu / Debian / WSL**
```bash
sudo apt update
sudo apt install rsync sshpass -y
```

**Arch Linux**
```bash
sudo pacman -S rsync sshpass
```

## Usage

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/Nafis905/sourceforge-uploader/main/upload.sh)
```

## User Manual

After launching the script, enter the requested information.

| Prompt | Example |
|---|---|
| ROM file path | `out/target/product/alioth/rom.zip` |
| Upload destination | `Project-name/Folder-name/ (if applicable)`
| SourceForge username | `abc1123 (Example)` |
| Password | Your SourceForge password |

Review the upload details and confirm with `Y`.

The script will start uploading your ROM and display live progress.
