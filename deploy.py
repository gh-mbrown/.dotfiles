#!/usr/bin/env python3
import os
from pathlib import Path

CWD = os.getcwd()

if os.path.exists(os.path.join(CWD, ".config")):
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

FILES_TO_PROCESS = {
    (CWD, HOME): [x for x in os.listdir(CWD) if x not in FILES_TO_IGNORE],
    (CONFIG_DIR, CONFIG): [x for x in os.listdir(CONFIG_DIR)],
}


def force_link(src: str, dst: str) -> None:
    is_dir = False
    path = Path(dst)
    if path.is_symlink():
        path.unlink()
    elif path.is_dir():
        for e in path.iterdir():
            os.remove(e)
        path.rmdir()
        is_dir = True
    elif path.exists():
        os.remove(dst)
    path.symlink_to(src, is_dir)


def process_list(files: list[str], src_base: str, dst_base: str) -> None:
    for f in files:
        src = os.path.join(src_base, f)
        dst = os.path.join(dst_base, f)
        force_link(src, dst)


if __name__ == "__main__":
    for k, v in FILES_TO_PROCESS.items():
        src, dst = k
        process_list(v, src, dst)
