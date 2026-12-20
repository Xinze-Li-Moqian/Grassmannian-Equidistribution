from paper import *
from difflib import SequenceMatcher
R=F/'source'
S=N/'before/source'
reg=re.compile(r'\\\[(.*?)\\\]|\\begin\{align\*\}(.*?)\\end\{align\*\}',re.S)
inline=re.compile(r'(?<!\\)\$(.*?)(?<!\\)\$',re.S)
def chunks(d,f,pattern):
 raw=(d/f).read_text()
 start=1
 if f=='main.tex':
  match=re.search(r'\\begin\{abstract\}(.*?)\\end\{abstract\}',raw,re.S)
  start=1+raw[:match.start(1)].count('\n');raw=match[1]
 raw=re.sub(r'(?<!\\)%[^\n]*','',raw)
 return [dict(number=i,start=start+raw[:m.start()].count('\n'),end=start+raw[:m.end()].count('\n'),tex=m[0]) for i,m in enumerate(pattern.finditer(raw),1)]
align={
 ('U004',3):([],'新增','点微分与线性对偶的方向'),
 ('U004',4):([],'新增','测度前推与积分的对偶关系'),
 ('U007',2):([2,3],'并列','两个映射的值域并列，w 的定义移到紧随的句子'),
 ('U008',2):([2],'前推','投影的常数和等权提升未变'),
 ('U011',3):([3],'配对','横向余向量与切向量的求值为负'),
 ('U011',5):([5],'配对','保留负号、反向流和正频率和式'),
 ('U011',6):([6],'配对','同一归一化相位和角导数下界'),
 ('U012',3):([],'新增','A025 两个线性映射及给定 v 的像'),
 ('U012',4):([],'移出行内','原求值公式补入自然配对'),
 ('U012',5):([],'展开','返回时间的导数产生正的流向分量'),
 ('U012',6):([3],'分列','按任意截面切向量求值，右边取 U 上的限制'),
 ('U012',7):([3],'分列','外微分与拉回交换且 d²=0，面积形式限制到 U'),
 ('U012',8):([4],'展开','固定点线性化在同一切平面上且行列式为一'),
 ('U015',2):([2],'微分','覆盖的点微分带基点，上下弱流形的切空间对应'),
 ('U019',1):([1],'前推','极限测度推到未归一的面积元'),
 ('U019',3):([],'展开','限制和缩放后取像，固定紧空间上的弱极限'),
 ('U022',1):([1],'前推','两端均以逆径向映射送到同一参考丛'),
 ('U022',7):([7],'前推','底面面积和端点对上的 current 分开取极限')}
out=[];inl=[];counts=[0,0]
for k,f in [('abstract','main.tex')]+[(k,u['source']) for k,u in us.items()]:
 a,b=[chunks(d,f,reg) for d in (S,R)]
 counts[0]+=len(a);counts[1]+=len(b)
 used=set()
 for x in b:
  mark=(k,x['number'])
  if mark in align:
   oldnums,choice,note=align[mark]
  else:
   oldnums=[y['number'] for y in a if x['tex']==y['tex'] and y['number'] not in used]
   assert len(oldnums)==1,(k,x)
   choice='逐字保留';note='原式保留'
  olditems=[a[i-1] for i in oldnums]
  used.update(oldnums)
  loc=lambda q:str(q['start'])+'–'+str(q['end'])
  out.append(dict(unit=k,file=f,old_groups=','.join(map(str,oldnums)),old_lines='、'.join(loc(y) for y in olditems),new_group=x['number'],new_lines=loc(x),action=choice,reason=note,original='\n'.join(y['tex'] for y in olditems),final=x['tex']))
 assert used==set(range(1,len(a)+1)),(k,used)
 for version,d in [('基线',S),('定稿',R)]:
  inl.extend(dict(unit=k,version=version,file=f,**q) for q in chunks(d,f,inline))
assert counts==[108,114]
assert sum(q['version']=='基线' for q in inl)==1810
save(F/'displays.csv',out)
save(F/'inline.csv',inl)
print('Unnumbered groups',counts,Counter(q['action'] for q in out),'inline occurrences',Counter(q['version'] for q in inl))

