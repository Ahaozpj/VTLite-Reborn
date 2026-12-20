#!/usr/bin/env python3
"""Verify the exact curated cumulative snapshot; does not run packaged source."""
import hashlib, json, pathlib, sys
root=pathlib.Path(__file__).resolve().parent
def check(ok,why):
    if not ok: raise ValueError(why)
def digest(b): return hashlib.sha256(b).hexdigest()
try:
    manifest=json.loads((root/'MANIFEST.json').read_text(encoding='utf-8'))
    files=manifest['files']
    check(all(not p.is_symlink() for p in root.rglob('*')), 'symlink in package')
    actual={p.relative_to(root).as_posix() for p in root.rglob('*') if p.is_file()}
    check(actual==set(files)|{'MANIFEST.json','SHA256SUMS'},'path set differs')
    for name,row in files.items():
        b=(root/name).read_bytes()
        check(len(b)==row['size'] and digest(b)==row['sha256'],name)
    sums=(root/'SHA256SUMS').read_text().splitlines()
    expected=[f'{digest((root/name).read_bytes())}  {name}' for name in sorted(actual-{'SHA256SUMS'})]
    check(sums==expected,'checksum list differs')
    print(f'PASS: {len(files)} manifest files, {len(sums)} checksums')
except (OSError,ValueError,TypeError,KeyError) as e:
    sys.exit(f'FAIL: {e}')
