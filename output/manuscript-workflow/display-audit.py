from formula import *
details={}
def maprow(n,i,j,old,new,msg):details[('U%03d'%n,i,j)]=(old,new,msg)
maprow(8,13,13,'','185–198','先用完整级数的绝对收敛配对，保留双线性下的 −k。另给 Cʳ⁺² 控制，适用于单边子级数。')
maprow(8,14,14,'','200–208','复合流沿 −t，求导产生负号。X 无散度，转置再反号。')
maprow(8,15,0,'','210–211','移入行内。由 [V,H]=−X 得 [V,η±]=(H±iX)/2=±iη±。')
maprow(8,16,15,'','210–216','去掉一次代入，仍由 ik 和 ±i 相加得到 i(k±1)。')
maprow(8,17,0,'','217–220','回引 (3.5)，保留来自 k−1 的 η+ 和来自 k+1 的 η−。')
maprow(8,18,16,'470–475','248–252','实分布的正负模共轭，常数模单计。原来的两条等式并列，包含 2Xf=0。')
maprow(8,19,0,'','253–257','对 F 用 (3.5)，k≤−2 时两项均无贡献。下一组专算 −1 与 0。')
maprow(8,20,17,'','258–263','负一模靠 η−(1)=0，零模靠 F₁=0。两项顺序和指标未变。')
maprow(8,21,18,'','270–273','积分哑变量改成 φ，与输出变量 θ 分开。相位是 −ikφ，条件概率无额外 2π 因子。')
maprow(8,22,0,'','274–275','改为行内。对单位模的相位取概率平均，绝对值至多 1。')
maprow(8,23,0,'','275–277','改为行内。反演平移 π 产生 (−1)ᵏ，故奇模为零。条件概率反演性在 (3.4) 后已给。')
maprow(9,2,2,'540–546','21–30','正指数 2ijt 分部积分给 −2ij，虚部取实余弦系数，再乘正频系数 2 得 −4j。')
maprow(15,0,4,'890–896','190–203','原来用文字比较微分。变动时间导数为正号，返回点是 w。投影到流向商空间后只余定时微分。')
maprow(17,0,2,'94–107','103–112','原来用文字平均。提升后加上换层像并除 2，单侧闭曲线的投影按两次遍历计。')
maprow(19,0,4,'359–363','110–120','两段在同一切平面的位置为 pv 和 ζ+qw+O(s)。先作坐标展开再按 s 缩放，故余项为 O(s)。')
maprow(19,4,5,'364–373','122–133','固定闭集属于 (v,ζ,w) 乘积，差集按 v 减 w。先取 s 的上极限再缩小 ε，平行时截面面积为零。')
maprow(22,4,4,'142–148','44–52','同一类在两个度量取下确界，长度比夹在指数上下界之间。取对数后为同一不等式，le 和 leq 同义。')
maprow(22,0,5,'148–151','52–59','把已有极限写完整。极大性给左界，积分上界和负二次罚项给右界，迫使 a=0。')
maprow(22,0,6,'170–178','80–90','把对角选取移入陈列。类与权重都取 n(m)，上标 (m) 记录本轮的测试组与球。')
maprow(25,0,1,'121–130','71–82','写出长度为 L 的时间平均。因 λ 不变，平均的积分与原积分相等，重复取点允许有理权。')
maprow(25,0,2,'132–140','85–98','起点 j(L+T)+rⱼ，目标从时间零起。j=0,…,k−1，每块跟踪含端点。只界定相邻位移差。')
rows=[]
inlines=[]
fig={('U008',3):'A007',('U008',8):'A008',('U015',5):'A016'}
for u in [None]+U:
 uid=u['id'] if u else '摘要'
 a,b,ops=mm(u,display)
 pairs=[]
 for op,i,j,k,l in ops:
  if op=='equal':
   pairs.extend([(v+1,w+1) for v,w in zip(range(i,j),range(k,l))])
 pairs.extend([(x,y) for v,x,y in details if v==uid])
 assert sorted(x for x,y in pairs if x)==list(range(1,len(a)+1)),uid
 assert sorted(y for x,y in pairs if y)==list(range(1,len(b)+1)),uid
 def sortkey(pair):
  x,y=pair
  if x:return x
  m=[v for v,w in pairs if v and w>y]
  return min(m+[len(a)+1])-0.5
 for i,k in sorted(pairs,key=sortkey):
  old=a[i-1] if i else {};now=b[k-1] if k else {}
  lines=lambda t:str(t['first'])+'–'+str(t['last']) if t else ''
  f,g=list(both(u))
  action='核对陈列' if i and k else '转为正文或回引' if i else '正文转为陈列'
  if (uid,i,k) in details:
   aa,bb,msg=details[uid,i,k]
  else:
   aa=bb='';msg='折叠空白后相同。';action='相同'
   if (uid,k) in fig:
    action='嵌入图式';msg=fig[uid,k]+' 输入位置相同。图源与宿主分别核对，见 assets.csv。'
  rows.append(dict(unit=uid,old_file=f[0],oldDisplay=i or '',old_lines=lines(old),new_file=g[0],newDisplay=k or '',new_lines=lines(now),action=action,from_context=aa or lines(old),to_context=bb or lines(now),reason=msg,original=old.get('full',''),revised=now.get('full','')))
 old,now,_=mm(u,inline)
 for phase,arr,other in [('基线',old,now),('定稿',now,old)]:
  available=Counter(x['norm'] for x in other)
  seen=Counter()
  for x in arr:
   label=x['norm'];seen[label]+=1
   inlines.append(dict(unit=uid,version=phase,file=x['file'],first=x['first'],last=x['last'],ordinal=x['number'],occurrence=seen[label],in_other_version=available[label],expression=x['full']))
