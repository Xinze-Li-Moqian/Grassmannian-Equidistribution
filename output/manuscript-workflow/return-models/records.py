from blocks import *
from difflib import SequenceMatcher
prior=W/'notation'
full=[]
delta=[]
reasons={
3:('引图与版式','将首返截面的图引移至下段谈迭代处。只在本小节缩短陈列间距，避免保面积推导和乘子定义跨页。'),
5:('引图','定义完无理椭圆型后，引出双曲与椭圆两类线性返回的对照图。'),
6:('新增图 9','直接采用作者给出的 TikZ。图注明确两组乘子、空心点与实心点的对应，并限定右图的不变环面。'),
7:('明确迭代对象','把截面与迭代映射写作 Σ 与 Φ。原图 9(a) 现为图 10(a)，在这里首次回引。'),
13:('分页','把引理 4.3 证明开头的轨道构造、公式和正则性放在同一页。去掉分页环境后证明逐字相同。')}
for k,v in us.items():
 file=v['source']
 old=blocks(S/file)
 latest=blocks(R/file)
 history=table(prior/'units'/k/'paragraphs.csv')
 assert len(old)==len(history)+1
 rows=[]
 for j,(l,r,t) in enumerate(latest[1:],1):
  i=(0 if j==6 else j-1 if j>6 else j) if k=='U012' else j
  item=history[i-1].copy() if i else {}
  if i:
   a,b,y=old[i];assert y==item['new_text']
  else:a=b=y=''
  unchanged=t==y
  assert unchanged!=bool(k=='U012' and j in reasons)
  act,why=('保留','与 ff02169 正文相同。') if unchanged else reasons[j]
  z=dict(unit=k,old_paragraph=i or '',old_source=file,old_lines=span(a,b),new_paragraph=j,new_source=file,new_lines=span(l,r),comparison='逐字保留' if unchanged else ('修订' if i else '新增'),judgment=act,reason=why,old_text=y,new_text=t,prior_review=item.get('reason',''))
  rows.append(z)
  if i:
   item.update(new_paragraph=j,new_lines=span(l,r),new_text=t)
   if not unchanged:
    if item['comparison']=='逐字保留':item.update(comparison='修订',judgment=act,reason=why)
    else:item.update(judgment=item['judgment']+'与'+act,reason=item['reason']+why)
   full.append(item)
  else:full.append(z)
 assert {u['old_paragraph'] for u in rows if u['old_paragraph']}==set(range(1,len(old)))
 (N/'units'/k).mkdir(parents=True,exist_ok=True)
 save(N/'units'/k/'paragraphs.csv',rows)
 delta+=rows
assert len(delta)==len(full)==281
assert sum(q['comparison']!='逐字保留' for q in delta)==5
for stem,rows in [('paragraphs',full),('paragraphs-delta',delta)]:
 for q in rows:
  for side,tree in [('old',S if rows is delta else N/'before/source'),('new',R)]:
   if q[side+'_paragraph']:
    n=int(q[side+'_paragraph']);file=q[side+'_source'];a,b,blk=blocks(tree/file)[n]
    assert blk==q[side+'_text'] and span(a,b)==q[side+'_lines']
   else:assert not q[side+'_text']
 print(stem,Counter(q['comparison'] for q in rows))
 save(F/(stem+'.csv'),rows)
 save(F/('changed-'+stem+'.csv'),[q for q in rows if q['comparison']!='逐字保留'])
for name,base in [('changes',N/'before/source'),('changes-delta',S)]:
 deltas=[]
 who={q['source']:q['id'] for q in list(us.values())+list(assets.values())}
 for f in expand(R)[1]:
  x=(base/f).read_text().splitlines(keepends=True) if (base/f).exists() else []
  y=(R/f).read_text().splitlines(keepends=True)
  if x==y:continue
  for act,i,j,l,r in SequenceMatcher(None,x,y,autojunk=False).get_opcodes():
   if act=='equal':continue
   deltas.append(dict(owner=who[f],file=f,change=act,start_old=i+1,count_old=j-i,start_new=l+1,count_new=r-l,before=''.join(x[i:j]),after=''.join(y[l:r])))
 assert set(q['file'] for q in deltas)==diff(tex(base),tex(R))
 save(F/(name+'.csv'),deltas)
 print(name,len(deltas),'files',len(set(q['file'] for q in deltas)))
for f in ['equations','statements']:
 q0=table(prior/'final'/(f+'.csv'))
 q1=table(F/(f+'.csv'))
 for a,b in zip(q0,q1):
  assert (a['label'],a['final'],a['number'])==(b['label'],b['final'],b['number'])
  a['page']=b['page']
 save(F/('notation-'+f+'.csv'),q0)
forms=(prior/'formulas.py').read_text().replace("R=F/'source'","R=F/'source'\nS=N/'before/source'")
Path('formulas.py').write_text(forms)
exec(compile(forms,'formulas.py','exec'))
