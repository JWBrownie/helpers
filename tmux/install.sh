#!/usr/bin/env bash
#
# install.sh - Bootstrap installer for tmux config
# -------------------------------------------------
# This script installs the provided .tmux.conf from the repository,
# safely backing up any existing config, and sets up TPM (Tmux Plugin Manager).
#

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TMUX_CONF_SOURCE="$REPO_DIR/.tmux.conf"
TMUX_CONF_TARGET="$HOME/.tmux.conf"
BACKUP_DIR="$HOME/.tmux_backup"
TPM_DIR="$HOME/.tmux/plugins/tpm"

info()  { echo -e "\033[1;34m[INFO]\033[0m $*"; }
warn()  { echo -e "\033[1;33m[WARN]\033[0m $*"; }
error() { echo -e "\033[1;31m[ERR ]\033[0m $*" >&2; }

# -------------------------
# Check prerequisites
# -------------------------
if ! command -v tmux >/dev/null 2>&1; then
    error "tmux is not installed. Please install tmux first."
    exit 1
fi

# -------------------------
# Backup existing config
# -------------------------
if [ -f "$TMUX_CONF_TARGET" ] || [ -L "$TMUX_CONF_TARGET" ]; then
    mkdir -p "$BACKUP_DIR"
    timestamp=$(date +"%Y%m%d_%H%M%S")
    backup_file="$BACKUP_DIR/.tmux.conf.$timestamp"
    info "Backing up existing ~/.tmux.conf to $backup_file"
    mv "$TMUX_CONF_TARGET" "$backup_file"
fi

# -------------------------
# Symlink new config
# -------------------------
info "Linking $TMUX_CONF_SOURCE → $TMUX_CONF_TARGET"
ln -s "$TMUX_CONF_SOURCE" "$TMUX_CONF_TARGET"

# -------------------------
# Install TPM (Tmux Plugin Manager)
# -------------------------
if [ ! -d "$TPM_DIR" ]; then
    info "Installing TPM (Tmux Plugin Manager)..."
    git clone https://github.com/tmux-plugins/tpm "$TPM_DIR"
else
    info "TPM already installed at $TPM_DIR"
fi

# -------------------------
# Reload tmux if running
# -------------------------
if tmux info >/dev/null 2>&1; then
    info "Reloading tmux configuration..."
    tmux source-file "$TMUX_CONF_TARGET" || warn "Failed to reload tmux config. Restart tmux manually."
else
    warn "tmux is not running. Start a tmux session to use the new config."
fi

info "✅ Installation complete!"
info "👉 Inside tmux, press Prefix + I to install TPM plugins (if configured)."

