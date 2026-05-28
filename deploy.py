#!/usr/bin/python3
import os
from os.path import isdir
from pathlib import Path

CWD = os.getcwd()

if os.path.exists(CWD + "/.config"):
    CONFIG_DIR = os.path.join(CWD, ".config")
else:
    raise Exception("No .config directory")

HOME = os.environ.get("HOME", "/home/mbrown")
CONFIG = os.environ.get("XDG_CONFIG_HOME", os.path.join(HOME, ".config"))
FILES_TO_IGNORE = [
    ".gitignore",
    ".gitmodules",
    ".git",
    "deploy.py",
    ".config",
]


def force_link(src: str, dst: str) -> None:
    try:
        if Path(dst).is_symlink():
            os.unlink(dst)
            Path(dst).symlink_to(src)
        elif os.path.isdir(dst):
            for e in os.listdir(dst):
                os.remove(e)
            os.rmdir(dst)
            Path(dst).symlink_to(src, True)
        else:
            os.remove(dst)
            Path(dst).symlink_to(src)
    except FileNotFoundError:
        pass


def process_list(files: list[str], cwd: str, dst_base: str) -> None:
    for f in files:
        src = os.path.join(cwd, f)
        dst = os.path.join(dst_base, f)
        force_link(src, dst)


if __name__ == "__main__":
    files = [x for x in os.listdir(CWD) if x not in FILES_TO_IGNORE]
    process_list(files, CWD, HOME)
    config = [x for x in os.listdir(CONFIG_DIR)]
    process_list(config, CONFIG_DIR, CONFIG)
