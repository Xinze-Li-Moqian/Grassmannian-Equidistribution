"""Align original and final paragraphs by actual boundaries and account for each changed passage."""
from paper import *
from difflib import SequenceMatcher
R=F/'source'
reasons={}
for line in (N/'decisions.txt').read_text().splitlines():
 if not line.strip():continue
 k,i,what,why=line.split(' ',3);reasons[k,int(i)]=(what,why)
def blocks(path):
 ls=path.read_text().splitlines()
 ranges=[(n,line) for n,line in enumerate(ls,1) if line.strip()]
 blocks_=[]
 for n,line in ranges:
  if not blocks_ or n!=blocks_[-1][1]+1:blocks_.append([n,n,line])
  else:
   blocks_[-1][1]=n
   blocks_[-1][2]+='\n'+line
 assert len(blocks_)==len(re.split(r'\n\s*\n',path.read_text().strip()))
 return [None]+blocks_
def span(x,y):return str(x) if x==y else f'{x}–{y}'
def pair(k,j):
 if k=='U004':
  if j in (7,8):return 0
  if j>8:return j-2
 if k=='U017' and j>=12:return 12
 if k=='U018' and j>=9:return j-1
 if k=='U025' and j==13:return 12
 return j
if __name__=='__main__':
 allrows=[]
 changed=[]
 blocks_count=0
 for k,v in us.items():
  file=v['source']
  b=blocks(S/file)
  a=blocks(R/file)
  blocks_count+=len(b)-1
  last=table(W/'units'/k/'paragraphs.csv')
  assert len(b)==len(last)+1
  rows=[]
  for j,(l,r,t) in enumerate(a[1:],1):
   i=pair(k,j)
   if i:
    start,end,old=b[i]
    assert old.strip()==last[i-1]['new_text'].strip()
    baseline=last[i-1]['reason']
   else:
    start=end=old=baseline=''
   if t==old:
    assert (k,j) not in reasons,(k,j,t[:32])
    decision='保留';detail='保留原有写法。'
    status='逐字保留'
   else:
    decision,detail=reasons[k,j]
    status='新增' if not i else ('拆分' if k=='U017' or (k=='U018' and j in [8,9]) or (k=='U025' and j>11) else '修订')
   z=dict(unit=k,old_paragraph=i or '',old_source=file,old_lines=span(start,end),new_paragraph=j,new_source=file,new_lines=span(l,r),comparison=status,judgment=decision,reason=detail,old_text=old,new_text=t,prior_review=baseline)
   rows.append(z)
   if status!='逐字保留':changed.append(z)
  assert set(range(1,len(b)))=={row['old_paragraph'] for row in rows if row['old_paragraph']},k
  save(N/'units'/k/'paragraphs.csv',rows)
  allrows+=rows
 assert len(changed)==len(reasons)
 save(F/'paragraphs.csv',allrows)
 save(F/'changed-paragraphs.csv',changed)
 print(blocks_count,len(allrows),len(changed),Counter(q['comparison'] for q in allrows))
 deltas=[]
 who={q['source']:q['id'] for q in table(N/'units.csv')+table(N/'assets.csv')}
 for f in expand(R)[1]:
  x=(S/f).read_text().splitlines(keepends=True) if (S/f).exists() else []
  y=(R/f).read_text().splitlines(keepends=True)
  if x==y:continue
  for act,i,j,l,r in SequenceMatcher(None,x,y,autojunk=False).get_opcodes():
   if act=='equal':continue
   deltas.append(dict(owner=who[f],file=f,change=act,start_old=i+1,count_old=j-i,start_new=l+1,count_new=r-l,before=''.join(x[i:j]),after=''.join(y[l:r])))
 assert set(q['file'] for q in deltas)==diff(tex(S),tex(R))
 save(F/'changes.csv',deltas)
 print('Source changes',len(deltas),'in',len({q['file'] for q in deltas}))

