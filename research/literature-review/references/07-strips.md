# 7　无共轭点、无焦点与周期测度逼近

[报告](../README.md) · [主题索引](../bibliography.md) · [熵与计数](03-orbits.md) · [有向端点的替代证明](../shortcut-orbits.md)

在闭曲面上有

$$
 K_g<0\ \Longrightarrow\ K_g\le0\ \Longrightarrow\
 \text{无焦点}\ \Longrightarrow\ \text{无共轭点}.
$$

全文还要区别“无共轭点”和“对此性质在光滑度量空间内稳定”。双渐近线、沿某条线曲率恒零、存在平坦条带和 Green 子空间重合是不同的条件。特别地，一条零曲率线未必有正宽的平坦邻域。§7.2 要的是下面第 3 行，§6 的主要困难在第 4 行。

| 固定闭曲面，$\chi<0$ | 确定的周期轨道结论 | 对 $\bar\mu_g$ 的意义 |
|---|---|---|
| 负曲率 | 单个周期概率在不变概率中稠密 | 能选到有向逼近，按长度数全体的极限另看熵 |
| 非正曲率 | 无平坦条带时可直接用 CS。存在平坦柱时，某些全空间稠密性结论失效 | 条带纵向向量零体积，仍可逼近 Liouville |
| 无焦点 | 保时商流有周期 specification，非单点纤维来自可数条带 | 直接得到有向单条逼近，遍历性非必需 |
| 无共轭点 | 原流周期向量稠密，商流能拼接且周期可提升 | 不能只由商流得到唯一提升。本文在 $\mathcal O$ 的剩余子集用交数与投影选择 |
| 无共轭点是 $C^2$ 开条件的度量处 | Ruggiero 给 Anosov | 固定度量有结论。不能把 $C^\infty$ 内点全部归入此行 |

## 直接服务于 §7 的定理

<a id="GR"></a>

### GR · A · 保时商与时间误差

