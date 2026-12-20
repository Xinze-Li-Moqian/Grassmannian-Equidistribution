from config import *
F=W/'final'
U=read('units')
A=read('assets')
H=read('labels',F)
Q=json.loads((F/'audit.json').read_text())
REL=json.loads((F/'published.json').read_text())
full_name="A C∞-closing lemma and equidistribution of closed geodesics on surfaces"
project=REL['project']
mamani="https://arxiv.org/pdf/2309.08091v2#page=13"
gr="https://arxiv.org/pdf/1703.07455v2#page=28"
grdef="https://arxiv.org/pdf/1703.07455v2#page=27"
short="""缩短面积比例的说明，四个主定理保留原句
分清度量、向量场和接触形式的扰动范围
按两个开集的证明分别说明平均与单条收敛
注明重走的质量，固定径向识别和投影方向
说明底面满支撑如何帮助在切丛中找周期向量
区分实时间上的平行法向与底面定向
分开切向拉回和余切输运，图注明示平坦模型
写出子级数的连续性和正频构造的两个边界项
核对旋转求导的负号与变系数项的消去
点明本文对不变概率另要求速度反演对称
按方向选时，对频率一致，交代截断与求和
说明两次回返之间如何控制轨道到周期轨道的距离
分开局部解析常值性与单边频谱的全局传播
核对非零扭转、圆盘正合性和迹判据的符号
区分变时和定时微分，再从稠密性推出泛性
说明为何比较相交线段对的质量
将有序交数约定单列为定义，核对两层覆盖的权重
区分同度量交数等式与异度量上界，核对面积常数
分开起时矩形和切平面差集，依次取两个极限
保留未归一面积，说明有限个测试的共同逼近
用竞争曲线给出长度变分，核对固定类的连续性
同一内点匹配各项积分，再固定一个泛型度量
从周期向量稠密回到指定初值，拉回不改变周期
球面上由正模单射性和共轭递推，保留平坦反例
分开周期提升和测度提升，核对末段时间差及出处""".splitlines()
assert len(U)==len(short)==25 and all(u['status']=='checked' for u in U)
assert Q['pages']==REL['matched_rendered_pages']==41
for u,z in zip(U,short):
 u['short']=z
 u['place']=u['location'].replace(' opening',' 节首')
 u['where']=(u['location'].split()[0]+' 节首' if 'opening' in u['location'] else u['location'])
 u['art']='、'.join('图 '+a['number'] if a['number'] else '内图 '+a['id'][1:] for a in A if a['unit']==u['id'] and a['status']=='checked')
priorities=[
 ('U025','39–40','§7.2　周期拼接的依据','确认是否只保留无焦点情形的直接出处。注意相邻位移差的界以及末段可能越过周期终点。'),
 ('U019','32–33','§5.3　两个面积因子','逐项核对有序重数与四种取向的 1/4 权重。起时矩形给出 s²，切平面差集给出正弦因子。'),
 ('U022','35–37','§6.2　共同极大点','先固定聚点，再比较变动参数。式 (6.2) 中所有测试共用一个内点，随后才用 Baire 论证固定度量。'),
 ('U011','16–17','§4.1　解析估计','三个时刻的邻域先固定，再按余方向选时。对所有频率一致的下界与有限阶截断是关键。'),
 ('U015','24–28','§4.4–4.5　扭转与延拓','核对迹的符号、所有迭代的非退化条件，以及变时微分投影到流向商空间后消失的一项。')]
# Exact excerpts are checked against both versions before typographic substitution.
examples=[
 ('U001','1','摘要',r'As a consequence, we obtain a $C^\infty$ closing lemma for geodesic flows on surfaces.',r'Given any smooth metric and any unit tangent vector, we can therefore perturb the metric arbitrarily little in $C^\infty$ so that the prescribed vector still has unit length and lies on a periodic orbit.','摘要明确任给的向量在新度量下仍为单位向量，且它本身位于周期轨道上。'),
 ('U019','33','两个位置',r'A meeting at times $sp,sq$ with $0\leq p,q\leq1$ implies $\zeta=pv-qw+O(s)$ uniformly by Taylor expansion in normal coordinates at $x$.',r'At times $sp$ and $sq$, $0\leq p,q\leq1$, the two positions are \[ pv \qquad\text{and}\qquad \zeta+qw+O(s), \] respectively.','并列两个位置后，差集中的负号可以直接核对。随后说明余项为何一致，并先固定闭邻域。'),
 ('U022','36','极大点趋于零',r'Since $Q_n(t_n)\ge Q_n(0)\to0$, we have $0\le-|a|^2$.',r'Passing to the limit in $Q_n(0)\leq Q_n(t_n)$ gives \[ 0\leq\Len{g_a}(C_g)-\int_M e^{a\cdot f}\,\dd\Ar{g}-|a|^2 \leq -|a|^2. \]','中间量把极大性和长度上界连起来。先在固定聚点 a 处取极限，再用长度元之比过渡到变动点。')]
def normalize(x):return ' '.join(x.split())
for uid,p,head,orig,now,note in examples:
 u=U[int(uid[1:])-1]
 a,b=('main.tex','main.tex') if uid=='U001' else (u['baseline_source'],u['actual_file'])
 for r,f,x in ((B,a,orig),(F/'source',b,now)):
  assert normalize(x) in normalize((r/f).read_text()),(f,x)
