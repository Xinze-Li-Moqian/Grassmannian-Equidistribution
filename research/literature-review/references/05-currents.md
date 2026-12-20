# 5　曲面上的 geodesic currents、计数与方向统计

[报告](../README.md) · [主题索引](../bibliography.md) · [全体周期轨道](03-orbits.md) · [条带与商流](07-strips.md)

本节用 *current* 指无向端点对上的甲板群不变正 Radon 测度。用“轨道测度”指单位切丛上的流不变测度。平移一段绕行只改变参数原点，沿同一个自由同伦类的另一条轴移动却可能改变轨道测度。即使它们都最短，端点对上的计数仍完全一样。这是从 Bonahon 到本文 §6 必须补的一步。

## 计数、长度和质量的字典

取闭曲面 $\chi(M)<0$，$g$ 无共轭点。本文取无向直线，对两条直线组成的相交对**保留次序**。用 $B_g$ 暂指交数即长度的标准化 current，便于和文献对照，论文无需新增此记号。

| 对象 | 工作稿 §§5–6 | 和常用口径的关系 |
|---|---|---|
| 计数 | 本原类每条不同提升给一个原子，$\eta_{c^m}=m\eta_c$ | 反向不再加一个原子。交数是按有序参数计数，普通本原双点贡献两次 |
| 轨道 | $\nu_\gamma=\tfrac12\int_0^{\mathrm L_g(c)}(\delta_{\dot\gamma(t)}+\delta_{-\dot\gamma(t)})\,dt$ | 质量是长度，两定向等权。沿流除去 $dt$ 并合并定向，得到 $\eta_c$ |
| 横截密度 | $\mu_g/(2\pi)$ 诱导 $\pi^{-1}\sin\theta\,d\theta\,ds$，$0<\theta<\pi$ | $B_g=(\pi/2)\mathcal L_g$ 的密度为 $\tfrac12\sin\theta\,d\theta\,ds$ |
| 长度 | $i(\eta_c,\mathcal L_g)=2\mathrm L_g(c)/\pi$ | $\mathrm L_g(\alpha)=i(\alpha,B_g)$ |
| 自交 | $i(\mathcal L_g,\mathcal L_g)=2\mathrm A_g/\pi$ | $i(B_g,B_g)=\pi\mathrm A_g/2$，曲率 $-1$ 时为 $\pi^2\lvert\chi(M)\rvert$ |
| 概率 | $\bar\mu_g=\mu_g/(2\pi\mathrm A_g)$ | 对应 $\mathcal L_g/\mathrm A_g$。Proposition 5.6 的极限质量为 $\mathrm A_g$，§6.2 最后才除去它 |

**直接推论**　若 $w_j\eta_{c_j}\to\mathcal L_g$，由交数连续性知 $w_j\mathrm L_g(c_j)\to\mathrm A_g$，且

$$
 \frac{i(\eta_{c_j},\eta_{c_j})}{\mathrm L_g(c_j)^2}
 \longrightarrow\frac{2}{\pi\mathrm A_g}.
$$

当 $h_j\to g$ 光滑，长度比趋 1 一致于所有类，故分母也可换成 $\mathrm L_{h_j}(c_j)^2$。在长度趋于无穷且为本原的情形，固定拓扑型乃至自交数有界都不可能满足这条必要条件。普通横截双点若无序计数，常数减半。对幂次应使用 $i(\eta_{c^m},\eta_{c^m})=m^2 i(\eta_c,\eta_c)$，不把重线经一般位置扰动后的最少双点数直接代入。混合平均的自交有异类间的交叉项，**不能**从每个单项自交为零推出混合的自交为零。

## 两篇直接依赖

<a id="Bonahon"></a>

### Bonahon · A · 加权的一条曲线足够

