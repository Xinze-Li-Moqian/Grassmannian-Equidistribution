# 6　由投影恢复不变测度

[报告](../README.md) · [简化 1.3 的详细推导](../shortcut-rigidity.md) · [熵与投影](03-orbits.md) · [无焦点](07-strips.md)

在定向曲面上相对于 $\bar\mu_g$ 书写分布。投影约束规定第 0 模为 1，反向不变使所有奇模消失。不变性给

$$
 \eta_+u_{k-1}+\eta_-u_{k+1}=0,\qquad
 \eta_\pm=\tfrac12(X\mp iH),\qquad H=[V,X].
$$

文献中有 $X_\perp=[X,V]=-H$ 的记法，应按升模和降模的作用对应。这里的 $\eta_\pm$ 与 §5 的计数 current $\eta_c$ 无关。

| 已知条件 | 可以推出 | 仍缺什么 |
|---|---|---|
| 闭定向曲面，$Xu=0$，0、1 模光滑 | BLP 给 $u$ 在 $\mathcal K_g$ 光滑 | 未给正性、满支撑、解析或常值 |
| $S^2$ 任意度量，偶不变分布 | 投影决定分布 | 一般有向测度有奇模 |
| 完备连通定向有限面积，Liouville 遍历，正概率投影均匀 | Han 给所有流不变概率的唯一性 | 不能把仅存在共轭点代入遍历性 |
| 闭定向 Anosov 曲面，允许任意分布 | 可构造很多不变分布 | 分布不必是正测度，尤其不能给 Han 的反例 |
| $\chi<0$ 闭曲面光滑 $K\le0$ | RRHW 与 Han 合用，必要时取方向双盖 | 无焦点允许正曲率区，不能直接代入 |
| 稿件 1.3 的泛型度量 | 反向不变的概率唯一 | 不宣称 Liouville 遍历，也不指定任意取向 |

## 直接比较

<a id="KKW"></a>

### KKW · B · 原猜想

