"""Apply only the four verified Reborn font inserts to exact local Smali inputs."""
import hashlib,json,sys
from pathlib import Path
if len(sys.argv)!=3:raise SystemExit('usage: apply_font_guards.py clean-dex-tree new-output')
root=Path(sys.argv[1]).resolve();out=Path(sys.argv[2]).resolve()
if out.exists():raise SystemExit('output must not exist')
sha=lambda b:hashlib.sha256(b).hexdigest()
plans=json.loads(Path(__file__).with_name('font-inserts.json').read_text())
result={}
for p in plans:
 n=Path(p['path']); assert not n.is_absolute() and '..' not in n.parts
 b=(root/n).read_bytes()
 if sha(b)!=p['before']:raise SystemExit('wrong preimage: '+n.as_posix())
 data=b.decode('utf-8').splitlines(keepends=True)
 for at,lines in reversed(p['insert']):
  if not 0<=at<=len(data):raise SystemExit('insertion bounds')
  data[at:at]=lines
 after=''.join(data).encode('utf-8')
 if sha(after)!=p['after']:raise SystemExit('wrong postimage')
 result[n]=after
for n,b in result.items():
 p=out/n;p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(b)
 print('Exact:',n)