F. Bonahon, *Bouts des variétés hyperboliques de dimension 3*, Ann. of Math. (2) **124** (1986), no. 1, 71–158. [DOI](https://doi.org/10.2307/1971388) · [Irmer–Przytycki–Tapie 英译第四至六章，§4.1，Propositions 4.4、4.5，译本 pp. 5–7](https://www.math.mcgill.ca/pprzytyc/ends.pdf#page=5)。

在闭定向双曲曲面上，单条闭测地线定义的 current 的正实倍数稠密，交数延拓为连续对称双线性配对。前者先逼近为正组合，再连接为单曲线，作者明说与 Sigmund 定理相关。后者在相交三元组上构造横截积并处理近相切处的连续性。§5.1 与 Proposition 6.2 的直接输入。译者注明第四章有调整，不能把英译编号当成法文刊本编号。不可定向推广在工作稿中自行给出，方向双盖上交数乘 2，投影的曲线要保留遍历重数。单侧曲线的原始周期在上层加倍，投影后仍适用平均公式。

<a id="BonahonCurrents"></a>

### BonahonCurrents · A · 端点空间和常数的原始依据

F. Bonahon, *The geometry of Teichmüller space via geodesic currents*, Invent. Math. **92** (1988), no. 1, 139–162. [DOI](https://doi.org/10.1007/BF01393996) · [刊本 pp. 142–143，Fact 1、Propositions 2–3](https://gdz.p.sub.uni-goettingen.de/download/pdf/PPN356556735_0092/LOG_0012.pdf#page=5) · [Theorem 12，p. 147](https://gdz.p.sub.uni-goettingen.de/download/pdf/PPN356556735_0092/LOG_0012.pdf#page=10) · [Propositions 14–15，pp. 151–152](https://gdz.p.sub.uni-goettingen.de/download/pdf/PPN356556735_0092/LOG_0012.pdf#page=14)。

闭负 Euler 特征曲面，以辅助双曲平面的无序端点对表示直线。Liouville current 用交比刻画，给 Teichmüller 空间到 currents 的 proper 拓扑嵌入。14 证明与每条闭曲线相交即双曲长度，15 计算自交。p. 143 还以本文的端点语言直接陈述稠密与交数连续性。p. 151 以遍历典型长弧加有界短路构造闭**曲线**，其 current 极限沿 Liouville 射线。该讨论处在双曲度量下，对一般无共轭点度量不能据此恢复单位切丛中的唯一极限。新工作稿 §5.2 已引 14，建议可同时指 15。表中换算按这两个命题推导。

## 固定拓扑型的对照

<a id="ES"></a>

### ES · B · 与本文最宜并列的等分布定理

V. Erlandsson, J. Souto, *Distribution in the unit tangent bundle of the geodesics of given type*, Ergodic Theory Dynam. Systems **43** (2023), no. 3, 887–903. [DOI](https://doi.org/10.1017/etds.2021.166) · [正式全文，(1.1)–(1.3)，Theorems 1.1、1.2、2.1，Lemma 3.1 和 §3](https://www.cambridge.org/core/journals/ergodic-theory-and-dynamical-systems/article/distribution-in-the-unit-tangent-bundle-of-the-geodesics-of-given-type/96CE9248B431B3F5C0AB8330A5B079E2) · [预印本 pp. 1–4](https://arxiv.org/pdf/2105.01320v1#page=1)、[pp. 9–11](https://arxiv.org/pdf/2105.01320v1#page=9)。预印本中后两项编号为 Theorem 3.1 和 Lemma 4.1。

* **空间和曲线族**　闭连通定向负曲率曲面，允许变负曲率。固定一条本原曲线的无向自由同伦类在曲面自同胚下的轨道。取其中长度不超过 $T$ 的所有本原有向闭轨。拓扑型条件一般比固定自交数严格。
* **权重**　每条有向轨道贡献整段 $dt$，最后除以总长度。两定向都收录，故化为无向族后恰为 $\sum\nu_\gamma/\sum\mathrm L_g(\gamma)$。反向满足 $R\varphi_t=\varphi_{-t}R$，对称性来自成对取轨。有限和不是每条先除以长度再作等权平均。
* **极限**　固定度量上得到同一个与所选型无关的概率 $\mathfrak m^S$，流与反向不变，非遍历、零熵、支撑 Hausdorff 维数 1。紧流形上的投影 Lipschitz，因此其投影也支撑在面积为零的集合上。这最后一句由 1.2 推出，直接排除 $\mathcal P_g$ 及 Liouville 极限。即使曲率恒为 $-1$，该族也不趋向全体本原轨道的极限。
* **为什么**　记 $p$ 为亏格，$d=6p-6$，$E=\{\lambda\in\mathcal{ML}:\mathrm L_g(\lambda)\le1\}$。缩放后的计数在 current 空间中趋向 Thurston 测度的一个倍数。将连续测试转到 current 空间，按一次齐次性多得一个 $T$ 因子，所以族总长度阶为 $T^{d+1}$，条数阶为 $T^d$。若 $m_\lambda$ 是质量 $\mathrm L_g(\lambda)$ 的对称流测度，则

  $$
   \mathfrak m^S=\frac{d+1}{d\,\mathfrak m_{\rm Thu}(E)}
   \int_E m_\lambda\,d\mathfrak m_{\rm Thu}(\lambda).
  $$

  径向积分给分母，拓扑型常数约去。这里是将众多层状集上的测度混合，不能据此说混合 current 自交为零。
* **放置**　§1.1 在全体本原的熵极限与 §5 自选类之间。原文专段说明非定向情形的困难。不可直接把定理放到本文允许的所有曲面。本文 1.1 不预先固定类型，1.4 更允许为逼近目标改变类型。

<a id="MirSim"></a>

### MirSim · C · 简单闭曲线的多项式规律

M. Mirzakhani, *Growth of the number of simple closed geodesics on hyperbolic surfaces*, Ann. of Math. (2) **168** (2008), no. 1, 97–125. [DOI](https://doi.org/10.4007/annals.2008.168.97) · [期刊原文，Theorems 1.1–1.2，pp. 98–99](https://annals.math.princeton.edu/wp-content/uploads/annals-v168-n1-p03.pdf#page=2)。

有限面积完备双曲曲面，亏格 $p$，尖点数 $n$。固定有理简单多曲线的映射类群轨道，长度截断计数除以 $T^{6p-6+2n}$ 趋于 $c(\gamma)B(X)/b_{p,n}$，其中 $B(X)$ 是测度层状集长度单位球的 Thurston 体积。工具为积分多曲线计数、模空间积分与 Weil–Petersson 体积。§1.1 若解释为何拓扑筛选使增长从指数变成多项式，宜引此处。不能把“简单”省掉后只引 2008。

<a id="MirAll"></a>

### MirAll · B · 一般类型

M. Mirzakhani, *Counting Mapping Class group orbits on hyperbolic surfaces*, [arXiv:1601.03342v1，Theorem 1.1，pp. 2–3](https://arxiv.org/pdf/1601.03342v1#page=2), 13 Jan. 2016. 未确认同题正式刊本。

同一有限面积双曲设定。可以用非简单曲线或有限和的各分量长度之和，轨道计数归一化后的极限仍分解为类型常数与曲面的长度单位球体积因子。证明使用地震流的遍历性质。p. 3 明确预见可结合 Erlandsson–Souto 获得单位切丛分布。欲引用后者应直接到 ES 2023，而非把预期当作已写出的流测度定理。§1.1 若保留一般类型的史实，邻接 ES。

<a id="ES0"></a>

### ES0 · B · 有界自交与小交角

V. Erlandsson, J. Souto, *Counting curves in hyperbolic surfaces*, Geom. Funct. Anal. **26** (2016), no. 3, 729–777. [DOI](https://doi.org/10.1007/s00039-016-0374-7) · [预印本 Theorems 1.1、1.2，pp. 1–4](https://arxiv.org/pdf/1508.02265v1#page=1)。

1.1 的完整计数极限限于单尖点环面。另一个与本文更近的命题 1.2 在闭双曲曲面上固定多曲线自交数 $k$ 及 $\delta>0$，最大锐交角至少 $\delta$ 的长度截断计数为 $o(T^{6p-6})$。用 current 累积到测度层状集、近切解交与组合计数。§5 的对照，交角统计不等于方向纤维的均匀性。

<a id="RS"></a>

### RS · B · 填充 current 的映射类群计数

K. Rafi, J. Souto, *Geodesic Currents and Counting Problems*, Geom. Funct. Anal. **29** (2019), no. 3, 871–889. [DOI](https://doi.org/10.1007/s00039-019-00502-7) · [刊本 Main Theorem、Theorem 1.2，pp. 872–874](https://www.math.utoronto.ca/~rafi/Papers/CurrentsAndCounting.pdf#page=2)。

紧定向负 Euler 特征曲面有 $r$ 个边界分量，在内点取紧支撑填充 current $\alpha$，用正连续一次齐次 $f$ 截断。在归一化 $T^{-(6p-6+2r)}$ 下，计数 $\phi\in{\rm Map}$ 满足 $f(\phi\alpha)\le T$ 得 $m(\alpha)m(f)/\mathbf m_\Sigma$ 型常数。计算的是群元素，需留意有限稳定子。更本质的 1.2 是缩放轨道点质量在 **current 空间**中趋于 Thurston 测度的倍数。方法为预紧、极限分类与定标。§5 可用来解释“改变长度泛函”和“改变目标轨道测度”的差别。一般不填充的固定型与单曲线逼近都不能直接套 Main Theorem。

<a id="EPS"></a>

### EPS · B · 稳定长度和标记长度

V. Erlandsson, H. Parlier, J. Souto, *Counting curves, and the stable length of currents*, J. Eur. Math. Soc. **22** (2020), no. 6, 1675–1702. [DOI](https://doi.org/10.4171/JEMS/953) · [Theorems 1.1、1.5 及 Corollary 1.3，预印本 pp. 2–4](https://arxiv.org/pdf/1612.05980v1#page=2)。

无挠 Gromov 双曲群在测地度量空间上作离散余紧等距作用，稳定平移长 $\lim_{n\to\infty}n^{-1}\inf_x d(x,\gamma^nx)$ 唯一连续延拓至有向 currents，且反向不变。证明用流空间、截面和平均。曲面 $3p+r>3$ 时，对指定必要曲线轨道，按作用平移长截断有正的多项式渐近，1.3 包括完备黎曼长度。§5 的无共轭点条件让每个轴的标记长度与稳定长度相等。延拓不单独给 Crofton 密度、$i(\mathcal L_g,\mathcal L_g)$ 或 Lemma 5.5。

<a id="DLR"></a>

### DLR · C · 特殊平坦结构中的归一化

M. Duchin, C. J. Leininger, K. Rafi, *Length spectra and degeneration of flat metrics*, Invent. Math. **182** (2010), no. 2, 231–277. [DOI](https://doi.org/10.1007/s00222-010-0262-y) · [预印本 Theorems 1、2、4，p. 2](https://arxiv.org/pdf/0907.2082v1#page=2)、[Proposition 22，p. 21](https://arxiv.org/pdf/0907.2082v1#page=21)。

有限型曲面上的单位面积半平移结构。复杂度至少 2 时，一族简单曲线在此空间谱刚性当且仅当它在射影测度叶丛空间稠密。把二次微分各方向的叶丛 current 积分得 $L_q$，与曲线配对给长度，自交 $\pi/2$。这与上表的 $B_g$ 口径一致。§5.2 的比较资料。这里允许锥点，与 §7 的光滑平坦环面不同，也没有证明本文方向恢复。

<a id="MT"></a>

### MT · C · 连续延拓的公理途径

D. Martínez-Granado, D. P. Thurston, *From curves to currents*, Forum Math. Sigma **9** (2021), e77. [DOI](https://doi.org/10.1017/fms.2021.68) · [修订预印本 Theorem A，p. 4](https://arxiv.org/pdf/2004.01550v3#page=4)。同作者 [*Erratum to ‘From Curves to Currents’*, **13** (2025), e16](https://doi.org/10.1017/fms.2024.151)，[更正全文](https://www.cambridge.org/core/journals/forum-of-mathematics-sigma/article/erratum-to-from-curves-to-currents/A2516783F79507E069E3295CC1E6F654)。

在文中的闭定向曲面上，满足准解交、凸并、稳定性及齐次条件的曲线泛函唯一延拓为连续齐次泛函。证明通过平滑交叉和闭曲线平均。勘误纠正了 essential crossing 过宽的定义，主结果保留。§5.1 的方法背景，无需替换现有直接论证。

<a id="MT26"></a>

### MT26 · B · 哪种长度可由交数表示

D. Martínez-Granado, D. P. Thurston, *Lengths as intersections on surfaces*, [arXiv:2605.04031v2，Theorem A、Corollary B，pp. 2–3](https://arxiv.org/pdf/2605.04031v2#page=2), 30 Oct. 2026.

闭定向双曲曲面上，曲线泛函为与某个 current 的交数，当且仅当在不交并下可加且本质交叉解交不增。用端点矩形上的质量构造对偶 current。应用包括有共轭点的黎曼度量乃至可逆 Finsler 度量的长度对偶。**对偶存在**不保证它是全体轨道的 Liouville 横截测度推前，不能保留 §5 的自交面积等式或用来删掉无共轭点条件。仅建议在 §5 讨论适用范围时考虑。

## 标记长度谱、比较与积分几何

<a id="Otal"></a>

### Otal · B · 已知所有交数能恢复什么

J.-P. Otal, *Le spectre marqué des longueurs des surfaces à courbure négative*, Ann. of Math. (2) **131** (1990), no. 1, 151–162. [DOI](https://doi.org/10.2307/1971511) · [作者学位论文中收录的原文，印页 115–125，Théorèmes 1、2，Proposition 3](https://www.math.univ-toulouse.fr/~otal/Otal_thesis.pdf#page=125)。此处第二定理在[印页 117](https://www.math.univ-toulouse.fr/~otal/Otal_thesis.pdf#page=127)。

闭曲面上两负曲率度量的标记长度谱相同给同伦于恒等的等距。与 §5 更直接的是第二定理，所有闭曲线交数确定一个 current。先从交数恢复端点矩形质量，再由 Crofton 把标记谱变成 current 信息，用交角和凸性获得几何刚性。§1.1 或 §5.2 可用它明确两类逆问题的区别。底面投影不提供所有交数，端点 current 的确定性也不自动决定其在条带内的条件测度。

<a id="Croke"></a>

### Croke · C · 独立的负曲率刚性结果

C. B. Croke, *Rigidity for surfaces of non-positive curvature*, Comment. Math. Helv. **65** (1990), 150–169. [DOI](https://doi.org/10.1007/BF02566599) · [ETH 归档标识](https://doi.org/10.5169/seals-49718)（[DataCite 题录](https://api.datacite.org/dois/10.5169/seals-49718)） · [作者回顾 §5](https://www2.math.upenn.edu/~ccroke/dvi-papers/rigidity.pdf) · [CFF 首段](https://www2.math.upenn.edu/~ccroke/dvi-papers/cff.pdf#page=1)。

在此只采用作者后文明确归于 Croke 与 Otal 两条独立路线的闭曲面负曲率标记长度谱刚性。方法背景是边界距离、测地线对应和几何比较。ETH 刊本要求交互验证，未核其内部定理号，不能从题名推定所有仅非正曲率情形已经在该篇解决。若 §1.1 写该历史，使用有直接出处的 CFF 一并澄清。

<a id="CFF"></a>

### CFF · B · 无共轭点条件下的端点映射

C. Croke, A. Fathi, J. Feldman, *The marked length-spectrum of a surface of nonpositive curvature*, Topology **31** (1992), no. 4, 847–855. [DOI](https://doi.org/10.1016/0040-9383(92)90013-8) · [作者版 Theorems A–B，p. 1，Theorem 1.1、Proposition 1.3、Corollary 1.4 及 Lemma 1.5 的证明，pp. 2–4](https://www2.math.upenn.edu/~ccroke/dvi-papers/cff.pdf#page=1)。

A 的一侧非正曲率，另一侧无共轭点，闭曲面同标记谱即有同伦于恒等的等距。B 的两侧均无共轭点，但另有亏格和保角条件。前段的 Morse 比较、同端点线不相交并界出条带、交叉关系保持、Liouville 横截测度向参考直线空间推前，都与 §5.2 直接对应。可援引以缩短几何准备，须把定向双盖和 crossing 计数另写清。保角或等谱在本文选择过程中都没有给出。

<a id="Fathi"></a>

### Fathi · C · 无共轭点标记谱的早期说明

A. Fathi, *Le spectre marqué des longueurs des surfaces sans points conjugués*, C. R. Acad. Sci. Paris Sér. I Math. **309** (1989), 621–624. [作者上传记录](https://www.researchgate.net/publication/265999739_The_marked_length_spectrum_of_surfaces_without_conjugate_points) · [Arcostanzo 书目末页](https://numdam.org/item/TSG_1989-1990__8__27_0.pdf#page=11) · [CFF，p. 3](https://www2.math.upenn.edu/~ccroke/dvi-papers/cff.pdf#page=3)。

作者 PDF 未能获取，未确认 DOI。CFF 的 Lemma 1.5 证明明确将用 Morse 映射推前 Liouville 测度的方法归于该文。§5.2 可由 CFF 原文引出这条线索。没有据此归给 Fathi 一个关于两侧均无共轭点的无条件刚性定理。

<a id="CroF"></a>

### CroF · C · 长弧的平均伸长

C. Croke, A. Fathi, *An Inequality between Energy and Intersection*, Bull. London Math. Soc. **22** (1990), no. 5, 489–494. [DOI](https://doi.org/10.1112/blms/22.5.489) · [作者之一的后文 pp. 279–280](https://www.numdam.org/article/AIF_1993__43_1_279_0.pdf#page=2)。

刊本 PDF 访问受限。依后文核到其交量通过固定端点同伦类中长弧的最短比较长度取平均定义。原文的能量常数、等号条件未直接验证。不能仅凭名称把它当作 Lemma 5.5 的 $L^1$ 上界，尤其不能由较弱的平方平均上界推出所需一次平均上界。§5 的候选背景。

<a id="FF"></a>

### FF · B · 负曲率中确实可以对极限求导

A. Fathi, L. Flaminio, *Infinitesimal conjugacies and Weil-Petersson metric*, Ann. Inst. Fourier **43** (1993), no. 1, 279–299. [DOI](https://doi.org/10.5802/aif.1331) · [Theorems 1.2–1.5，pp. 281–283](https://www.numdam.org/article/AIF_1993__43_1_279_0.pdf#page=4) · [Lemma 5.1、Proposition 5.2，pp. 294–295](https://www.numdam.org/article/AIF_1993__43_1_279_0.pdf#page=17)。

闭流形上**严格负曲率**的光滑度量族，采用有向横截 currents。与固定 current 的长度配对随参数光滑，各阶导数和 current 联合连续。若 $\Phi_g(\alpha)$ 为对应的流测度，第一次变分为 $\tfrac12\int\dot g(v,v)\,d\Phi_g(\alpha)$。由沿流的 Morse 时间变换以及 Dirac currents 稠密性证明。定理 1.4 中用原轨道作比较曲线已给该情形下 5.5 的思路。§6.2 的关键差别在于无共轭点内点上缺少这种统一的沿流共轭及导数连续性，不能只凭函数值收敛换极限。

<a id="ConS"></a>

### ConS · B · 条带零测度是独立条件

D. Constantine, *Marked length spectrum rigidity in nonpositive curvature with singularities*, Indiana Univ. Math. J. **67** (2018), no. 6, 2337–2361. [DOI](https://doi.org/10.1512/IUMJ.2018.67.7545) · [预印本 Theorem 1、Corollary 2，pp. 1–2](https://arxiv.org/pdf/1507.04970v1#page=1) · [§4，Propositions 4.1、4.3–4.5，pp. 9–10](https://arxiv.org/pdf/1507.04970v1#page=9)。

闭定向亏格至少 2，允许有限个锥角大于 $2\pi$ 的奇点。一侧无共轭点且条带切向量集体积零，另一侧非正曲率，同标记谱给与恒等等痕的等距。两侧非正时有推论。通过非奇异线上的横截测度、交数长度公式和支撑识别锥点。pp. 1–2 明确把条带零测度单列，不能援它证明 §7 所需的所有无共轭点度量都几乎处处单纤维。其 §4 可作 §5 Crofton 的参照。

<a id="Alv"></a>

### Alv · C · 积分几何中的长度

J. C. Álvarez Paiva, G. Berck, *What is wrong with the Hausdorff measure in Finsler spaces*, Adv. Math. **204** (2006), no. 2, 647–663. [DOI](https://doi.org/10.1016/j.aim.2005.06.007) · [Proposition-Definition 5.1、Theorem 5.2，预印本 pp. 12–13](https://arxiv.org/pdf/math/0408413v1#page=12)。

当 Finsler 流形的**有向**测地线空间本身为流形，可用余球丛上的典范形式下降，再以余面积公式对相交次数积分，得到 Holmes–Thompson 超曲面体积。§5 的局部 Crofton 解释可作类比。闭曲面整个轨道空间未必是流形，本文在普遍覆叠和流盒上计算，不直接使用这个全局假设。调研名单只给出 Álvarez，按积分几何语境查到这一相关工作，未将不同同姓作者的结论合并。

## 短段相交与自交数量级

<a id="Lal"></a>

### Lal · B · 同一局部平行四边形，不同的概率问题

S. P. Lalley, *Statistical regularities of self-intersection counts for geodesics on negatively curved surfaces*, Duke Math. J. **163** (2014), no. 6, 1191–1261. [DOI](https://doi.org/10.1215/00127094-2649425) · [作者所载刊本 Theorems 1.1、1.3，pp. 1192–1195](https://www.stat.uchicago.edu/~lalley/Papers/duke.pdf#page=2) · [Definition 2.1、Lemma 2.2、(10)–(13)，pp. 1197–1198](https://www.stat.uchicago.edu/~lalley/Papers/duke.pdf#page=7)。

紧负曲率曲面上，随机取 Liouville 初始向量所得长弧，与在长度不超过 $T$ 的闭测地线中均匀抽取的一条，其统计源不同。后者的二次主项由最大熵统计控制，1.3 讨论常负曲率时 $T$ 尺度的波动和变负曲率时 $T^{3/2}$ 尺度的高斯波动。证明用短段相交核、符号动力系统与 U 统计量。**与 Proposition 5.6 最近的已核技术前例**是把初点可行域近似为面积 $s^2\lvert\sin\theta\rvert$ 的菱形。那里相对 Liouville 积分。本文的极限角分布可奇异且可测地依赖底点，需要先作局部上界和微分，再用反向对称与 Fourier 等号情形。若标明这项局部先例，宜指 §2，不引用随机波动公式作为确定性定理。

**常数核查**　刊本 p. 1192 (1) 印 $1/(4\pi\lvert\Upsilon\rvert)$。同刊 p. 1197 (10) 有无序计数因子 $1/2$，p. 1198 (13) 对无角权取 1 时给

$$
 \frac12\frac{\int_0^{2\pi}\lvert\sin\theta\rvert\,d\theta}{2\pi\mathrm A_g}
   =\frac1{\pi\mathrm A_g}.
$$

按通常的面积和无序相交口径两者不一致，不能靠有向与无向的一次折半消掉。本文应从 Bonahon 的配对和正文密度自算。这里记录实际印刷差异，不主张已找到正式勘误。

<a id="Hj"></a>

### Hj · C · 常曲率下的交数集中

Y. A. Herrera Jaramillo, *Intersection numbers of geodesic arcs*, Rev. Colombiana Mat. **49** (2015), no. 2, 307–319. [期刊卷页](https://revistas.unal.edu.co/index.php/recolma/article/view/60450) · [DOI](https://doi.org/10.15446/recolma.v49n2.60450) · [预印本 Definition 1.1、Theorems 1.3、1.5、Corollary 1.6，pp. 1–2](https://arxiv.org/pdf/1301.7713v9#page=1)。Crossref 线上日期为 2016，卷年采刊方 2015。

闭定向曲面亏格 $p\ge2$，曲率 $-\kappa$。用流测度大偏差与交数连续性研究两条闭轨的归一交数、长弧自交及闭轨自交的集中。所列 $\kappa/(2\pi^2(p-1))$ 数值与本文**有序**常数一致。不过预印本 Definition 1.1 的集合写作交点 $x$ 的集合，遇到自交及重交时不能无说明地替代有序参数对。只作为 Proposition 5.6 的核对线索。

**可用的引言层次**　最短路径是 Bonahon 的长度与自交、ES 的固定型与本文自由选择的类型。若再加一句技术来源，优先 Lalley 的短段核或 FF 的严格负曲率变分。Otal–CFF 属于“由标记谱恢复几何”的对照，不能把它写成本文的投影唯一性。RS 和 DLR 的具体数学联系保留在报告，不需要同时插入 Introduction。

## 有向逼近所用的推广

<a id="Bon91"></a>

### Bon91 · B · 单个有向共轭类的稠密性

F. Bonahon, *Geodesic currents on negatively curved groups*, in *Arboreal Group Theory* (Berkeley, CA, 1988), Math. Sci. Res. Inst. Publ. **19**, Springer, New York, 1991, 143–168. [DOI](https://doi.org/10.1007/978-1-4612-3142-4_5) · [作者著作表第 36 项](https://dornsife.usc.edu/francis-bonahon/francis-bonahon-list-of-publications/) · [EPS §3.4，pp. 14–15](https://arxiv.org/pdf/1612.05980v1#page=14)。

出版书目已核，未获原书章节全文。所用形式由 EPS 正文明确写出并归给该文。无挠双曲群的有序不同边界对上的群不变正 Radon 测度可由正倍数的单个有向共轭类 current 逼近。每一原子对应一条有向轴，取幂对应倍数。§5 目前的无向引理不需增加此引文。若采纳[单条有向加强](../shortcut-orbits.md)，建议直接指向 EPS §3.4 所列形式，也可用辅助双曲流上的单周期测度稠密性给独立依据。

<a id="Bj"></a>

### Bj · B · 纤维极值问题的经典解

G. Björck, *Distributions of positive mass, which maximize a certain generalized energy integral*, Ark. Mat. **3** (1956), no. 3, 255–269. [DOI](https://doi.org/10.1007/BF02589412) · [原文影印，Theorems 1、4，pp. 256、258](https://archive.ymsc.tsinghua.edu.cn/pacm_download/116/6922-11512_2007_Article_BF02589412.pdf#page=2) · [球面的对称性，p. 261](https://archive.ymsc.tsinghua.edu.cn/pacm_download/116/6922-11512_2007_Article_BF02589412.pdf#page=7)。

欧氏空间非空紧集上概率的距离幂能量 $\iint |u-v|^\lambda\,dm(u)dm(v)$ 有最大值，$0<\lambda<2$ 时极大者唯一。方法是零总质量的差测度的严格负型不等式。圆周上由旋转对称即为均匀测度。取 $\lambda=1$，将方向送到 $e^{2i\theta}$，则 $|\sin(\theta-\phi)|=\tfrac12|e^{2i\theta}-e^{2i\phi}|$。所以 §5.3 最后的**单纤维**极值与等号条件有这一先例。推回原圆周需要反向对称。它没有处理轨道测度的弱极限、底面微分或非平直测地线的相交数。正文 Fourier 展开更短，还给出[每个偶模的定量亏损](../shortcut-intersections.md)。如保留自足证明，可在 §5.3 提及此对照。

## 同姓作者及不同维度

<a id="Alb"></a>

### Alb · D · 三维流形中的曲面类比

S. Alvarez, *Foliated Plateau problems, geometric rigidity and equidistribution of closed $k$-surfaces*, [arXiv:2502.07626v1，Theorems 4.7–4.8、Lemma 4.10、Theorem 4.11，pp. 23–24](https://arxiv.org/pdf/2502.07626v1#page=23), 11 Feb. 2025. 综述，未确认同题刊本。

闭双曲三流形上另取截面曲率至多 $-1$ 的度量，$0<k<1$。从拟 Fuchsian 常数趋 1 的曲面子群选择 $k$-曲面，使相应不变测度趋向全支撑的 laminar 测度。使用 Kahn–Marković 构造和齐性空间不变测度分类。这里的 conformal current、叶状空间和限制条件均不同于本文 §5 在曲面上用的线空间。此工作说明有另一类“选择单个对象逼近”的问题，不能据此论证 1.4 或给出面积投影刚性。保留于报告，和 Álvarez Paiva 的积分几何工作分列。
