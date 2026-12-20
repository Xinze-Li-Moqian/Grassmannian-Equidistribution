# 2　变分方法、Weyl 律与切向信息

[报告](../README.md) · [主题索引](../bibliography.md) · [接触动力学](01-closing.md) · [固定流的对照](03-orbits.md)

对本文 1.1 的证明，真正需要的是一条曲面**底面**等分布的存在定理。下面先核对两条独立来源，再追溯其变分背景。把维数写成环境维数 $d$，有助于避免误用正则性结论。

<a id="LiStaffa"></a>

### LiStaffa · A · 曲面底面等分布

X. Li, B. Staffa, *On the equidistribution of closed geodesics and geodesic nets*, Trans. Amer. Math. Soc. **376** (2023), no. 12, 8825–8855. [DOI](https://doi.org/10.1090/tran/9028) · [v3，Theorem 1.1，pp. 1–2](https://arxiv.org/pdf/2205.13694v3#page=1) · [§6，pp. 33 ff.](https://arxiv.org/pdf/2205.13694v3#page=33)。

任意闭二维流形，在光滑黎曼度量的 Baire 泛型集上有闭测地线序列满足

$$
 \frac{\sum_{j\le N}\int_{\gamma_j} f\,ds_g}
 {\sum_{j\le N}\mathrm L_g(\gamma_j)}
 \longrightarrow \frac{1}{\mathrm A_g}\int_M f\,d\mathrm A_g
 \qquad(f\in C^\infty(M)).
$$

无定向或曲率要求。分母恰是分子在 $f=1$ 的值，由一致稠密可换连续测试。方法用曲面宽度的闭测地线实现、有限参数可微性、凸组合和序列选取。Theorem 1.2 的三维对象为连通嵌入平稳测地网。Theorem 1.5 的高维网结论以一维周链的 Weyl 律为条件。Remark 1.6，p. 6 记另一条接触思路。

§1.1、Remark 2.3、§6.3 应保留。此条直接提供 $\mathcal C$ 中与 1.3 相交的第二个剩余集。它没有指定速度角，也没有给单条概率收敛。页码由 Staffa 下列 v2 [16] 和 Liu–Liu [22] 互校。

<a id="LiuLiu"></a>

### LiuLiu · A · 另一条底面证明与 Finsler 边界

H. Liu, L. Liu, *Equidistributed closed geodesics on closed Finsler and Riemannian surfaces*, [arXiv:2206.15152v3，Theorems 1.1–1.4 及 Remark 1.1，pp. 3–4](https://arxiv.org/pdf/2206.15152v3#page=3), 6 July 2025. [§4，pp. 23–26](https://arxiv.org/pdf/2206.15152v3#page=23)。未确认正式刊本。

在所有闭曲面、泛型光滑黎曼度量上，Theorem 1.4 (1.4) 给上式，还可选非退化闭测地线。Theorem 1.2 的中间对象为有限正组合的轨道一维流，在 $f\lambda_g$ 上测试且 $f$ 来自底面。采用 ECH 谱、局部扰动、横截性和迭代选取。单位余球丛上 $\int\lambda_g\wedge d\lambda_g=2\pi\mathrm A_g$，作概率归一后推到底面正是上式。

**不能省去的限定**　在 (1.2) 后跨页的讨论，任意偶的余球丛函数是对泛型对称 Finsler 的 (1.1) 可作的加强，一般 Finsler 还可去偶性。这里应写作作者的讨论，不能把它写成黎曼 Theorem 1.4 的内容。§1.1 与 Remark 2.3 可与 Li–Staffa 并引，两者各自足够。其正轨道一维流与 §5 的无向端点测度用途不同。

<a id="MNS"></a>

### MNS · B · 切平面的二阶矩

F. C. Marques, A. Neves, A. Song, *Equidistribution of minimal hypersurfaces for generic metrics*, Invent. Math. **216** (2019), no. 2, 421–443. [DOI](https://doi.org/10.1007/s00222-018-00850-5) · [v2，Main Theorem (1)–(2)，pp. 1–2，问题见 p. 3](https://arxiv.org/pdf/1712.06238v2#page=2)。

$3\le d\le7$ 的闭流形上，泛型度量有光滑、闭、嵌入、连通极小超曲面序列。以面积加权的底面极限为归一体积，同时对任意对称二张量 $h$ 有

$$
 \frac{\sum_j\int_{\Sigma_j}\operatorname{tr}_{T\Sigma_j}h\,dA}
 {\sum_j\operatorname{area}(\Sigma_j)}
 \longrightarrow \frac{d-1}{d\,\operatorname{vol}M}
                 \int_M\operatorname{tr}_g h\,dV .
$$

求和取前 $N$ 项。借 Weyl 律、有限维度量族、宽度导数与梯度凸包同时匹配有限多矩。p. 3 明确区分三问，含 Grassmann 丛上的等分布与单项归一极限。后一个问题的原表述是**底面**测度。

**最值得加入 §1.1 的一句。** (2) 已含切向信息。曲面上一条线的迹为 $h(v,v)$，只能覆盖 $0,\pm2$ 模。纤维概率 $(1+a\cos4\theta)d\theta/(2\pi)$，$0<|a|<1$，有相同二阶矩。它只用来说明测试函数空间的缺口。在曲面上一般不能任意指定这样的分解同时保持流不变。§3–§5 的不变性与几何条件正是在此进入。本文没有回答高维极小超曲面问题。

<a id="DRH"></a>

### DRH · B · 允许改变泛函时的完整角测试

A. De Rosa, A. Halavati, *The anisotropic Weyl law and Grassmannian equidistribution*, [arXiv:2610.18599v2，Theorems 1.2–1.4，p. 3](https://arxiv.org/pdf/2610.18599v2#page=3), 11 Nov 2026。按预印本陈述。

Theorem 1.2 给满足 H1–H3 的各向异性 integrand 的谱首项。Theorem 1.3 对**固定**光滑闭连通 $3\le d\le6$ 维黎曼流形，找光滑正严格椭圆 $F_j\to1$ 于 $C^\infty$，与光滑闭嵌入连通的 $F_j$-平稳超曲面。按普通 $g$-面积累积，对整个无向超平面丛上的连续函数收敛到 (1.2) 的自然概率。允许直接变化平面变量并用近各向同性实现定理。§1.1 宜保留这项最近的比较。这里改变 $F_j$，本文 1.1 将每条曲线都取在同一个黎曼测地流中。

<a id="LMN"></a>

### LMN · B · 真正的谱首项

Y. Liokumovich, F. C. Marques, A. Neves, *Weyl law for the volume spectrum*, Ann. of Math. (2) **187** (2018), no. 3, 933–961. [DOI](https://doi.org/10.4007/annals.2018.187.3.7) · [刊本 §1.1，p. 934](https://annals.math.princeton.edu/wp-content/uploads/annals-v187-n3-p07-p.pdf#page=2)。

紧黎曼 $d=n+1$ 维流形，允许光滑边界，余维一模二宽度满足
$\omega_p/p^{1/d}\to a(d-1)\operatorname{vol}(M)^{(d-1)/d}$。
以欧氏域的铺砌、Lusternik–Schnirelmann 型下界和拼接 sweepouts 比较。§1.1 应区分增长阶、普适常数存在、常数计算和宽度实现。这一步没有在每个指标 $p$ 上选出唯一临界对象，也不能直接逐项微分一个渐近等价式。

<a id="CM"></a>

### CM · B · 曲面宽度由何物实现

O. Chodosh, C. Mantoulidis, *The $p$-widths of a surface*, Publ. Math. Inst. Hautes Études Sci. **137** (2023), 245–342. [DOI](https://doi.org/10.1007/s10240-023-00141-7) · [v2，Theorems 1.2, 1.4，Corollary 1.5，pp. 3–4](https://arxiv.org/pdf/2107.11684v2#page=3)。

任意闭黎曼曲面，每个宽度是有限条互异本原闭测地线长度的正整数线性组合。通过相变极限控制结点结构。单位圆球精确式 $2\pi\lfloor\sqrt p\rfloor$ 给 $a(1)=\sqrt\pi$。故 §1.1 的 $\omega_p\sim\sqrt{\pi p\,\mathrm A_g}$ 正确。只给存在某种实现，不能推出任意宽度实现序列会等分布，也不保证实现只含一条。

<a id="IMN"></a>

### IMN · B · 密度阶段

K. Irie, F. C. Marques, A. Neves, *Density of minimal hypersurfaces for generic metrics*, Ann. of Math. (2) **187** (2018), no. 3, 963–972. [DOI](https://doi.org/10.4007/annals.2018.187.3.8) · [刊本 Main Theorem，p. 963](https://annals.math.princeton.edu/wp-content/uploads/annals-v187-n3-p08-p.pdf#page=1)。

闭流形，环境维数 3–7，泛型光滑度量的全部光滑闭嵌入极小超曲面之并稠密。局部增体积迫使某宽度改变，用可数性、非退化与 Baire 保证遇到小开集。§1.1 以此引出 MNS 对各开集相对质量的额外要求，和 Irie 的 ECH 思路相呼应。

<a id="GL"></a>

### GL · C · 三维一周链

L. Guth, Y. Liokumovich, *Parametric inequalities and Weyl law for the volume spectrum*, Geom. Topol. **29** (2025), no. 2, 863–902. [DOI](https://doi.org/10.2140/gt.2025.29.863) · [刊本 Theorem 1.1，p. 864](https://msp.org/gt/2025/29-2/gt-v29-n2-p06-p.pdf#page=4)。

紧三流形上一周链的增长阶为 $p^{2/3}$，首项系数是普适常数乘体积的 $1/3$ 次幂。工具是参数化余面积和等周不等式。直接服务于 Li–Staffa 的三维网结论。§1.1 若保留这条支线，宜与下一条合写。

<a id="Staffa"></a>

### Staffa · C · 三维以后

B. Staffa, *Weyl law for 1-cycles*, [arXiv:2410.23192v2，Theorems 1.1–1.2，pp. 2–3](https://arxiv.org/pdf/2410.23192v2#page=2), 15 Nov 2025。未确认正式刊本。

在紧 $d$ 维流形（可有边界）上建立一周链宽度 $\omega^1_p\sim\alpha(d)p^{(d-1)/d}\operatorname{vol}^{1/d}$，结合 Li–Staffa Theorem 1.5 给所有闭 $d\ge3$ 维流形的泛型连通嵌入平稳测地网底面等分布。以参数族局部化及零周链的参数等周不等式推进 GL。可补充 §1.1 的维数进展。网的结点平衡不能替代一条光滑闭测地线的返回条件。

## 历史链条与引用取舍

<a id="Yau"></a>

### Yau · C · 无穷多问题

S.-T. Yau, *Problem section*, in *Seminar on Differential Geometry*, Ann. of Math. Stud. **102**, Princeton Univ. Press, 1982, 669–706. [DOI](https://doi.org/10.1515/9781400881918-035)。

闭黎曼三流形是否有无穷多个闭浸入极小曲面？这是存在数量问题。见 [Marques–Neves，p. 2，Minimal Surfaces 下首问](https://arxiv.org/pdf/1311.6501v2#page=2) 及 [Song，p. 1](https://arxiv.org/pdf/1806.08816v2#page=1)。[作者书目 189](https://daweb.qzc.tsinghua.edu.cn/ShingTungYau/en/zdylm/5542/list/index.htm) 核对卷页。[De Rosa–Halavati，v2 p. 1 及 p. 68 的 [54]](https://arxiv.org/pdf/2610.18599v2#page=1) 明引 Problem 88，编号为间接核实，未取得原问题集内页。§1.1 只需简述与宽度方法的渊源。

<a id="Almgren"></a>

### Almgren · C · 周链空间

F. J. Almgren, Jr., *The homotopy groups of the integral cycle groups*, Topology **1** (1962), no. 4, 257–299. [DOI](https://doi.org/10.1016/0040-9383%2862%2990016-2) · [原文 Theorem (7.5)，p. 296](https://www.sciencedirect.com/science/article/pii/0040938362900162/pdf#page=40)。

对紧 Lipschitz 邻域收缩空间，取绝对情形，积分 $k$-周链群以零为基点的第 $m$ 同伦群自然同构于 $H_{m+k}$。由离散链构造、插值和延拓给出。是通过周链空间拓扑控制极值的起点。§1.1 历史性引用足够。现代模二宽度的具体模型还须结合系数选择、边界及周链分支，不应作为这条整数系数表述的逐字结论。

<a id="Pitts"></a>

### Pitts · C · 极小超曲面实现

J. T. Pitts, *Existence and regularity of minimal surfaces on Riemannian manifolds*, Mathematical Notes **27**, Princeton Univ. Press, 1981. [DOI](https://doi.org/10.1515/9781400856459) · [原书预览，导论 Theorem A (7.13)，PDF p. 8](https://api.pageplace.de/preview/DT0400.9781400856459_A23704538/preview-9781400856459_A23704538.pdf#page=8)。

对光滑闭 $k+1$ 维流形，$2\le k\le5$，存在非空闭嵌入极小超曲面。通过极小极大序列以及环域几乎极小性质建立正则性。预览可核导论主结论和 §§4.10–4.13、§7 的位置，未通读专著。§1.1 若采用 3–7 这一范围，需连同 Schoen–Simon 说明第七维。

<a id="SS"></a>

### SS · C · 稳定正则性

R. Schoen, L. Simon, *Regularity of stable minimal hypersurfaces*, Comm. Pure Appl. Math. **34** (1981), no. 6, 741–797. [DOI](https://doi.org/10.1002/cpa.3160340603)。

本文所需的历史后果是稳定极小超曲面的紧性与奇异集控制，在替换论证中将光滑超曲面的环境维数范围推至 7。**间接核验**据 [Marques–Neves，pp. 8–9](https://arxiv.org/pdf/1311.6501v2#page=8) 对 Theorem 4 和原文 p. 789 的具体说明，及 Song p. 1。一般定理有稳定性、局部质量与原奇异集等前提，勿概括成所有平稳 varifold 的正则性。§1.1 仅作谱系引用。

<a id="MN"></a>

### MN · C · 从相交性到无穷多

F. C. Marques, A. Neves, *Existence of infinitely many minimal hypersurfaces in positive Ricci curvature*, Invent. Math. **209** (2017), no. 2, 577–616. [DOI](https://doi.org/10.1007/s00222-017-0716-6) · [v2，§1.1，Corollaries 1.4–1.5，p. 2](https://arxiv.org/pdf/1311.6501v2#page=2)。

光滑闭流形，$3\le d\le7$。或有 $d$ 个两两不交的连通光滑闭嵌入极小超曲面，或有无穷多个这样的超曲面。嵌入 Frankel 性排除前项，正 Ricci 是充分条件。用宽度增长与极小极大实现、拓扑重数论证。§1.1 历史介绍现句成立。

<a id="Song"></a>

### Song · C · 去掉曲率假设

A. Song, *Existence of infinitely many minimal hypersurfaces in closed manifolds*, Ann. of Math. (2) **197** (2023), no. 3, 859–895. [DOI](https://doi.org/10.4007/annals.2023.197.3.1) · [v2，Theorem 1，p. 3](https://arxiv.org/pdf/1806.08816v2#page=3)。

所有 3–7 维闭黎曼流形都有无穷多个光滑嵌入闭极小超曲面。沿稳定边界局部化，使用柱状端的极小极大理论。§1.1 与 MN 可压成一句。无穷多不能替代 IMN 的稠密性。

<a id="Gro88"></a>

### Gro88 · C · 非线性谱的语言

M. Gromov, *Dimension, non-linear spectra and width*, in *Geometric Aspects of Functional Analysis (1986/87)*, Lecture Notes in Math. **1317**, Springer, 1988, 132–184. [DOI](https://doi.org/10.1007/BFb0081739) · [作者本，开篇及 §0，pp. 132 ff.](https://www.ihes.fr/~gromov/wp-content/uploads/2018/08/463.pdf)。

用能量次水平集的拓扑大小重新理解谱与宽度，是框架文献。这里没有借用一个已证明的现代体积谱 Weyl 渐近式。LMN p. 933 回顾此来源。§1.1 用下条已足够。

<a id="Gromov"></a>

### Gromov · C · 渐近问题出处

M. Gromov, *Isoperimetry of waists and concentration of maps*, Geom. Funct. Anal. **13** (2003), no. 1, 178–215. [DOI](https://doi.org/10.1007/s000390300004) · [作者所载刊本，§8，尤其 §8.4(a)，p. 202](https://www.ihes.fr/~gromov/wp-content/uploads/2018/08/waists.pdf#page=25)。

§8 讨论拓扑受限的族、体积估计和幂次阶，§8.4(a) 提出把上下极限比较提升为 Weyl 型极限的可能性。现代宽度表述由 LMN p. 934 明确回指。§1.1 可写 Gromov 提出渐近问题，Gromov 与 Guth 给出增长阶。

<a id="Guth"></a>

### Guth · C · 上下界的具体模型

L. Guth, *Minimax problems related to cup powers and Steenrod squares*, Geom. Funct. Anal. **18** (2009), no. 6, 1917–1987. [DOI](https://doi.org/10.1007/s00039-009-0710-2) · [v2，Theorem 1，p. 2](https://arxiv.org/pdf/math/0702066v2#page=2)。

单位 $d$-球中的模二相对 $k$-周链，检测基本类第 $p$ 杯幂的极小极大体积在常数因子内为 $p^{(d-k)/d}$。原文明列为 Gromov 估计并给详细证明。工具含显式上界族与消失论证。§1.1 结合 LMN 讲余维一增长阶即可。
