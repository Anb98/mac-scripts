# Terminal Scripts

A collection of useful shell scripts designed to streamline git workflows and common terminal operations on macOS and Linux systems.

## Overview

This repository contains utility scripts that can be used as shell aliases or standalone commands to improve productivity when working with git repositories and terminal operations.

## Scripts

### 🧹 `gprune.sh` - Git Branch Cleanup

Automatically prunes local git branches while protecting important branches.

**Features:**

- Deletes all local branches except protected ones
- Protected branches: `main`, `master`, `develop`, `staging`
- Provides clear feedback with emojis and colored output
- Safe deletion using `git branch -D`

**Usage:**

```bash
./gprune.sh
```

**What it does:**

1. Scans all local git branches
2. Identifies branches that are not in the protected list
3. Deletes non-protected branches
4. Reports the number of deleted branches

### 🔄 `gsync.sh` - Git Branch Synchronization

Syncs your current branch with the latest changes from the `develop` branch.

**Features:**

- Automatically stashes uncommitted changes
- Pulls latest changes from develop branch
- Merges develop into your current branch
- Restores stashed changes after successful merge
- Error handling for failed operations

**Usage:**

```bash
# Sync current branch with develop
./gsync.sh

# Sync specific branch with develop
./gsync.sh feature-branch-name
```

**What it does:**

1. Stashes any uncommitted changes (if present)
2. Switches to the `develop` branch
3. Pulls the latest changes from remote
4. Switches back to your original branch
5. Merges `develop` into your branch
6. Restores any stashed changes

## Installation

### Method 1: Clone and Use Directly

```bash
# Clone the repository
git clone https://github.com/Anb98/mac-scripts.git
cd mac-scripts

# Make scripts executable
chmod +x *.sh

# Run scripts directly
./gprune.sh
./gsync.sh
```

### Method 2: Add as Shell Aliases

Add these aliases to your shell configuration file (`.bashrc`, `.zshrc`, etc.):

```bash
# Add to your ~/.bashrc or ~/.zshrc
alias gprune="bash /path/to/terminal-scripts/gprune.sh"
alias gsync="bash /path/to/terminal-scripts/gsync.sh"
```

After adding the aliases, reload your shell configuration:

```bash
source ~/.zshrc  # or ~/.bashrc
```

## Requirements

- **Git**: All scripts require git to be installed and configured
- **Bash**: Scripts are written in bash and should work on most Unix-like systems
- **Unix-like OS**: Tested on macOS, should work on Linux distributions

## Compatibility

- ✅ **macOS**: Fully tested and supported
- ✅ **Linux**: Should work on most distributions

## License

This project is open source and available under the [MIT License](LICENSE).
