#!/usr/bin/env nu

const IGNORE = [.git .gitignore .gitmodules deploy.nu deploy.sh deploy.fish]
const EXPAND_DIRS = [.config]

def log [msg: string] {
  print $"[dotfiles] ($msg)"
}

def list-basenames [dir: string] {
  ls -a $dir | get name | each { |p| $p | path basename } | sort
}

def link-one [
  dotfiles_dir: string
  home_dir: string
  backup_dir: string
  rel: string
  dry_run: bool
  force: bool
] {
  let src_path = ($dotfiles_dir | path join $rel)
  let target_path = ($home_dir | path join $rel)
  let target_parent = ($target_path | path dirname)

  if not ($target_parent | path exists) {
    log $"MKDIR ($target_parent)"
    if $dry_run {
      print $"  \(dry-run\) mkdir -p '($target_parent)'"
    } else {
      mkdir $target_parent
    }
  }

  let target_type = ((try { $target_path | path type } catch { null }) | default "missing")

  if $target_type == "symlink" {
    let current_link = (^readlink -- $target_path | str trim)
    if $current_link == $src_path {
      log $"OK  ($rel) already links correctly"
      return
    } else if $force {
      log $"RELINK ($rel) \(was -> ($current_link)\)"
      if $dry_run {
        print $"  \(dry-run\) rm '($target_path)'"
      } else {
        rm $target_path
      }
    } else {
      log $"CONFLICT ($rel) is a symlink to ($current_link) \(use --force to replace\)"
      return
    }
  } else if ($target_type == "file") or ($target_type == "dir") {
    let backup_path = ($backup_dir | path join $rel)
    let backup_parent = ($backup_path | path dirname)
    log $"BACKUP ($rel) -> ($backup_path)"
    if $dry_run {
      print $"  \(dry-run\) mkdir -p '($backup_parent)'"
      print $"  \(dry-run\) mv '($target_path)' '($backup_path)'"
    } else {
      mkdir $backup_parent
      mv $target_path $backup_path
    }
  }

  log $"LINK  ($rel) -> ($src_path)"
  if $dry_run {
    print $"  \(dry-run\) ln -s '($src_path)' '($target_path)'"
  } else {
    ^ln -s $src_path $target_path
  }
}

def main [
  --dry-run
  --force
] {
  let dotfiles_dir = ($env.FILE_PWD | path expand)
  let home_dir = $env.HOME
  let backup_dir = ($home_dir | path join ".dotfiles-backup" (date now | format date "%Y%m%d-%H%M%S"))

  log $"Repo dir:   ($dotfiles_dir)"
  log $"Backup dir: ($backup_dir)"
  if $dry_run {
    log "Running in DRY-RUN mode -- no changes will be made."
  }
  print ""

  let entries = (list-basenames $dotfiles_dir)

  for name in $entries {
    if ($name in $IGNORE) {
      log $"SKIP  ($name) \(ignored\)"
      continue
    }

    let entry_path = ($dotfiles_dir | path join $name)
    if ($name in $EXPAND_DIRS) and (((try { $entry_path | path type} catch { null }) | default "missing") == "dir") {
      let children = (list-basenames $entry_path)
      for child in $children {
        link-one $dotfiles_dir $home_dir $backup_dir $"($name)/($child)" $dry_run $force
      }
    } else {
      link-one $dotfiles_dir $home_dir $backup_dir $name  $dry_run $force
    }
  }

  print ""
  log "Done"
  if $dry_run {
    log "This was a dry run -- re-run without --dry-run to apply changes."
  }
}
