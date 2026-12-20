"""Check saved bytes. Run with --live to list later changes. No writes by default."""
from pathlib import Path
from hashlib import sha256
import zipfile, sys
here=Path(__file__).resolve().parent
root=here.parents[2]
out=here/'sources-and-history.zip'
def original_files():
 for d in ['overleaf','formalization','research','archive']:
  for p in (root/d).rglob('*'):
   if any(q in p.parts for q in ('.git','.lake','proof-optimization','__pycache__','.DS_Store')):continue
   if p.is_file() and not p.is_symlink():yield p.relative_to(root)
 for name in ['README.md','output/manuscript-workflow/currents/final/main.pdf','output/manuscript-workflow/currents/final/main.aux']:
  if (root/name).is_file():yield Path(name)
def H(b):return sha256(b).hexdigest()
def collect():
 orig=sorted(original_files())
 hashes=[]
 with zipfile.ZipFile(out,'x',compression=zipfile.ZIP_DEFLATED,compresslevel=5) as z:
  for p in orig:
   b=(root/p).read_bytes()
   z.writestr(str(p),b)
   hashes.append(H(b)+'  '+str(p))
 (here/'files.sha256').write_text('\n'.join(hashes)+'\n')
 (here/'archive.sha256').write_text(H(out.read_bytes())+'  '+out.name+'\n')
if '--capture' in sys.argv:collect()
assert H(out.read_bytes())==(here/'archive.sha256').read_text().split()[0]
hashes={l[66:]:l[:64] for l in (here/'files.sha256').read_text().splitlines()}
with zipfile.ZipFile(out) as z:
 assert len(z.namelist())==len(hashes) and set(z.namelist())==set(hashes)
 for name,want in hashes.items():assert H(z.read(name))==want,name
print('Verified',len(hashes),'files;',out.stat().st_size,'bytes;',H(out.read_bytes()))
if '--live' in sys.argv:
 actual={str(p):H((root/p).read_bytes())for p in original_files()}
 diff=[name for name in set(hashes)|set(actual)if hashes.get(name)!=actual.get(name)]
 print('Differences from snapshot:',len(diff))
 for name in sorted(diff):print(name)
