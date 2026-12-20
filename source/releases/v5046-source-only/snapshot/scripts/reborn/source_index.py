#!/usr/bin/env python3
"""Find active sources for pinned DEX definitions. Never collapse duplicate descriptors."""
import argparse, csv, io, json, pathlib, re, sys, zipfile

def load(source):
    p=pathlib.Path(source)
    if p.is_dir():
        names={x.relative_to(p).as_posix() for x in p.rglob('*') if x.is_file()}
        read=lambda n:(p/n).read_text(encoding='utf-8')
    else:
        z=zipfile.ZipFile(p)
        roots={x.filename.split('/',1)[0] for x in z.infolist() if not x.is_dir()}
        if len(roots)!=1: raise ValueError('Expected exactly one root directory')
        root=roots.pop()+'/'
        names={x.filename[len(root):] for x in z.infolist() if not x.is_dir()}
        read=lambda n:z.read(root+n).decode('utf-8')
    migration={}
    if 'migration/n395/java-migration.json' in names:
        migration={(v['dex'],d):v['java'] for d,v in json.loads(read('migration/n395/java-migration.json'))['classes'].items()}
    out=[]; missing=[]
    for r in csv.DictReader(io.StringIO(read('migration/n375/target.tsv')),delimiter='\t'):
        dex=r['dex']; desc=r['class']; body=desc[1:-1]
        if (dex,desc) in migration:
            path=migration[dex,desc];kind='java_migrated'
        elif dex=='classes11.dex':
            path='app/src/main/java/'+body.split('$',1)[0]+'.java'; kind='java_owner'
        else:
            shard='smali' if dex=='classes.dex' else 'smali_'+dex[:-4]
            path='smali/'+shard+'/'+body+'.smali'; kind='smali_definition'
        if path not in names: missing.append((dex,desc,path))
        out.append({'dex':dex,'descriptor':desc,'source':path,'kind':kind,'present':path in names})
    if missing: raise ValueError(f'{len(missing)} unmapped definitions; examples: {missing[:3]}')
    return out

def main():
    p=argparse.ArgumentParser(description=__doc__); p.add_argument('project',help='Private source ZIP or extracted project root'); p.add_argument('query',nargs='?',help='Exact descriptor or dotted fully-qualified class name'); p.add_argument('--all',action='store_true',help='Write complete JSON index'); p.add_argument('--dex',help='Restrict to a DEX filename'); args=p.parse_args()
    rows=load(args.project)
    if args.all: result=rows
    elif args.query:
        d=args.query if args.query.startswith('L') and args.query.endswith(';') else 'L'+args.query.replace('.','/')+';'
        result=[r for r in rows if r['descriptor']==d and (not args.dex or r['dex']==args.dex)]
    else: p.error('supply query or --all')
    print(json.dumps(result,ensure_ascii=False,indent=2)); return 0 if result else 1
if __name__=='__main__': sys.exit(main())
