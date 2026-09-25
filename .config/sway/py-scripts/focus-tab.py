#!/usr/bin/env python3

import json
import subprocess
import sys


def find_tabbed_parent(node, parent=None):
    if node.get("focused") and parent and (parent.get("layout") == "tabbed" or parent.get("layout") == "stacked"):
        return parent
    
    for child in node.get("nodes", []) + node.get("floating_nodes", []):
        result = find_tabbed_parent(child, node)
        if result:
            return result

    return None

if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit(1)

    try:
        tab = int(sys.argv[1])
    except ValueError:
        sys.exit(1)

    if not 1 <= tab <= 9:
        sys.exit(1)

    tree = json.loads(
        subprocess.check_output(["swaymsg", "-t", "get_tree"])    
    )

    parent = find_tabbed_parent(tree)

    if not parent:
        sys.exit(1)

    children = parent.get("nodes", [])

    if tab > len(children):
        sys.exit(1)

    con_id = children[tab - 1]["id"]

    subprocess.run(["swaymsg", f"[con_id={con_id}] focus"], check=False)