A. Katok, G. Knieper, H. Weiss, *Formulas for the derivative and critical points of topological entropy for Anosov and geodesic flows*, Comm. Math. Phys. **138** (1991), no. 1, 19–31. [DOI](https://doi.org/10.1007/BF02099667) · [作者所存刊本，Theorem 4 及 Conjectures 1–3，p. 21](https://akatok.s3.amazonaws.com/pub/AKCMP1991.pdf#page=3)。

从拓扑熵关于时间变换和度量的导数考察临界点。Theorem 4 处理紧曲面单位面积的负曲率 $C^2$ 度量，临界点恰为常负曲率。**Conjecture 3** 则对任意维紧负截面曲率流形、任意流不变 Borel 概率，若在所有逆像 $\pi^{-1}(A)$ 上与 Liouville 概率一致，则二者相等。没有反向不变假设，也没有将候选限制为最大熵测度。§4 开场引用准确，§1.1 可用一句给出问题源头。本文 1.3 的度量都存在共轭点，与负曲率不交，不宜说成解决该猜想。

<a id="Han"></a>

### Han · A · 利用遍历性处理正测度

X. Han, *Invariant measures with uniform projection on surfaces and billiards*, [arXiv:2611.18817v1，(1.1) 及 Theorem 1.1，pp. 1–3](https://arxiv.org/pdf/2611.18817v1#page=1), 13 Nov. 2026. [§2.3，Steps 1–5，pp. 14–17](https://arxiv.org/pdf/2611.18817v1#page=14)。预印本。

连通、完备、定向、面积有限的黎曼曲面，若测地流对归一 Liouville 测度遍历，则流不变且投影恰为归一面积的**任意概率**是 Liouville 概率。可由有限覆盖推到适用的不可定向例子。没有要求候选概率自身遍历或绝对连续。

先反向平均为 $\nu$，构造 $F=1+2\sum_{j\ge1}\nu_{2j}$。单侧级数依旧流不变，且实部为原对称正测度。经纤维 Carathéodory 积分得到实部为正的全纯函数，再用 Cayley 变换取得有界全纯函数。其不变边界值才可用遍历性。最后用 Liouville 概率在不变概率凸集中的极端性恢复原取向。稿件 §3 引 Steps 2–3 的方法来源恰当，§4 与 §7 引 Theorem 1.1。只在 $\mathcal C$ 内泛型并不足以使用后两步。Han 本人 p. 3 已说明变负曲率曲面上最大熵概率投影均匀的判别。另见 [Katok 与 Freire–Mañé 的比较](03-orbits.md)，可进一步覆盖无共轭点情形。

<a id="BLP"></a>

### BLP · A · 最有可能缩短主证明的已有定理

J. Bohr, T. Lefeuvre, G. P. Paternain, *Invariant distributions and the transport twistor space of closed surfaces*, J. Lond. Math. Soc. (2) **109** (2024), no. 5, e12894. [DOI](https://doi.org/10.1112/jlms.12894) · [Cambridge 库正式刊本](https://api.repository.cam.ac.uk/server/api/core/bitstreams/31b16d40-bdbf-4103-b8aa-21e3a35b67a3/content) · [arXiv:2301.07391v3](https://arxiv.org/pdf/2301.07391v3)。

| 结果 | 刊本页 / v3 页 | 数学内容与本文位置 |
|---|---|---|
| Theorems 1.1、1.2 | 4–5 / 3–4 | 闭定向曲面上，twistor 内部有边界多项式增长的全纯函数与流不变纤维单侧分布对应。任意球面度量甚至无增长条件时也只有常数。平坦环面为圆盘代数的对应版本。Anosov 情形光滑到边界者为常数，但允许多项式增长时有无限维空间 |
| Theorem 1.3 | 6 / 5 | 正曲率时由 $Xu$ 及低两模控制 Sobolev 范数。量化估计比单纯核消失假设强 |
| Lemma 2.2(i) | 10 / 9 | 亏格零时 $\eta_-$ 在所有正模单射。高亏格正模核包括全纯微分，球面归纳不能照搬 |
| [Theorem 4.1 与 Corollary 4.2](https://api.repository.cam.ac.uk/server/api/core/bitstreams/31b16d40-bdbf-4103-b8aa-21e3a35b67a3/content#page=18) | 18–19 / 16–17 | $Xu=0$，$u_0,u_1$ 光滑，则所有系数光滑，奇异支撑闭、流不变，且其中的整条测地线无共轭对。由垂直丛扭转、波前传播和 Jacobi 场证明，**无曲率假设** |
| [Lemma 5.2](https://api.repository.cam.ac.uk/server/api/core/bitstreams/31b16d40-bdbf-4103-b8aa-21e3a35b67a3/content#page=27) | 27 / [v3 §5](https://arxiv.org/pdf/2301.07391v3#page=24) | 衰减输运方程、低两模为零的核消失步骤只用亏格零，证明末句明说未用正曲率。§7 的球面推论由此直接得到，再对 $\mathbb{RP}^2$ 提升 |

**逻辑边界**　$u$ 在某开集光滑只排除奇性，允许 $u$ 在该开集恒为零。故 Corollary 4.2 本身未证明 Proposition 3.1。它也没说解析度量给解析正则性。另一方面，保留稿件 3.1，把 3.2 用于任意开片，可以得到 $\mathcal K_g$ 内周期向量稠密。再用 4.2 的光滑性、周期点非退化和原稿的单侧传播取得 1.3。详见[独立推导](../shortcut-rigidity.md)。这改变了需引用的证明输入，不意味着有论文已陈述 1.3。

<a id="Flaminio"></a>

### Flaminio · B · 正曲率球面的前例

L. Flaminio, *Une remarque sur les distributions invariantes par les flots géodésiques des surfaces*, C. R. Acad. Sci. Paris Sér. I Math. **315** (1992), no. 6, 735–738. [Gallica 馆藏](https://gallica.bnf.fr/ark:/12148/cb34394200t/date1992) · [BLP 刊本，p. 6 及 p. 27](https://api.repository.cam.ac.uk/server/api/core/bitstreams/31b16d40-bdbf-4103-b8aa-21e3a35b67a3/content#page=6) · [Han，p. 2、p. 34](https://arxiv.org/pdf/2611.18817v1#page=2)。

BLP 明确归于此文的结论是正曲率球面上，**偶的流不变分布**由底面投影确定。与 §7 开头相符。BLP 的 Fourier 递推给出无正曲率限制的定性论证。未能调出 1992 原刊正文，原证工具、内部编号和 DOI 未作推断。§7 现有写法把更广范围归于 BLP 的论证，应保留此区别。

<a id="ChangPollard"></a>

### ChangPollard · A · 条件角概率

J. T. Chang, D. Pollard, *Conditioning as disintegration*, Statist. Neerlandica **51** (1997), no. 3, 287–317. [DOI](https://doi.org/10.1111/1467-9574.00056) · [刊本 Theorems 1、2(iii)，pp. 293–294](https://www.stat.yale.edu/~jtc5/papers/ConditioningAsDisintegration.pdf#page=7)。

度量空间的 $\sigma$-有限 Radon 测度，经可测映射到含所有单点、可数生成的可测空间，对支配推前的 $\sigma$-有限测度有几乎处处唯一的分解。用推前本身作基准时条件测度几乎处处为概率。本文是紧光滑空间上的有限情形，§3 的 $\lvert a_k(x)\rvert\le1$ 与 §5 的角概率都适用。不能在任意指定的底点直接选用几乎处处性质。

## 投影维数及绝对连续性

<a id="LeLi"></a>

### LeLi · B · 维数阈值

F. Ledrappier, E. Lindenstrauss, *On the projections of measures invariant under the geodesic flow*, Int. Math. Res. Not. **2003**, no. 9, 511–526. [DOI](https://doi.org/10.1155/S1073792803208114) · [作者版 Theorem 1.1、Corollary 1.2，pp. 1–2](https://math.huji.ac.il/~elon/Publications/led.pdf#page=2)。

紧黎曼曲面上任意流不变概率，按文中点态维数的本质下确界，若 $\dim\mu\le2$，则 $\dim(\pi_\#\mu)=\dim\mu$。若 $\dim\mu>2$，投影对面积绝对连续。用流不变性将单个投影问题转入投影族和能量估计。§4 比较，等于指定密度 1 是额外约束。取等号 $\dim\mu=2$ 不可调用严格不等式的分支。

<a id="HJJL"></a>

### HJJL · B · 满维仍可奇异

R. Hovila, E. Järvenpää, M. Järvenpää, F. Ledrappier, *Singularity of projections of 2-dimensional measures invariant under the geodesic flow*, Comm. Math. Phys. **312** (2012), no. 1, 127–136. [DOI](https://doi.org/10.1007/s00220-011-1387-6) · [Theorem 1.1，预印本 pp. 1–2](https://arxiv.org/pdf/1104.2687v1#page=1)。

每个紧负曲率曲面都有遍历不变测度，投影的 Hausdorff 维数为 2 却对面积奇异。通过符号模型构造，借维数估计与零面积载集区分两种结论。§1.1 若空间紧张，可只在报告保留。没有反驳 Han，后者要求投影精确相等。

## Fourier、输运与层析

<a id="GKa"></a>

### GKa · C · 局部算子和谱刚性

V. Guillemin, D. Kazhdan, *Some inverse spectral results for negatively curved 2-manifolds*, Topology **19** (1980), no. 3, 301–312. [DOI](https://doi.org/10.1016/0040-9383(80)90015-4) · [PSU 引述，作者版 pp. 3、8](https://users.jyu.fi/~salomi/pub/invdis_anosov8.pdf#page=8) · [Han §2.1](https://arxiv.org/pdf/2611.18817v1#page=11)。

闭负曲率曲面的谱刚性及角升降算子是历史来源。以周期数据和 Fourier 递推分析张量的势部分。未直接取得 Topology 原页，以后文对方法及适用范围的明确归属为限。§3 的技术出处可与 BLP 区分，避免用此条为一般光滑曲面的分析结论背书。

<a id="GKb"></a>

### GKb · C · 早期不变分布

V. Guillemin, D. Kazhdan, *On the cohomology of certain dynamical systems*, Topology **19** (1980), no. 3, 291–299. [DOI](https://doi.org/10.1016/0040-9383(80)90014-2) · [PSU §2，作者版 p. 10 对原构造的复述](https://users.jyu.fi/~salomi/pub/invdis_anosov8.pdf#page=10)。

后文指出负曲率上以与 $\ker\eta_-$ 正交的解逐阶提升，控制 Sobolev 范数，构造具有指定模的不变分布。未直接取得原页。与 §3 的截取已有分布的正频部分不同，这一方向从低模向上构造分布。

<a id="PSU"></a>

### PSU · B · 允许奇异的不变分布

G. P. Paternain, M. Salo, G. Uhlmann, *Spectral rigidity and invariant distributions on Anosov surfaces*, J. Differential Geom. **98** (2014), no. 1, 147–181. [DOI](https://doi.org/10.4310/jdg/1406137697) · [作者版 Theorems 1.1–1.2、1.4–1.6，pp. 2–6](https://users.jyu.fi/~salomi/pub/invdis_anosov8.pdf#page=2) · [§2，pp. 8–10](https://users.jyu.fi/~salomi/pub/invdis_anosov8.pdf#page=8)。

闭定向 Anosov 曲面的二张量射线变换在无散度部分单射，进而有谱刚性。1.4 对任意光滑底面函数 $f$ 构造 $H^{-1}$ 不变分布 $w$，$w_0=f$。1.5 处理无散度一形式。1.6 对全纯高阶微分另有无零曲率困轨及无焦点、非正曲率或相应阈值条件。核心方法包括 Pestov 恒等式、Fourier 分解和对偶估计。**存在给定低模的分布**与**正概率是否唯一**必须分开。§3 可引其 §2 作为算子和能量估计来源，稿件本身没有借用该射线变换单射定理。

<a id="PsuB"></a>

### PsuB · C · 从低阶数据构造不变分布

G. P. Paternain, M. Salo, G. Uhlmann, *Invariant distributions, Beurling transforms and tensor tomography in higher dimensions*, Math. Ann. **363** (2015), nos. 1–2, 305–362. [DOI](https://doi.org/10.1007/s00208-015-1169-0) · [Theorem 1.1、Corollary 1.2、Theorem 1.3，预印本 pp. 5–6](https://arxiv.org/pdf/1404.7009v2#page=5)。

闭秩一非正曲率流形上，对 $X_- f=0$ 的第 $k_0$ 阶球谐输入，用 Beurling 变换及能量估计构造 $Xw=0$、$w_{k_0}=f$ 的负阶 Sobolev 分布。一般 Anosov 情形 1.3 只直接陈述 $k=0,1$。§3 参照，未给反向不变、投影均匀的正概率反例。

<a id="Gui"></a>

### Gui · B · 周期积分与任意阶张量

C. Guillarmou, *Invariant distributions and X-ray transform for Anosov flows*, J. Differential Geom. **105** (2017), no. 2, 177–208. [DOI](https://doi.org/10.4310/jdg/1486522813) · [Theorems 1.1、1.3–1.4，预印本 pp. 2–4](https://arxiv.org/pdf/1408.4732v2#page=2)。

对保光滑概率的混合 Anosov 流以预解式构造映至不变分布的算子 $\Pi$。对 Anosov 测地流得到椭圆法算子，曲面情形的 1.4 给全阶闭轨积分在无散度张量上的单射。对张量 $q$ 测所有闭轨积分、和对测度 $\mu$ 测所有底面函数，是两个不同的量词顺序。§4 的比较背景。不能将前者直接当成 $\mathcal P_g$ 单点性。

<a id="PU"></a>

### PU · C · 有边界的刚性来源

L. Pestov, G. Uhlmann, *Two dimensional compact simple Riemannian manifolds are boundary distance rigid*, Ann. of Math. (2) **161** (2005), no. 2, 1093–1110. [DOI](https://doi.org/10.4007/annals.2005.161.1093) · [Theorems 1.1–1.3，pp. 1094–1095](https://annals.math.princeton.edu/wp-content/uploads/annals-v161-n2-p12.pdf#page=2)。

二维紧简单带边界黎曼流形，边界点间距离相同则由固定边界的微分同胚联系。通过散射关系与 Dirichlet-to-Neumann 数据恢复几何。§3 的方法背景，在闭曲面上没有这些边界数据。若仅说明 Pestov 恒等式，直接引上面 PSU §2 (1) 或 BLP (2.6) 更准确。

<a id="Psu2013"></a>

### Psu2013 · C · 简单曲面的张量层析

G. P. Paternain, M. Salo, G. Uhlmann, *Tensor tomography on surfaces*, Invent. Math. **193** (2013), no. 1, 229–247. [DOI](https://doi.org/10.1007/s00222-012-0432-1) · [作者版 Theorem 1.1，p. 2，及 §3](https://users.jyu.fi/~salomi/pub/tensor_inv2.pdf#page=2)。

简单二维流形上光滑对称张量若全部边界到边界积分为零，则为边界值为零的低阶张量的对称导数，零阶时恒零。方法用能量恒等式和纤维全纯技巧。与 §3 的频率分解相连，边界条件和数据都不在本文中。

<a id="BP"></a>

### BP · C · Transport twistor 的来源

J. Bohr, G. P. Paternain, *The Transport Oka-Grauert principle for simple surfaces*, J. Éc. polytech. Math. **10** (2023), 727–769. [DOI](https://doi.org/10.5802/jep.231) · [刊本 Theorems 1.3–1.4，pp. 730–731](https://jep.centre-mersenne.org/item/10.5802/jep.231.pdf#page=5)。

简单曲面的矩阵衰减项有全纯积分因子，相应 twistor 空间的全纯向量丛平凡。通过输运方程与圆盘丛的复结构对应。Han 的几何语言来源之一。闭曲面上所用的弱边界值定理见 BLP，不能用简单曲面的结论直接取代。

## 近期预印本与适用边界

<a id="RRHW"></a>

### RRHW · A · 闭非正曲率曲面的遍历性

F. Rodriguez Hertz, J. Rodriguez Hertz, W. Wu, *Ergodicity of the geodesic flow on nonpositively curved surfaces*, [arXiv:2610.27697v2，Theorem 1.1，p. 1，证明策略 pp. 2–5](https://arxiv.org/pdf/2610.27697v2#page=1), 24 Nov. 2026.

闭连通、负 Euler 特征、$C^{3+\mathrm{Lip}}$ 度量且 $K\le0$，Liouville 测地流遍历。对全程零曲率向量集示性函数作热正则化，结合角模递推和能量估计证明零测度，再用 Pesin。稿件 §7 的光滑情形满足正则性，方向双盖上同样适用，配 Han 可去掉候选测度的反向假设。**没有**要求无平坦条带，亦没有将单条零曲率测地线的周期性全部解决。作者在引言末提及未来处理无焦点，不作该文已证内容。建议写明预印本版本。

<a id="Lef"></a>

### Lef · C · 正则性前置工作

T. Lefeuvre, *On the singular set of the geodesic flow on nonpositively curved surfaces*, [arXiv:2610.16612v1，Theorem 1.2、Corollary 1.3，p. 2](https://arxiv.org/pdf/2610.16612v1#page=2), 12 Oct. 2026.

在闭连通定向、亏格至少 2 的非正曲率曲面，奇异集示性函数及更一般的流不变 $L^2$ 函数有各向异性 Sobolev 正则性 $H_x^{5/8-}H_\theta^{-13/16}$。以抛物传播估计、平均和角模递推为工具。该结论本身不等于示性函数为零。§7 的近期背景。

<a id="HWY"></a>

### HWY · D · 非紧有限面积的延伸

Y. M. He, F. Wang, F. Yang, *Liouville ergodicity for geodesic flows on complete noncompact surfaces of nonpositive curvature*, [arXiv:2612.22143v1，Theorem 1.1，pp. 1–2](https://arxiv.org/pdf/2612.22143v1#page=1), 14 Dec. 2026（PDF 内署 15 Dec.）。

完整假设为完备连通无边界 $C^2$ 曲面、有限正面积、$K\le0$ 且不恒零，$\log(1+\lvert K\rvert)$ 在距离不超过 1 时有统一 Hölder 界，且全程平坦向量集为 Liouville 零测度。经负曲率访问与稳定叶畸变估计得遍历性。本文只讨论闭曲面，且所需零测度在此处作为假设出现。无需引入 Introduction。
