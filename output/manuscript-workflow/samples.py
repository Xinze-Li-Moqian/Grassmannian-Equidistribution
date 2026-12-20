from reading import *
import random,textwrap
rng=random.Random(20261218)
keynotes={
 ('U002',9):('比较文献的范围','两篇结果都谈位置和切向信息。定稿注明一边是平均超曲面上的切超平面、被积函数在变，另一边是同一泛型度量的无向切线，并回指本文主定理。'),
 ('U008',5):('分布与测试的约定','把“用什么测度识别测试密度”和“测度怎样作用”分开。末句的双线性约定解释了随后对偶图中为什么出现 −k，也排除误用复共轭。'),
 ('U015',25):('两个不同的动力学输入','最后一句明确把存在性定理用于所选提升，横截性来自该提升所在度量的 Kupka–Smale 条件。这样不必假定底面的同宿轨在覆盖上仍为同宿。'),
 ('U019',4):('交点参数与面积','添一句单个起时区间为何长 s。两个方向固定后，两个起时可独立选取，面积 s² 的来源就与后文切平面内的正弦因子区分开了。'),
 ('U020',1):('过渡到共形变分','把对象写实。要逼近的是未归一的面积元，长度导数给沿最短代表的积分。用 approximate 保持误差趋零的含义，避免读成有限时精确相等。'),
 ('U025',6):('只对给定目标证明唯一提升','明确 E 在商空间而 χ⁻¹(E) 在单位切丛。紧性给闭的直径条件，零测结论给 λ 几乎处处单点纤维。这一步不对每个周期纤维主张唯一。')}
out=['# 英文抽查与校准复核','## 按节抽样','按正文顺序，从 [逐段总表](final/paragraphs.csv) 各节的有差异文本中抽取一对。两稿各为 136–649 个折叠空白后的字符，来源为单个原块，剔除含标题命令、环境起止、陈列、插图及列表命令的块，以便直接读连续英文。固定随机种子 20261218，方法见 [samples.py](samples.py)。各节分别有 9、0、2、7、6、1、8 对合格文本。§2 的改动多在定义、备注和证明环境中，另取定点例子。所列 TeX 来自两份实稿，首组只重排空白和行宽。']
choices=[]
def block(t,reflow=True):
 if reflow:t=textwrap.fill(' '.join(t.split()),width=82,break_long_words=False,break_on_hyphens=False)
 return '~~~tex\n'+t+'\n~~~'
for sec in range(1,8):
 pairs=[v for u,q,goal,bs in decisions() if u['location'].startswith(str(sec)) for v in bs if v['comparison']=='有差异' and ',' not in v['old_paragraph'] and all(135<len(' '.join(v[z].split()))<650 and not re.search(r'\\(?:begin|end|\[|subsection|subsubsection|item|input|caption)',v[z]) for z in ('old_text','new_text'))]
 assert len(pairs)==[9,0,2,7,6,1,8][sec-1]
 if pairs:
  v=rng.choice(pairs)
  uid=v['unit']
  title,why=keynotes[uid,v['new_paragraph']]
  choices.append(dict(section=sec,eligible=len(pairs),unit=uid,old=v['old_lines'],new=v['new_lines'],reason=why))
  out.extend([f'### §{sec}　{title}',f"**原稿**　{uid}，{v['old_lines']} 行",block(v['old_text']),f"**修订稿**　{v['new_lines']} 行",block(v['new_text']),why])
assert len(choices)==len(keynotes)
write('samples',choices,F)
out.extend(['## 定点对照','以下三处按编辑目的选取。[小样记录](checks/calibration-notes.md) 保存正式轮之前的试改，以下采用定稿。§2 的首段仅略去标签。'])
for i,a,b,c,d,title,reason in [
 (4,88,88,88,91,'§2　压缩已知结论','式 (2.1) 刚定义过平均，定理 1.1 已陈述主结论。保留投影公式及两篇外部定理号，删去对存在性与两种收敛的再次转述，下段专谈投影遗失的方向信息。'),
 (19,359,373,110,132,'§5.3　从相交时刻到位移集合','原文已有上极限和闭集控制。定稿交代缩放前速度与余项，在同一切平面并列两个位置。因此差集的负号、固定闭邻域的作用和退化时的零面积可分别核查。'),
 (22,142,149,44,60,'§6.2　共同参数的极大性','原文的对数比和结论之间多写一步。先在不变的聚点 a 处调用逐点极限，再用同一同伦类的长度比转给 t_n。由 0 和 −∣a∣² 从两端夹住的正是带罚项的极限。紧接的 (6.2) 用同一个内点，未新增正则性或凹性条件。')]:
 u=us[i-1];old=B/(u.get('baseline_source') or u['source'])
 x='\n'.join(old.read_text().splitlines()[a-1:b])
 y='\n'.join((R/u['actual_file']).read_text().splitlines()[c-1:d])
 if i==4:y=y.replace(r'\label{rem:equidistribution}','')
 out.extend(['### '+title,'**原稿**　'+u['id']+'，'+str(a)+('–'+str(b) if b>a else '')+' 行',block(x,i==4),'**修订稿**　%d–%d 行'%(c,d),block(y,i==4),reason])
out.extend(['## 克制的例子','[§4.3 第 150–156 行](final/source/sections/04-rigidity/30-local-rigidity.tex) 对平移后的函数作有限乘积。最低次数只能由所有因子的最低次项同时贡献，已经足够。正文保留这七行，没有插入单边 Fourier 级数的一般理论。','### 卷首与提纲','摘要明确同一向量在扰动后的度量下仍是单位向量。引言先由底面均布与支集得到一条周期轨道，再解释它如何用于刚性。末段把附近度量逼近和固定度量上的 Baire 论证分开。原有两处生成来源标识、相应色组和审读标志均保留。'])
(W/'LANGUAGE.md').write_text('\n\n'.join(out)+'\n')