if __name__=='__main__':
 report=f"""# 论文修订验收报告

*{full_name}*  
Xinze Li and Yangyang Li · 2026 年 12 月 18 日

**25 个修订单元全部通过本轮编辑检查，0 个阻塞。** [Overleaf](%s) 的 main 已更新到 8296035。重新克隆、从零编译并比对后，57 个源文件和 41 页渲染全部匹配。主仓库未暂存、提交或推送。

[定稿 PDF](final/main.pdf) · [可编译源码](final/source.zip) · [三页报告](final/report.pdf) · [离线逐段对照](final/review.html) · [写作规范](STYLE.md) · [单元表](units.csv) · [图件表](assets.csv)

## 请作者优先核对

**第 39–40 页，§7.2。** [Mamani v2 的引理 6.2](%s) 按字面从返回距离足够小推出时间很短，却未对时间加上界。取周期点及其正周期的大倍数，返回距离为零而时间可任意大。引理 6.3 的证明用到它，单凭此点不能否定定理 6.1。本文仅在无焦点情形使用周期拼接，已补列 [Gelfert–Ruggiero 推论 6.4](%s) 及其[时间约定](%s)，保留原引用和证明。建议决定是否只留直接出处。§7 未用于四项主结论。详见[数学疑点](ISSUES.md)。

"""%(project,mamani,gr,grdef)
 for uid,pp,name,note in priorities[1:]:
  report+=f'- [第 {pp} 页，{name}](units/{uid}/review.md)　{note}\n'
 report+="""
## 重点前后对照

|位置|原稿|定稿及理由|
|---|---|---|
|摘要|只说得到光滑闭合引理。|点明任意初始单位向量，在新度量下保持单位且本身周期。|
|§5.3|由相交直接写出位移。|将 pv 和 ζ+qw+O(s) 放在同一切平面，再取差集。给出一致余项、固定闭邻域和退化情形。|
|§6.2|由极大性直接跳到 0≤−∣a∣²。|写出中间极限，区分极大性给的下界与长度比较给的上界。没有对极限求导。|

[两段校准](checks/calibration-notes.md) · [六处随机抽样和三处定点原文](LANGUAGE.md) · [逐段判断](PARAGRAPHS.md) · [全文文字与版面差异](final/manuscript.diff)。§4.3 的有限平移乘积已能说明最低非零模唯一，保留原有篇幅。

## 验收结果

- **数学**　四个主定理在扣除新增的定位标签后与原稿逐字相同。26 个编号公式去除空白、标签后相同。按结论反查到两条分支、支集与刚性、交数与变分选取，未发现需要改变主定理或核心证明的缺口。详见[核对底稿](MATH.md)、[独立审读](REFEREE.md)、[陈述对照](final/statements.csv)和[无编号陈列及行内核对](FORMULAS.md)。本轮是编辑审读，未做形式化证明认证。
- **文献**　[40 个条目](final/literature.csv)均有正文调用。Anosov、Yau、Flaminio 的相关原页未直接取得。Pugh 用俄译本与后文，Almgren 核开篇，Pitts 与 Schoen–Simon 核提要或条目及后文。Rifford 的底点公式疑为排印误，正文独立给出正确的拉回条件。详见[逐项出处与限制](SOURCES.md)。
- **结构**　[纯迁移版](stage1/source.zip)与原版逐页图像及文字 40/40 一致。七节、25 个单元及 22 件图各输入一次。114 个旧标签全留，增加 13 个。将既有交数约定单列为定义 5.2，原引理 5.2、命题 5.3 顺延为 5.3、5.4。无其他旧标签改号。见[编号对照](final/labels.csv)和[标题及书签](final/headings.csv)。
- **图件**　保留 19 幅编号图与 3 个嵌入图式。A018 建议只并入图 14 的几何部分，A024 建议改画末段可越过周期终点的情况。两件[替代预览](CANDIDATES.md)均未入稿。
- **排版**　独立编译稳定，无警告、坏盒、未解析引用或已知可见缺陷。39 项书签、348 个链接区域均已核对。保留了绿色来源说明、唯一人工标志和原宏。PDF 中组合公式的复制顺序仍依赖阅读器，精确引用请用源码。参见[逐页记录](LAYOUT.md)和[发布核验](SYNC.md)。

## 各单元结果

状态 checked 表示完成本轮机器编辑与核查，不增加作者人工审读标记。点击编号可查本轮快照、调用关系、数学和图件记录。页码指正文，浮动图的实际页见图件表。

|单元|章节|页|状态|主要改动或核查|
|---|---|---:|---|---|
"""
 for u in U:
  report+=f"|[{u['id']}](units/{u['id']}/review.md)|{u['place']}|{u['final_pages']}|{u['status']}|{u['short']}|\n"
 report+="""
卷首、提纲与书目另见[复核记录](checks/front/review.md)。本地正式入口为 overleaf/main.tex，原目录里的旧 PDF 和 ZIP 仍是历史归档。本轮交付使用上方链接。[过程记录](PROGRESS.md) · [校验和恢复](RESUME.md)
"""
 (W/'REPORT.md').write_text(report.replace('  \n','\n\n'))
 print('summary checked',len(report))

