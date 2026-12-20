#!/usr/bin/env python3
"""Replay owned additions only against exact, caller-provided Smali preimages."""
import hashlib
import json
from pathlib import Path, PurePosixPath
import sys

ORDER = ("new-ui", "ui-lifecycle", "cover-diagnostics")
BASE_DIR = Path(__file__).parent

def h(data):
    return hashlib.sha256(data).hexdigest()

def members(root, groups):
    staged = {}
    seen = set()
    for stage in ORDER:
        for record in groups[stage]:
            name = record["path"]
            rel = PurePosixPath(name)
            if (rel.is_absolute() or "\\" in name or ".." in rel.parts
                    or rel.parts[0] not in {"dex4", "dex6", "dex11"} or not name.endswith(".smali")):
                raise ValueError("unsafe member: " + name)
            if (stage, name) in seen:
                raise ValueError("duplicate stage member: " + name)
            seen.add((stage, name))
            path = root.joinpath(*rel.parts)
            if not path.resolve().is_relative_to(root) or not path.is_file():
                raise ValueError("member outside input tree or missing: " + name)
            original = staged.get(name)
            if original is None:
                original = path.read_bytes()
            if h(original) != record["before_sha256"]:
                raise ValueError("preimage mismatch: " + name)
            lines = original.decode("utf-8").splitlines(keepends=True)
            end = len(lines)
            for edit in reversed(record["edits"]):
                pos, count = edit["line_index"], edit["delete"]
                if not 0 <= pos <= pos + count <= end:
                    raise ValueError("overlapping or invalid splice")
                lines[pos:pos + count] = edit["insert"]
                end = pos
            changed = "".join(lines).encode()
            if h(changed) != record["after_sha256"]:
                raise ValueError("postimage mismatch: " + name)
            staged[name] = changed
    return staged

def replay(source, output):
    root, dst = source.resolve(strict=True), output.resolve()
    if not root.is_dir() or dst.is_relative_to(root) or root.is_relative_to(dst):
        raise ValueError("paths must be separate input and output trees")
    groups = json.loads((BASE_DIR / "hook-plans.json").read_text(encoding="utf-8"))
    results = members(root, groups)
    dst.mkdir(exist_ok=False)
    for name, data in results.items():
        p = dst / name
        p.parent.mkdir(parents=True, exist_ok=True)
        with p.open("xb") as f:
            f.write(data)
        print(h(data), name)

if __name__ == "__main__":
    if len(sys.argv) != 3:
        sys.exit("usage: apply_hooks.py <pinned input tree> <new output directory>")
    replay(*(Path(p) for p in sys.argv[1:]))
