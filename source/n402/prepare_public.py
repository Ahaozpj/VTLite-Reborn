#!/usr/bin/env python3
"""Prepare N402 from an already verified local N401 project, then package the entire tree."""
import argparse, hashlib, io, json, pathlib, re, stat, tarfile, zipfile
P=pathlib.Path; sha=lambda b:hashlib.sha256(b).hexdigest()
def need(ok,msg):
 if not ok: raise ValueError(msg)
def read_manifest(root):
 d={}
 for l in (root/'SHA256SUMS').read_text().splitlines():
  h,n=l.split('  ',1);q=P(n);need(not q.is_absolute() and '..' not in q.parts and '\\' not in n and n not in d,'unsafe manifest');d[n]=h
 return d
def write(p,b):p.write_bytes(b)
def dump(d):return (json.dumps(d,indent=2,sort_keys=True)+'\n').encode()
PATS=[rb'AIza[0-9A-Za-z_-]{35}',rb'-----BEGIN (?:[A-Z]+ )?PRIVATE KEY-----',rb'(?:gh[pousr]_[A-Za-z0-9]{36,}|github_pat_[A-Za-z0-9_]{40,})',rb'https?://drive\.google\.com/']
def screen(b,n):need(not any(re.search(p,b) for p in PATS),'sensitive pattern in '+n)
def main():
 a=argparse.ArgumentParser(description=__doc__);a.add_argument('root',type=P);a.add_argument('patch',type=P);a.add_argument('vendor',type=P);a.add_argument('archive',type=P);v=a.parse_args(); root=v.root.resolve(); cfg=json.loads(v.patch.read_text()); m=read_manifest(root);need(len(m)==55427,'N401 inventory');need(sha((root/'SHA256SUMS').read_bytes())==cfg['base_manifest_sha256'],'N401 manifest mismatch')
 for n,h in m.items():need(not (root/n).is_symlink() and sha((root/n).read_bytes())==h,'N401 input mismatch '+n)
 for n,c in cfg['patches'].items():
  p=root/n;b=p.read_bytes();need(sha(b)==c['before'],'before mismatch '+n)
  if c['type']=='redact':
   b,k=re.subn(PATS[0],b'REBORN_GOOGLE_API_KEY_NOT_CONFIGURED',b);need(k==1,'key count')
  elif c['type']=='replace':
   b0=c['old'].encode();need(b.count(b0)==1,'replacement count');b=b.replace(b0,c['new'].encode())
  elif c['type']=='json':
   d=json.loads(b)
   for path,old,new in c['edits']:
    obj=d
    for k in path[:-1]:obj=obj[k]
    need(obj[path[-1]]==old,'old JSON mismatch');obj[path[-1]]=new
   b=dump(d)
  elif c['type']=='text':b=c['text'].encode()
  else:raise ValueError('unknown patch type')
  need(sha(b)==c['after'],'after mismatch '+n);write(p,b);m[n]=sha(b)
 vendor=v.vendor.read_bytes();need(sha(vendor)==cfg['vendor_sha256'],'vendor mismatch');p=root/'tools/native/vendor.tar.gz';p.parent.mkdir(parents=True,exist_ok=True);need(not p.exists(),'vendor collision');write(p,vendor);m['tools/native/vendor.tar.gz']=sha(vendor)
 for n,s in cfg['new_files'].items():
  p=root/n;p.parent.mkdir(parents=True,exist_ok=True);need(not p.exists(),'new file collision');b=s.encode();write(p,b);m[n]=sha(b)
 manifest=''.join(f'{h}  {n}\n' for n,h in sorted(m.items())).encode();need(sha(manifest)==cfg['public_manifest_sha256'],'public file manifest differs');write(root/'SHA256SUMS',manifest)
 m['SHA256SUMS']=sha(manifest);need(len(m)==55429+len(cfg['new_files']),'public file count')
 need(not v.archive.exists(),'archive already exists')
 with zipfile.ZipFile(v.archive,'w',compression=zipfile.ZIP_DEFLATED,compresslevel=5) as z:
  for n,h in sorted(m.items()):
   p=root/n;b=p.read_bytes();need(sha(b)==h,'file changed '+n);screen(b,n)
   need(p.suffix.lower() not in ('.p12','.pfx','.jks','.keystore','.idsig','.dex'),'prohibited binary');need(p.suffix.lower()!='.apk' or n=='scripts/framework/1.apk','client APK not allowed')
   if n.endswith(('.apk','.jar','.zip')):
    with zipfile.ZipFile(io.BytesIO(b)) as sub:
     for e in sub.infolist():
      if not e.is_dir():screen(sub.read(e),n+'/'+e.filename)
   if n=='tools/native/vendor.tar.gz':
    with tarfile.open(fileobj=io.BytesIO(b),mode='r:gz') as sub:
     for e in sub:
      need(e.isdir() or e.isfile(),'unsafe vendor entry')
      if e.isfile():screen(sub.extractfile(e).read(),n+'/'+e.name)
   i=zipfile.ZipInfo('VTLite-Reborn/'+n,(2026,12,7,0,0,0));i.create_system=3;i.external_attr=(stat.S_IFREG|(p.stat().st_mode&0o777))<<16;i.compress_type=zipfile.ZIP_DEFLATED;z.writestr(i,b,compresslevel=5)
 with zipfile.ZipFile(v.archive) as z:
  need(len(z.namelist())==len(m) and len(set(z.namelist()))==len(m),'archive inventory');need(all(sha(z.read('VTLite-Reborn/'+n))==h for n,h in m.items()),'archive integrity')
 print('PASS: full source ZIP',len(m),'files',v.archive.stat().st_size,'bytes',hashlib.file_digest(v.archive.open('rb'),'sha256').hexdigest(),flush=True)
if __name__=='__main__':main()
