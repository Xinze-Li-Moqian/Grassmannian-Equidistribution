from guards import *
from blocks import *
guard_release()
fast=N/'checks/first-clean'
middle=N/'checks/anchor-split'
labels1=labels(F)
assert labels1['def:currents']['page']==labels1['fig:endpoints']['page']==labels1['def:counting-current']['page']==34
delivery=table(N/'records/status.csv')
d=next(v for v in delivery if v['id']==uid(17))
if d['run']!='final':
 assert d['run']=='units/U017/v2' and d['digest']==h(fast/'source'/un(17))
 save(N/'records/first-checks.csv',delivery)
 d.update(digest=h(R/un(17)),run='final',review='第 33–35 页，附加检查将定义 5.2 标签移到首句末，整条定义与图 16、定义 5.3 同在第 34 页。原有序交数、单侧轴与双覆盖的重数结论保持。')
 save(N/'records/status.csv',delivery)
for v in delivery:
 assert v['digest']==h(R/v['source'])
 assert tex(N/v['run']/'source')[v['source']]==v['digest']
records=[]
for doc,name in [(fast,'初次独立编译'),(middle,'去除同页约束'),(F,'定稿')]:
 x=PdfReader(doc/'main.pdf');q=labels(doc)['def:currents']
 t1=(doc/'text.txt').read_text().split('\f')
 start,end=[next(i for i,z in enumerate(t1,1) if term in z) for term in ['Definition 5.2 (Geodesic','Two lines are linked']]
 dest=1+x.get_destination_page_number(x.named_destinations[q['dest']])
 assert t1[33].find('Figure 16.')>0
 records.append(dict(pass_name=name,aux=q['page'],pdf=dest,first=start,last=end,caption=34,ok=dest==q['page']==start==end==34))
assert records[-1]['ok']
save(F/'anchor.csv',records)
save(F/'passes.csv',[dict(page=i,first=h(fast/f'pages/page-{i:02}.png'),final=h(F/f'pages/page-{i:02}.png'),same=h(fast/f'pages/page-{i:02}.png')==h(F/f'pages/page-{i:02}.png'))for i in range(1,48)])
for n,v in us.items():
 assert not (v['source'] in changed_files) or n in keys
raw=(N/'NOTATION.md').read_text()
table0=[e.strip('|').split('|') for e in raw.splitlines() if e.startswith('|')]
save(F/'notation.csv',[dict(zip(table0[0],row))for row in table0[2:]])
assert all(len(row)==len(table0[0]) for row in table0)
print('Verified actual locations and matching checks',records[-1])
print('identical pages first clean build',sum(row['same']=='True' for row in table(F/'passes.csv')))
print('notation pairs',len(table0)-2)

