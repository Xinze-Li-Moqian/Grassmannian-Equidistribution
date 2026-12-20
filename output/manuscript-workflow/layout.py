from config import *
from collections import Counter
F=W/'final'
original=W/'checks/first-visual'
old=W/'checks/before-mapping'
units=read('units')
assets=read('assets')
pgs=read('page-metrics',F)
notes="""题名、三段摘要、八项目录与式 (1.1) 同页，首尾均有余量。
图 1 区分样本与极限。定理 1.1、1.2 与式 (1.2)–(1.4) 均在本页。
定理 1.3、1.4 与式 (1.5) 完整。绿色从相关工作开始，来源说明可见。
两条对数导数并列，左右留白。§1.2 标题的来源说明与绿色链接保留。
证明路线结束后恢复黑色。§2 标题与正文同页，末行引出图 2。
图 2 中反向提升的 −t 清晰。引理 2.1 与定义 2.2 各自完整，分母为总长度。
图 3 在备注 2.3 两段之前。定义 2.4 三项对齐，闭图引理证明接续到下页。
图 4 置于证明两个完整段落之间。命题 3.1 及推论 3.2 完整，式 (3.1) 后接释义。
式 (3.2)、(3.3) 的正负号和右侧编号不相碰。引理 3.3 证明完整，页末为括号关系。
图 5 的三个时刻与零点分开。输运的动机与引理 3.4 同页，§3.3 留有导语。
图 6 区分虚线逆微分与对偶箭头。引理 3.5、覆盖概率图与证明连排。
定义 3.6 及转置图的 −k 可读。引理 3.7 三项齐全，证明从下页起。
分部积分估计和图 7 同页，图中两个叉号清楚。下一个引理的锚点已移至第 14 页。
引理 3.8 首句、证明与式 (3.7) 同页。§3.4 的旋转求导与二阶消失衔接。
图 8 的正反时间与图注相符。散度消去后有证毕符，末段例子跨页。
例子收尾后起 §4。引理 4.1 的相位选择与截断估计不挤压页脚。
Taylor 多项式与反演估计接续。§4.2 首返映射的拉回等式在页末，下页接解释。
图 9 中局部曲线与切线分开。定义 4.2 和引理 4.3 的陈述完整。
趋零序列空间上的正反求和与命题 4.4 的约化相接，公式端点可辨。
图 10 区分三维视图、截面和局部零集。横截弧与稳定轴标志分开。
解析因子论证、有限平移乘积与全局传播连续。§4.4 引导段留在标题下。
定义 4.5、定理 4.6 和 Birkhoff 形式 (4.1) 编号分明，缩放过渡至下页。
图 11 的放大方向、式 (4.2) 和引理 4.7 相邻，行内剪切矩阵不撑行。
图 12 的穿越方向可辨。式 (4.3) 与限制到图上的原函数论证保留足够间隔。
迹的判据后另起 §4.5。引理 4.8 的覆盖论证以证毕符收尾。
图 13 的两支时间方向与正文一致，交点不遮挡。§4.5.3 标题下有动机段。
引理 4.10 和命题 4.11 的固定时间微分式未越界，先在底面逼近的说明可见。
双覆盖图中的双箭头表示推论。§5 及 §5.1 后有正文，最短性引理接下页。
定义 5.2 的有序线对与图 14 的三幅圆盘相邻，(b)、(c) 的端点次序不同。
覆盖中的系数 2 与 1/2 分清。Wronskian、Hölder 的长式未挤号，条件承接下页。
式 (5.1)–(5.5) 编号与横截密度、长度不等式逐项相对，引理 5.3 回引已更新。
命题 5.4 与图 15 相邻。参数矩形和切平面差集分开，−w 方向清楚。
式 (5.6)、(5.7) 与闭邻域极限和正弦展开同页，模平方项的负号清楚。
傅里叶对称性结论后起 §6。图 16 小片仅触及竞争曲线，箭头与图注一致。
中心变换位移论证、命题 6.2、式 (6.1) 与罚函数选择同页。
极大点内移和式 (6.2) 相接，图 17 的 2t 与梯度方向一致，随后对角选取。
固定度量的选择后起 §6.3。图 18 两条水平箭头的时间相同，局部公式下页接延拓。
拉回证明结束后起 §7。球面递推、平坦反例和 §7.2 的提问与约定分明。
图 19 中横截区间投影至点，商轨道标蓝。周期提升、唯一提升、拼接出处各自成段。
末端误差与归一化的整行估计未溢出。证明结束后文献 [1]–[13] 顺次排入。
文献 [14]–[40]，长 DOI 断行可读，跨行链接指向同一地址，末条未被截断。""".splitlines()
assert len(notes)==len(pgs)==41
rechecked=[]
rows=[]
for i,(n,m) in enumerate(zip(notes,pgs),1):
 assert i==int(m['page'])
 get=lambda d:digest((d/f'pages/page-{i:02}.png').read_bytes())
 assert get(F)==get(old)==get(W/'checks/extraction')==m['sha256']
 initial=get(original)
 if initial!=m['sha256']:rechecked.append(i)
 rows.append(dict(page=i,first_sha256=initial,final_sha256=m['sha256'],reread='重新逐页查看' if initial!=m['sha256'] else '与首次目检图像相同',text_layer_same_pixels='是',assets=' '.join(a['id'] for a in assets if a['final_page']==str(i)),check=n,result='通过'))