K. Gelfert, R. O. Ruggiero, *Geodesic Flows Modelled by Expansive Flows*, Proc. Edinb. Math. Soc. (2) **62** (2019), no. 1, 61–95. [DOI](https://doi.org/10.1017/S0013091518000160) · [刊物题录](https://www.cambridge.org/core/journals/proceedings-of-the-edinburgh-mathematical-society/article/abs/geodesic-flows-modelled-by-expansive-flows/4EAB170555B27F3A9B37C6AE26BEF9FA) · [原稿 v2，Theorem A，pp. 3–4](https://arxiv.org/pdf/1703.07455v2#page=3)、[§§3–4，pp. 9–10](https://arxiv.org/pdf/1703.07455v2#page=9)、[Theorem 5.1，pp. 19–20](https://arxiv.org/pdf/1703.07455v2#page=19)、[§6.1，pp. 26–28](https://arxiv.org/pdf/1703.07455v2#page=26)。下列编号以 v2 为准，稿名拼作 *Modeled*。

闭光滑连通、亏格大于 1、无焦点。Theorem 3.2 把双渐近线放入等距欧氏条带。Lemmas 3.4–3.5 给宽度上界和横截面，3.7 与 Corollary 3.8 给非平凡条带周期性、可数性。Definition 4.1 同时要求同一稳定 horosphere 和双渐近，所以收缩的是各个**定时横截区间**。沿线的时间坐标保留。Theorem A 与 Theorem 5.1(vii) 给保时半共轭、扩张性、局部乘积和拓扑混合，后三项用在商上。

Proposition 6.1 借 Thomas 的伪轨跟踪，6.2 给无静止点的紧致扩张混合流在有伪轨跟踪时具有周期 specification。Corollary 6.4 直接以局部乘积取代跟踪。**仅用 GR 即可完成 §7.2 的这一输入**。不能将商的 specification 直接说成原流的性质。未把“可数”当作“并集闭”的证明。

<a id="Mamani"></a>

### Mamani · A · 商流推广及周期提升

E. F. Mamani, *Geodesic flows of compact higher genus surfaces without conjugate points have expansive factors*, Nonlinearity **37** (2024), no. 5, 055019. [DOI](https://doi.org/10.1088/1361-6544/ad371d) · [v2，§3，Lemma 3.1，p. 7](https://arxiv.org/pdf/2309.08091v2#page=7)、[Theorem 6.1，p. 12](https://arxiv.org/pdf/2309.08091v2#page=12)、[Lemma 7.1 及下段，pp. 18–19](https://arxiv.org/pdf/2309.08091v2#page=18)。

闭亏格大于 1、无共轭点，无须 Green 丛连续。收缩同一稳定叶中双渐近的类，得到紧致可度量空间上的保时因子，混合、扩张且有局部乘积、伪轨跟踪和 specification。原文 p. 19 已说明将周期返回映射限制到紧区间上，用 Brouwer 得**至少一个**同周期提升。这个事实也使商无静止点，否则原流有任意短的正周期。周期不必是最小周期。该文未给出 Liouville 对非单点类赋零质量。§7.2 可引用它表明推广边界，与 GR 的计时版本配合。

<a id="MR"></a>

### MR · B · 稠密的单点纤维

E. Mamani, R. Ruggiero, *Density of Expansivity for Geodesic Flows of Compact Higher Genus Surfaces without Conjugate Points*, Bull. Braz. Math. Soc. (N.S.) **56** (2025), no. 3, article 39. [DOI](https://doi.org/10.1007/s00574-025-00463-6) · [预印本 Theorem 1.1，p. 2](https://arxiv.org/pdf/2409.15768v1#page=2)、[Corollary 7.2，p. 16](https://arxiv.org/pdf/2409.15768v1#page=16)。

同一无共轭点高亏格背景，局部横截面与等价类的拓扑分析给 expansive points 稠密，进而周期点稠密。与 [CKW0](03-orbits.md#CKW0) 可相互核对。可节省此类固定度量的相空间稠密论证。不能把稠密换成对体积几乎处处。对 §7.2 若试图把无焦点降到无共轭点，还缺唯一测度提升。

<a id="GR2"></a>

### GR2 · B · 连续 Green 丛是单独假设

K. Gelfert, R. O. Ruggiero, *Geodesic flows modeled by expansive flows: Compact surfaces without conjugate points and continuous Green bundles*, Ann. Inst. Fourier **73** (2023), no. 6, 2605–2649. [DOI](https://doi.org/10.5802/aif.3574) · [刊本 Theorems A–C，pp. 2607–2609](https://aif.centre-mersenne.org/item/10.5802/aif.3574.pdf#page=4)、[Remark 2.7、Lemma 3.2 及其后，pp. 2618–2621](https://aif.centre-mersenne.org/item/10.5802/aif.3574.pdf#page=15)。

无共轭点的闭高亏格曲面**再假设稳定与不稳定 Green 丛连续**。得到三维拓扑流形上的保时扩张混合商，Green 丛横截集开稠密，并有唯一熵最大测度。工具为 Jacobi 场、horosphere 叶和等价类的局部截面。§5.2 可引作一般条带的几何参照。对周期端点的应用，宜直接使用[两个极端轴的证明](../shortcut-orbits.md)，无需推断条带中所有轨道的类型，也避开和 Mamani p. 19 末段所保留问题的表述差异。

<a id="CS"></a>

### CS · B · 整个概率空间与受限概率空间

Y. Coudène, B. Schapira, *Generic measures for geodesic flows on nonpositively curved manifolds*, J. Éc. polytech. Math. **1** (2014), 387–408. [DOI](https://doi.org/10.5802/jep.14) · [刊本 Theorem 1.2，p. 388](https://jep.centre-mersenne.org/item/JEP_2014__1__387_0.pdf#page=3)、[Proposition 2.4、Theorem 3.2，p. 392](https://jep.centre-mersenne.org/item/JEP_2014__1__387_0.pdf#page=7)。卷年 2014，在线记录为 2015。本条按正式版本，早期预印本的条带结论较弱。

* 1.2 在闭定向 $K\le0,\ \chi<0$ 下，遍历性在**所有不变概率的空间**中泛型，当且仅当万有盖无平坦条带。未改变度量。3.2 给非平坦的紧连通定向非正曲率曲面每条平坦条带都周期。
* 2.4 在连通完备非正曲率流形上，$\Omega_{\rm NF}$ 为非游荡集中不界定平坦条带的向量。若它在 $\Omega$ 中开且至少有三条不同的这类周期轨道，其上单条周期概率在该空间的不变概率中稠密。用局部乘积、闭合和轨道连接。对辅助双曲度量可直接用。对有平坦条带的原度量，须核对开性和目标空间。
* §1.1 或 §7 值得引用。避免不加假设写成非正曲率下任意不变概率都能单条逼近。

<a id="CS0"></a>

### CS0 · B · 平坦柱内的闭合障碍

Y. Coudène, B. Schapira, *Counterexamples in non-positive curvature*, Discrete Contin. Dyn. Syst. **30** (2011), no. 4, 1095–1106. [DOI](https://doi.org/10.3934/dcds.2011.30.1095) · [预印本 Theorem 4，p. 4](https://arxiv.org/pdf/1004.5272v1#page=4)、[Theorems 7–8，pp. 6–8](https://arxiv.org/pdf/1004.5272v1#page=6)。

完备曲面有嵌入平坦柱且流拓扑传递时，柱内纵向周期向量附近的固定系统跟踪闭合失效。紧曲面嵌入平坦柱的内部纵向周期概率不在全支撑遍历不变概率的闭包中。直线穿越柱所花的时间给约束。它没有排除用周期概率去逼近体积，逼近的方向恰好不同。适合 §7 的一句警示，亦解释为何 1.2 没有给轨道跟踪。

<a id="GThomas"></a>

### GThomas · C · 从局部乘积到 specification 的前一步

R. F. Thomas, *Canonical coordinates and the pseudo orbit tracing property*, J. Differential Equations **90** (1991), no. 2, 316–343. [DOI](https://doi.org/10.1016/0022-0396(91)90151-X) · [由 GR §6.1，Proposition 6.1，p. 26 核实所需的 Theorem 7.1 用法](https://arxiv.org/pdf/1703.07455v2#page=26)。

未核 Thomas 全文。GR 使用的形式是紧度量空间、连续扩张流、无静止点和局部乘积给伪轨跟踪。尚需混合和 GR 拼接论证才到周期结论。正文以 GR 的直接推论为宜。

## 几何来源及反例

<a id="Hopf"></a>

### Hopf · C · Euler 特征为零

E. Hopf, *Closed Surfaces Without Conjugate Points*, Proc. Natl. Acad. Sci. USA **34** (1948), no. 2, 47–51. [DOI](https://doi.org/10.1073/pnas.34.2.47) · [PMC 存档](https://pmc.ncbi.nlm.nih.gov/articles/PMC1062913/) · [核对 Burns–Matveev §7，Theorem 7.0.1 后，预印本 p. 16](https://arxiv.org/pdf/1308.5417v3#page=16)。

二维环面无共轭点蕴含平坦。经典路线是沿流的 Riccati 方程及积分，Klein 瓶可上双盖。PMC 扫描页本次未成功取得，未核原始编号。§6.1 论证实际只需内点不含这两种曲面，已用中心元素与唯一最短代表自行证明，保留 cf. 即可。

<a id="Green"></a>

### Green · B · 从一点出发的射线

L. W. Green, *Surfaces without conjugate points*, Trans. Amer. Math. Soc. **76** (1954), no. 3, 529–546. [DOI](https://doi.org/10.1090/S0002-9947-1954-0063097-3) · [GR Proposition 2.3 前，p. 7](https://arxiv.org/pdf/1703.07455v2#page=7) · [Burns–Matveev，Question 7.1.1，p. 17](https://arxiv.org/pdf/1308.5417v3#page=17)。

在这里所需的闭无共轭点曲面的万有盖上，共同出发点的不同射线发散。两处明确指向 Green 1954，未取得该篇完整原刊，故不补猜页内编号。此处的经典结论与 §5.2 以 Jacobi 比值和面积增速排除同端点扇形有直接联系。建议在证明前注明这个已知的二维结果。不要无条件上推维数。

<a id="Morse"></a>

### Morse · C · 有界偏离与周期极端线

H. M. Morse, *A fundamental class of geodesics on any closed surface of genus greater than one*, Trans. Amer. Math. Soc. **26** (1924), no. 1, 25–60. [DOI](https://doi.org/10.1090/S0002-9947-1924-1501263-9) · [Schröder，Part II，Theorems 1.1–1.2，p. 2](https://arxiv.org/pdf/1409.1813v1#page=2)。

未取得原刊全文，采用 Schröder 明确归于 Morse 的版本。闭定向高亏格背景下考察楼上最短线。它们和辅助双曲线间有统一有界偏离。对于周期端点，可以用相邻周期最短轴描述中间的非周期最短线。§5.2 已直接证明所用的有界偏离，若加历史引注，注明最短性。

<a id="Sch"></a>

### Sch · B · 最短射线与非平凡条带

J. P. Schröder, *Minimal rays on closed surfaces*, Israel J. Math. **217** (2017), no. 1, 197–229. [DOI](https://doi.org/10.1007/s11856-017-1443-9) · [Part I](https://arxiv.org/abs/1404.0573) · [Part II，v1，Theorem 1.2 后说明、Main Theorem 1.3、Remark 1.4，pp. 2–3](https://arxiv.org/pdf/1409.1813v1#page=2)。定理编号来自分篇稿，刊本题名另核。

对闭定向亏格大于 1 的 Finsler 曲面，若理想点不被任何非平凡甲板变换固定，同向该点的两条最短射线中，一条上的点到另一条延长线的辅助双曲距离沿某一趋于无穷的时刻列趋零。利用最短线排序和甲板复现。这排除非周期方向的等宽平坦条带。GR Lemma 3.7 正是用于无焦点曲面的结论。一般无共轭点条带可能收窄，仅有下极限为零不能排除它。p. 2 的**周期方向**单轴推论另可用于[有向加强](../shortcut-orbits.md)。

<a id="Balla"></a>

### Balla · C · 非正曲率中的平坦条带

W. Ballmann, *Axial Isometries of Manifolds of Non-Positive Curvature*, Math. Ann. **259** (1982), no. 1, 131–144. [DOI](https://doi.org/10.1007/BF01456836) · [刊本 Proposition 1.3，p. 132](https://gdz.p.sub.uni-goettingen.de/download/pdf/PPN235181684_0259/LOG_0026.pdf#page=3)。

文中使用的基础命题是在完备单连通 $K\le0$ 空间，两条等价线围住平坦条带，相应平行集闭、凸且等距分裂。随后用轴等距的边界作用研究秩一闭轨与传递性。只作 §7 背景。无焦点推广直接用 GR 3.2 或 Pesin 7.3。

<a id="Eber"></a>

### Eber · B · 无焦点距 Anosov 仍有多远

P. Eberlein, *When is a geodesic flow of Anosov type? I*, J. Differential Geom. **8** (1973), no. 3, 437–463. [DOI](https://doi.org/10.4310/jdg/1214431801) · [刊本 Theorem 3.2，Corollaries 3.3–3.6，pp. 450–451](https://projecteuclid.org/journals/journal-of-differential-geometry/volume-8/issue-3/When-is-a-geodesic-flow-of-Anosov-type-I/10.4310/jdg/1214431801.pdf#page=14)。

在本文所需的紧无焦点情形，Anosov 与不存在非零垂直平行 Jacobi 场等价。在曲面上亦等价于每条完整测地线遇到负曲率点。工具是 Jacobi 场刻画的稳定和不稳定子空间以及一致增长估计。§1.1 区分“处处负曲率”“每条线遇到负曲率”和“无焦点”。曲率在少数点为零并不必然破坏一致双曲性。

<a id="BBB"></a>

### BBB · C · Green 丛连续性的障碍

W. Ballmann, M. Brin, K. Burns, *On surfaces with no conjugate points*, J. Differential Geom. **25** (1987), no. 2, 249–273. [DOI](https://doi.org/10.4310/jdg/1214440852) · [GR2 Remark 2.7，p. 2619](https://aif.centre-mersenne.org/item/10.5802/aif.3574.pdf#page=16)。

闭无共轭点曲面可以有不连续的 Green 子空间。此处只核对 GR2 明指的几何反例，原刊全文未取得，未复核构造所有参数。§§5–7 不宜将需要连续 Green 丛的定理直接用于 $\mathcal N$。

<a id="Burn92"></a>

### Burn92 · B · 无共轭点也会有非平坦条带

K. Burns, *The flat strip theorem fails for surfaces with no conjugate points*, Proc. Amer. Math. Soc. **115** (1992), no. 1, 199–206. [DOI](https://doi.org/10.1090/S0002-9939-1992-1093593-0) · [GR2，Lemma 3.2 之后，p. 2621](https://aif.centre-mersenne.org/item/10.5802/aif.3574.pdf#page=18)。

用构造反例分开双渐近与平坦条带。核实到 GR2 明述的反例与原始书目，未取得原刊全文。它解释为何 §7.2 的平坦条带零测度论证不能照搬到 §5。反例本身没有给出非单点纤维正 Liouville 质量。

## 遍历性和正则性

<a id="PesNF"></a>

### PesNF · B · 几何结论与历史上的强表述

Ya. B. Pesin, *Geodesic flows on closed Riemannian manifolds without focal points*, Math. USSR-Izv. **11** (1977), no. 6, 1195–1228. [DOI](https://doi.org/10.1070/IM1977v011n06ABEH001766) · [作者所存英译刊本，Theorem 7.3，pp. 1217–1218](https://yakovpesin.com/papers/geodesic-flows.pdf#page=24)、[Theorems 9.2–9.4，pp. 1226–1227](https://yakovpesin.com/papers/geodesic-flows.pdf#page=33)。

7.3 是无焦点流形上利用极限球面得到的平坦条带定理，适合 §7.2。**不能只读摘要来代替当代遍历性定理**。9.3 的印刷陈述确实给高亏格闭无焦点曲面全空间 Bernoulli 性。后来的 [Burns–Matveev §6.1，p. 14](https://arxiv.org/pdf/1308.5417v3#page=14) 说明若干早期全测度论证的问题。[Wu，Theorem 2.1，p. 83](https://mrr.centre-mersenne.org/item/10.5802/mrr.29.pdf#page=4) 在无焦点下只使用非零横向指数集正测度及其上遍历性。[RRHW，pp. 2、4](https://arxiv.org/pdf/2610.27697v2#page=2) 也将补足奇异集零测度视为关键，主定理有非正曲率条件。未找到逐条修正 9.3 的正式勘误，不能据此断言已有反例或把后文对 1980 年代证明的批评逐字移到此处。本文不依赖这一强表述。

<a id="Psurvey"></a>

### Psurvey · C · 同一问题的综述版本

Ya. B. Pesin, *Geodesic flows with hyperbolic behaviour of the trajectories and objects connected with them*, Russian Math. Surveys **36** (1981), no. 4, 1–59. [DOI](https://doi.org/10.1070/RM1981v036n04ABEH002636) · [作者本 Theorems 7.4–7.6，p. 37](https://www.yakovpesin.com/surveys/P-survey-geodesic-flows.pdf#page=37)。

7.5 复述前一条 9.3 等给出的高亏格结论，非独立证明。§7 宜按最新能直接支持特定几何假设的定理写。此条的作用是说明旧综述也有同一风险。

<a id="WuLiu"></a>

### WuLiu · B · 无焦点的一个可用子类

W. Wu, F. Liu, F. Wang, *On the ergodicity of geodesic flows on surfaces without focal points*, Ergodic Theory Dynam. Systems **43** (2023), no. 12, 4226–4248. [DOI](https://doi.org/10.1017/etds.2022.114) · [预印本 Theorems 1.3、1.4、1.7、1.9，pp. 3–4](https://arxiv.org/pdf/1812.04409v1#page=3)。

闭光滑连通无焦点曲面亏格至少 2。若 $\{K<0\}$ 只有有限多个连通分支，则所有平坦测地线周期，平坦向量集由有限条孤立轨道及条带族组成，Liouville 遍历。通过平坦轨道的复现、几何排除及正则集遍历性得到。与 [Han](06-projection.md#Han) 结合，可在此附加假设和定向条件下把 §7.1 的投影刚性扩到某些变号曲率度量。对 §7.2 不需此附加假设。

<a id="Wu"></a>

### Wu · B · 较弱几何下的条件结论

W. Wu, *The ergodic theory of geodesic flows over certain manifolds without conjugate points*, Math. Res. Rep. **7** (2026), 81–93. [DOI](https://doi.org/10.5802/mrr.29) · [刊本 Theorem A，p. 84，Theorem B，p. 87](https://mrr.centre-mersenne.org/item/10.5802/mrr.29.pdf#page=5) · [长篇原稿 *On ergodic properties of geodesic flows on uniform visibility manifolds without conjugate points*，Theorems A–D，pp. 8–13](https://arxiv.org/pdf/2405.11635v2#page=8)。

无共轭点、Green 丛连续的闭光滑高亏格曲面上，非零指数集与 Green 横截集 $\mathcal R_1$ 对体积几乎处处一致。**再加** bounded asymptote 及 $\mathcal R_1^c$ 全为周期向量，奇异集可作有限分解，零体积并得遍历性。证明涉及理想三角形与奇异轨道几何。Theorem B 的熵间隙给唯一 MME 的全支撑与 Bernoulli 性，不能用作体积结论。§7.1 或进一步研究用，§6 中没有直接可套用的全部假设。

<a id="LLrank"></a>

### LLrank · C · 解析度量子类与作者辨别

F. Liu, X. Liu, *The ergodicity of geodesic flows on rank one manifolds of nonpositive curvature*, [arXiv:2609.12381v2，Theorem 2.3 和 Corollary 2.1，pp. 5–6](https://arxiv.org/pdf/2609.12381v2#page=5), 5 Oct. 2026.

Fei Liu 与 Xiaokai Liu 对闭高亏格非正曲率曲面，利用曲率各阶导数全消失点的集合控制奇异向量。若该集合面积为零则 Liouville 遍历，特别包括实解析度量。和底面等分布的 [Liu–Liu](02-variational.md#LiuLiu) 须按全名和题名区分。就 §7.1 而言，随后 RRHW 的曲面结果条件更少。

## 度量空间的内点

<a id="Rug"></a>

### Rug · B · 最关键的拓扑限定

R. O. Ruggiero, *On the creation of conjugate points*, Math. Z. **208** (1991), 41–55. [DOI](https://doi.org/10.1007/BF02571508) · [刊本 Theorems A–B，p. 41，限制说明 p. 42，Corollary 1.2，p. 43](https://gdz.p.sub.uni-goettingen.de/download/pdf/PPN266833020_0208/LOG_0014.pdf#page=2)。

紧流形无共轭点度量的 $C^2$ 内点恰为 Anosov 度量。无共轭点而非 Anosov 时，可用 $C^2$ 任意小共形扰动制造共轭点。沿长段取近零指标的法向变分场，再作局部曲率扰动使指标变负。p. 42 明确限定一般证明的拓扑，并说明所取特殊测地线闭合或不回复时能提高阶数。1.2 的开性可供 §2 参照。

对本文有

$$
 \operatorname{Int}_{C^2}\mathcal N
 \ \subseteq\ \operatorname{Int}_{C^\infty}\mathcal N=\mathcal O.
$$

细拓扑下可能有更多内点。在 $\mathcal O$ 中，一个 $C^\infty$ 邻域可以同时约束高阶导数。已知 $C^2$ 逼近不能保证进入它。未检到在同一黎曼类别一般消掉这一差别的结果。建议 §1.1 或 §6.1 解释，避免读者误认为 1.4 只是 Anosov 理论。

<a id="RR"></a>

### RR · B · 结构稳定是另一种假设

L. Rifford, R. Ruggiero, *On the stability conjecture for geodesic flows of manifolds without conjugate points*, Ann. H. Lebesgue **4** (2021), 759–784. [DOI](https://doi.org/10.5802/ahl.87) · [刊本 Theorems 1.1–1.2，pp. 760–761](https://ahl.centre-mersenne.org/item/10.5802/ahl.87.pdf#page=2)。

紧光滑无共轭点曲面上，Mañé 意义的 $C^2$ 结构稳定当且仅当流 Anosov。三维版本还假设万有盖拟凸与射线发散。更高维的 1.2 另要求广义秩一集稠密。使用条带结构、周期集双曲性及局部乘积。§6 的开性只针对无共轭点，不断言流的轨道等价稳定。

<a id="Schulz"></a>

### Schulz · B · 全部闭轨双曲与鲁棒性

G. Knieper, B. Schulz, *Geodesic Anosov flows, hyperbolic closed geodesics and stable ergodicity*, Proc. Amer. Math. Soc. **152** (2024), no. 10, 4277–4283. [DOI](https://doi.org/10.1090/proc/16423) · [预印本 Theorems A、B，p. 2](https://arxiv.org/pdf/2202.05084v1#page=2)。

闭曲面上，黎曼或 Finsler 度量“每条闭轨双曲”的 $C^2$ 内点以及遍历性、拓扑传递性的各自 $C^2$ 内点，均恰是 Anosov 度量。Finsler 的全部闭轨双曲刻画还适用于高维。调用 Contreras–Mazzucchelli 等。§4 的逐轨持续性不能交换为统一邻域内所有轨道的 $C^2$ 稳定性。参看 [CMZ](04-homoclinics.md#CMZ)。另外，[§4，v1 p. 6](https://arxiv.org/pdf/2202.05084v1#page=6) 明确将扭转型椭圆点的不变圈悬挂为流不变环面。结合稿件 3.1 有[对单轨道、有限条轨道和非对称唯一性的障碍](../elliptic-obstruction.md)。

<a id="PotR"></a>

### PotR · D · 更高维稳定性

R. Potrie, R. O. Ruggiero, *The stability conjecture for geodesic flows of compact manifolds without conjugate points and quasi-convex universal covering*, [arXiv:2311.12979v1，Theorems 1.1、1.2，pp. 2–3](https://arxiv.org/pdf/2311.12979v1#page=2), 21 Nov. 2023.

在紧连通光滑无共轭点流形、万有盖拟凸且射线发散条件下推广 RR 的 $C^2$ 结构稳定等价。局部乘积与马蹄是关键。§6 不需要提高维数，相关拓扑也未改变。仅作调研记录。

<a id="CanR"></a>

### CanR · D · 有限个平坦点

A. Cantoral, S. Romaña, *Isolated Flat Points and $C^2$-Robustness of the No Focal Points Property*, [arXiv:2609.15185v1，Theorem 1.1、Corollary 1.2，p. 2](https://arxiv.org/pdf/2609.15185v1#page=2), 14 Sept. 2026.

紧非正曲率曲面零曲率点有限，则无焦点条件在 $C^2$ 邻域内保持。零点非空时可含变号度量。用局部曲率和 Jacobi 控制。可以说明“无焦点”和“非正曲率”的差别，不能刻画整个 $\mathcal O$，正文可省。

<a id="Ge"></a>

### Ge · D · 全平面的有界叶丛

J. Ge, *The Burns–Knieper conjecture*, [arXiv:2612.18642v1，Theorem 1.1、Corollary 1.2，p. 1](https://arxiv.org/pdf/2612.18642v1#page=1), 11 Dec. 2026.

无共轭点完备黎曼平面，若一条完整测地线横过几乎所有完整测地线，则平面欧氏。由共同横截线得到两两有限 Hausdorff 距离的全平面测地叶丛的刚性。Crofton 测度是技术联系。不能把一个端点纤维或一个条带当作全平面叶丛。非 §5 证明依赖。

## §7.2 的四项具体核算

1. **商纤维**　定时横截区间的不同向量若被甲板变换认同，该变换保存极大条带和纵向定向，纵向位移为零。它因而保持紧区间且有不动点，甲板作用自由排除非恒等者。由此才能在原曲面单位切丛上直接应用区间不动点。
2. **零测度**　令 $E=\{y:\#\chi^{-1}(y)>1\}$。在紧空间，纤维直径至少 $1/n$ 的集合闭，故 $E$ 可测。每个条带纵向向量是三维相空间内至多二维集。GR 的可数性给 $\bar\mu_g(\chi^{-1}E)=0$。任何投影到 $\chi_\#\bar\mu_g$ 的概率都在同一满测度集合上逐纤维被决定。
3. **拼接**　[GR p. 27 定义](https://arxiv.org/pdf/1703.07455v2#page=27) 取 $n=k-1\ge2$，块端点 $t_j=j(L+T)$，$T>\varepsilon$。得到 $r_0=0$，相邻位移差小于 $\varepsilon$，周期与 $k(L+T)$ 相差至多 $k\varepsilon$。每段有效长度 $L$。最末段可能超过周期终点，误差至多 $T+2k\varepsilon$。跳过间隙、处理末段和归一化转换的合计不超过

   $$
    \|f\|_\infty\frac{(k-1)(T+\varepsilon)+T+2k\varepsilon+k(T+\varepsilon)}{kL}
    \le \|f\|_\infty\frac{2T+4\varepsilon}{L}.
   $$

   另加连续模量 $\omega_f(\varepsilon)$。界与块数无关，允许先取 $L$ 再将平均向量用有理凸组合逼近。没有要求每个 $r_j$ 本身小于 $\varepsilon$。
4. **返回原流**　同周期提升及保时性确保有向周期概率推到所取商概率。任何极限都是上述唯一提升。双盖下保持时间，即使轨道投影后周期缩短，其归一化概率仍正确。

**判断**　现行论证有足够的已有输入。正文如保留商流证明，可以把 Mamani 移到讨论一般无共轭点的句子，直接引 GR 6.4。另可改用[有向 currents 证明](../shortcut-orbits.md)，把此处与 1.4 的有向加强放在同一个判据下。两种方法择一就够。