c=Counter(v['action'] for v in rows)
assert c=={'相同':89,'嵌入图式':3,'核对陈列':9,'转为正文或回引':5,'正文转为陈列':7}
assert sum(1 for row in inlines if row['version']=='基线')==1708 and len(inlines)==3518
write('displays',rows,F)
write('inline',inlines,F)
print(c,'inline',len(inlines))
out="""# 数学公式的排版与符号复核

[26 组编号公式](final/equations.csv) · [全部无编号陈列对照](final/displays.csv) · [行内公式位置](final/inline.csv)

## 清点口径

- 编号式按 equation 计，含内部的对齐行。两版都是 26 组。只去掉标签和空白差异后，内容逐组相同。闭合式 (1.4) 在原有编号上补了 eq:closing。
- 每处方括号数学陈列或 align* 计一组。原稿 106、定稿 108。89 组折叠空白后相同，另有三个位置嵌入无编号图式，按图源单独查。其余 9 组作了行式、符号或并列方式调整。5 组在正文或编号公式已有明确位置，7 组从原有文字、行内式转到独立陈列。
- 行内表逐个列出摘要及 25 个正文源文件中用单个美元符号包围的数学段，含图注，原稿 1,708、定稿 1,810。排除题名、宏、独立绘图源和书目。次数只表明同一单元的字面出现次数。一个公式可能改用正文或陈列，不能把计数差直接解释为数学改变。
- U008 的 A007 概率方图将总面积统一写成式 (1.1) 的记号。A008 的配对虚线与 A016 的双线推论保留。三式的调用点均随原段移动。A007 是唯一改过内部记号的图源，另有多处图注修订。

## 所有发生改排的陈列

表内行号含必要上下文。若一侧不再单独陈列，指向它的文字说明或原有调用位置。这里不将普通数学编辑审读视作形式化校验。

|单元|原稿行|定稿行|核查结果|
|---|---:|---:|---|
"""
for x in rows:
 if x['action'] not in ['相同','嵌入图式']:
  out+='|[{unit}](units/{unit}/review.md)|{from_context}|{to_context}|{reason}|\n'.format(**x)
out+="""
## 行内式回读要点

- §1.2 的 Yₜh=(Vh)∘φₜ 限于流不变的光滑 h。§3.4 对一般测试使用 χₜ=(cₜψ)∘φ₋ₜ，散度作用于整个乘积。图示的时间正负条件不进入命题。
- §2 的定义保留两类弱收敛，备注只删去重复。§3 的正频构造仍在复分布空间进行，实性只用于原分布的共轭关系。球面递推也仅在原测度为实时由正模确定负模。
- §4.1 取 L≥4，积分比较给出的两倍上界覆盖首项与尾积分，ξ=0 用连续性。§4.2 由最小周期与首次回返确定 τ(p)=T。§4.4 中缩放的常数面积因子在共轭映射两侧消掉，真迭代的行列式仍为 1。
- §5.2 的两个因子为正，Hölder 指数是 3/2 与 3，因而扇形的面积下界具有 3/2 次增长。§5.3 中 v 在参数矩形与切平面表示不同对象，图注标明各自语境。
- §6.2 的罚项为负，移项后为 +2(tₙ)ᵢ。固定参数估计只对长度取极限，未对收敛式求导。§6.3 的微分满足 β(v)=1，拉回方向保证指定位形与原周期同时保留。§7.2 只在 λ 几乎处处的纤维对提升主张唯一性。
"""
(W/'FORMULAS.md').write_text(out)