assert rechecked==list(range(6,13))
for ex in ('aux','toc','out'):
 assert (old/f'main.{ex}').read_bytes()==(F/f'main.{ex}').read_bytes()==(F/f'stable.{ex}').read_bytes()
write('pages',rows,F)
fontinfo=subprocess.check_output(['pdffonts','main.pdf'],cwd=F,text=True)
(F/'fonts.txt').write_text(fontinfo)
assert len(fontinfo.splitlines()[2:])==31 and all(line.split()[-5:-2]==['yes']*3 for line in fontinfo.splitlines()[2:])
texts=[(x/'text.txt').read_text() for x in (old,F)]
stats=[dict(experiment=s,bad_codes=len(re.findall(r'[\x00-\x08\x0b\x0e-\x1f]',t)),integral=t.count('∫'),sum=t.count('∑'),replacements=t.count('�')) for s,t in zip(('b28c498','8296035'),texts)]
write('extraction',stats,F)
assert [q['bad_codes'] for q in stats]==[19,0]
assert stats[1]['integral']==63 and stats[1]['sum']==39 and stats[1]['replacements']==0
txt="""# 排版与交叉引用验收

[定稿 41 页](final/main.pdf) · [每页核对与图像散列](final/pages.csv) · [页面文字框](final/page-metrics.csv) · [完整编译日志](final/main.log) · [书签](final/headings.csv) · [链接](final/links.csv)

独立源树 8296035 只含 57 份 TeX。用 TeX Live 2026 的 pdfTeX 1.40.29，按主稿原有的 11 pt、Letter 纸和两侧 1.13 in 的页边距编译。空目录执行 latexmk 后额外运行一次 pdfLaTeX，aux、toc、out 各自逐字节相同。首轮尚未生成目录属正常，最终日志无警告、未定义引用、重复标签、缺字、溢出、欠满盒或浮动体问题。[31 个字体对象](final/fonts.txt) 均内嵌并有 Unicode 映射。

以 112 dpi 检视定稿尺寸下的全页，核对栏宽、页眉、页码、公式、段落、证明的跨页、图注间距、图中箭头及文字。第一遍 9dbd833 全部 41 页，调整图文位置后 b28c498 的图像只在第 6–12 页有变化，七页已逐一复看。最后修改字符映射，逐页重渲染后 41 份 PNG 与复看版完全相同。**没有遗留的可见排版缺陷。** 图 5、图 6 分别在第 10、11 页，落在引文之后一页，正文通过语义标签调用，不依靠“下图”等方位词。

检查 211 个命名目标所在页、127 个标签的页码、39 项目录及书签的层级、标题、页码与纵向位置。纸上目录按原设置只列七节和参考文献。全部 348 个链接区域均在页面内，其中 226 个内部跳转、68 个文献跳转、54 个外链区域。外链对应源码中的 52 个 HTTPS 地址，跨行可分为多个区域。该检查不保证站外服务可用。文献内容的核查范围见 [原文位置表](SOURCES.md)。

导言区在 pdfTeX 可用时尝试读入 TeX Live 的 glyphtounicode-cmr.tex，缺失时仍可按原方式编译。依据 [pdfTeX 手册的字符映射说明](https://ctan.math.illinois.edu/systems/doc/pdftex/manual/pdftex-a.pdf#page=33) 与本机 [pdfx](https://ctan.org/pkg/pdfx) 附带的映射文件。[提取检查](final/extraction.csv) 中去除正常换页符等后，异常控制字符由 19 个降至 0 个，求和号和积分号可按原符号提取。**复制有限制**，组合箭头可能拆出两个字形，多层分式、上下标和换行的阅读顺序也依赖阅读器。精确引用公式请使用源码。这份 PDF 沿用原有数学排版，未作结构化无障碍标记。

## 逐页核对

|页|图件|所见与复查要点|
|---:|---|---|
"""
for r in rows:txt+=f"|{r['page']}|{r['assets'] or '—'}|{r['check']}|\n"
(W/'LAYOUT.md').write_text(txt)
print('accepted',len(rows),'reread',rechecked,stats)
