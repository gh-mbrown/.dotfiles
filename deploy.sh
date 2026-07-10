#!/usr/bin/env bash

set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"
IGNORE=(
    ".git"
    ".gitignore" 
    ".gitmodules"
    "deploy.sh"
)
EXPAND_DIRS=(".config")

DRY_RUN=false
FORCE=false

for arg in "$@"; do
    case "$arg" in
        --dry-run) DRY_RUN=true ;;
        --force) FORCE=true ;;
        -h|--help)
            grep '^#' "$0" | sed -e 's/^#//' -e '1d'
            exit 0
            ;;
        *)
            echo "Unknown option: $arg" >&2
            exit 1
            ;;
    esac
done

log() { echo "[dotfiles] $*"; }

run() {
    if $DRY_RUN; then
        echo " (dry-run) $*"
    else
        eval "$@"
    fi
}

is_ignored() {
    local name="$1"
    for ignored in "${IGNORE[@]}"; do
        [[ "$name" == "$ignored" ]] && return 0
    done
    return 1
}

is_expand_dir() {
    local name="$1"
    for d in "${EXPAND_DIRS[@]}"; do
        [[ "$name" == "$d" ]] && return 0
    done
    return 1
}

link_one() {
    local rel="$1"
    local src_path="$DOTFILES_DIR/$rel"
    local target_path="$HOME/$rel"
    local target_parent
    target_parent="$(dirname "$target_path")"

    if [[ ! -d "$target_path" ]]; then
        log "MKDIR $target_parent"
        run "mkdir -p \"$target_parent\""
    fi

    if [[ -L "$target_path" ]]; then
        local current_link
        current_link="$(readlink "$target_path")"
        if [[ "$current_link" == "$src_path" ]]; then
            log "OK     $rel already links correctly"
            return
        elif $FORCE; then
            log "RELINK $rel (was -> $current_link)"
            run "rm \"$target_path\""
        else
            log "CONFLICT $rel is a symlink to $current_link (use --force to replace)"
            return
        fi
    elif [[ -e "$target_path" ]]; then
        log "BACKUP $rel -> $BACKUP_DIR/$rel"
        run "mkdir -p \"$(dirname "$BACKUP_DIR/$rel")\""
        run "mv \"$target_path\" \"$BACKUP_DIR/$rel\""
    fi

    log "LINK $rel -> $(realpath --relative-to="$HOME" "$src_path" 2>/dev/null || echo "$src_path")"
    run "ln -s \"$src_path\" \"$target_path\""
}

log "Repo dir: $DOTFILES_DIR"
log "Backup dir: $BACKUP_DIR"
$DRY_RUN && log "Running in DRY-RUN mode -- no changes will be made."
echo

shopt -s dotglob nullglob

for entry in "$DOTFILES_DIR"/*; do
    name="$(basename "$entry")"
    
    is_ignored "$name" && { log "SKIP  $name (ignored)"; continue; }
    if [[ -d "$entry" ]] && is_expand_dir "$name"; then
        for child in "$entry"/*; do
            child_name="$(basename "$child")"
            link_one "$name/$child_name"
        done
    else
        link_one "$name"
    fi
done

shopt -u dotglob nullglob

echo
log "Done."
$DRY_RUN && log "This was a dry run -- re-run without --dry-run to apply changes."
