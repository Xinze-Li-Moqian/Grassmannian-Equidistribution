from notes import *
import gzip
from collections import defaultdict
def collect(v):
 folder=N/v
 d=N/'checks'/('sync-'+v)
 nmax=33 if v=='final' else 30
 assert (d/'text.txt').read_bytes()==(folder/'text.txt').read_bytes()
 assert not warnings(d)
 for pg in range(16,nmax+1):
  assert h(d/f'page-{pg:02d}.png')==h(folder/f'pages/page-{pg:02d}.png')
 meta=gzip.open(d/'main.synctex.gz','rt').read()
 assert 'Magnification:1000\nUnit:1\nX Offset:0\nY Offset:0' in meta
 lookup={int(i):name for i,name in re.findall(r'(?m)^Input:(\d+):.*?/source/(?:\./)?((?:sections|figures)/04-rigidity/.*\.tex)$',meta)}
 assert len(lookup)==16
 p=0
 bp=65536*72.27/72
 by=defaultdict(list)
 for line in meta.splitlines():
  if line.startswith('{'):p=int(line[1:]);continue
  if not p or p<16 or p>nmax:continue
  if line.startswith('}'):p=0;continue
  if not line or line[0]!='(':continue
  m=re.match(r'^\((\d+),(\d+):(-?\d+),(-?\d+):(-?\d+),(-?\d+),(-?\d+)',line)
  if not m:continue
  tag,no,x,y,width,ht,dp=map(int,m.groups())
  if tag not in lookup:continue
  x,y,width,ht,dp=[i/bp for i in (x,y,width,ht,dp)]
  if width<4 or ht<1 or ht+dp>500 or y-ht<53 or y+dp>730:continue
  by[lookup[tag]].append((p,no,round(y-ht,2),round(y+dp,2)))
 return by
def regions(by,file,lines):
 if not lines:return []
 numbers=set()
 for z in lines.split(','):
  a=list(map(int,z.strip().split('–')))
  numbers.update(range(a[0],a[-1]+2))
 data=[t for t in by[file] if t[1] in numbers]
 items=[]
 for pg in sorted({t[0] for t in data}):
  segs=sorted((u,v) for p,k,u,v in data if p==pg)
  for u,v in segs:
   if items and items[-1][0]==pg and u-items[-1][2]<34:items[-1][2]=max(items[-1][2],v)
   else:items.append([pg,u,v])
 return items
def prepare():
 mapped=[]
 loc={v:collect(v) for v in ('base','final')}
 for item in table(F/'section-comparison.csv'):
  a=int(item['unit'][1:]);b=int(item['part']);short=f'{a}-{b}'
  row=item.copy()
  row.update(id=short,old_source=item['source'],new_source=item['source'])
  if short=='11-2' or a==14 and b>=22:
   alt,para=(13,2) if a==11 else (15,b-1)
   fp=un(alt)
   low,hi,_=blocks(S/fp)[para]
   if alt==13:low=10
   if alt==15 and para==21:low=178
   row.update(old_source=fp,old_paragraph=str(para),old_lines=span(low,hi),old='\n'.join((S/fp).read_text().splitlines()[low-1:hi]))
  row['before']=regions(loc['base'],row['old_source'],row['old_lines'])
  row['after']=regions(loc['final'],row['source'],row['new_lines'])
  mapped.append(row)
 return mapped
if __name__=='__main__':
 rows=prepare()
 for row in rows:
  def fmt(lst):return ','.join(f'{p}/{int(u)}-{int(v)}' for p,u,v in lst)
  print(row['id'],fmt(row['before']),'=>',fmt(row['after']))
 dump(N/'checks'/'ranges.json',rows)

