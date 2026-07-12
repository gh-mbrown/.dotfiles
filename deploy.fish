#!/usr/bin/env fish 

set -l script_path (status filename)
set -g DOTFILES_DIR (cd (dirname (realpath $script_path)); and pwd)
set -g BACKUP_DIR "$HOME/.dotfiles-backup"(date +%Y%m%d-%H%M%S)
set -g IGNORE .git .gitignore .gitmodules deploy.fish deploy.sh deploy.nu
set -g EXPAND_DIRS .config/

argparse dry-run force h/help -- $argv
or exit 1

if set -q _flag_help
    string match -r '^#' <$script_path | string replace -r '^#' | tail -n +2
    exit 0
end

set -g DRY_RUN (set -q _flag_dry_run; and echo true; or echo false)
set -g FORCE (set -q _flag_force; and echo true; or echo false)

function log
    echo "[dotfiles] $argv"
end

function run
    if test "$DRY_RUN" = true
        echo "  (dry-run) $argv"
    else
        eval $argv
    end
end

function is_ignored --argument-names name
    contains -- "$name" $IGNORE
end

function is_expand_dir --argument-names name
    contains -- "$name" $EXPAND_DIRS
end

function link_one --argument-names rel
    set -l src_path "$DOTFILES_DIR/$rel"
    set -l target_path "$HOME/$rel"
    set -l target_parent (dirname "$target_path")

    if not test -d "$target_parent"
        log "MKDIR $target_parent"
        run "mkdir -p '$target_parent'"
    end

    if test -L "$target_path"
        set -l current_link (readlink "$target_path")
        if test "$current_link" = "$src_path"
            log "OK     $rel already links correctly"
            return
        else if test "$FORCE" = true
            log "RELINK $rel (was -> $current_link)"
            run "rm '$target_path'"
        else
            log "CONFLICT $rel is a symlink to $current_link (use --force to replace)"
            return
        end
    else if test -e "$target_path"
        log "BACKUP $rel -> $BACKUP_DIR/$rel"
        run "mkdir -p '"(dirname "$BACKUP_DIR/$rel")"'"
        run "mv '$target_path' '$BACKUP_DIR/$rel'"
    end

    log "LINK $rel -> "(realpath --relative-to="$HOME" "$src_path" 2>/dev/null; or echo "$src_path")
    run "ln -s '$src_path' '$target_path'"
end

log "Repo dir: $DOTFILES_DIR"
log "Backup dir: $BACKUP_DIR"
if test "$DRY_RUN" = true
    log "Running in DRY-RUN mode -- no changes will be made."
end
echo

for entry in $DOTFILES_DIR/* $DOTFILES_DIR/.*
    set -l name (basename "$entry")

    if is_ignored "$name"
        log "SKIP   $name (ignored)"
        continue
    end

    if test -d "$entry"; and is_expand_dir "$name"
        for child in "$entry"/*
            set -l child_name (basename "$child")
            link_one "$name/$child_name"
        end
    else
        link_one "$name"
    end
end

echo 
log "Done."
if test "$DRY_RUN" = true
    log "This was a dry run -- re-run without --dry-run to apply changes"
end
