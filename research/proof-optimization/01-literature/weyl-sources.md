# 宽度、共形扰动和精确初值的原文复核

本轮对 [前次变分文献表](../../literature-review/references/02-variational.md)、[闭合文献表](../../literature-review/references/01-closing.md) 和 [固定共形类扰动](../../literature-review/references/04-homoclinics.md#BPgen) 追加原文复核。重点比较结果量词及可替换证明步骤。检索范围含数学期刊和作者网页、arXiv、DOI 元数据。以下列出本轮确实对照过的正文位置。预印本编号只对应所链接版本。A 代表证明输入或具体技术来源，B 代表直接比较，C 代表方法边界。D 类不推荐加入正文。

## 1. 直接相关的谱定理

**A · Liokumovich、Marques、Neves。** Y. Liokumovich, F. C. Marques, A. Neves, *Weyl law for the volume spectrum*, Ann. of Math. (2) **187** (2018), no. 3, 933–961. [DOI](https://doi.org/10.4007/annals.2018.187.3.7) · [刊本 §1.1，p. 934](https://annals.math.princeton.edu/wp-content/uploads/annals-v187-n3-p07-p.pdf#page=2)。

紧 $n+1$ 维黎曼流形，允许光滑边界，余维一体积谱 $\omega_p$ 除以 $p^{1/(n+1)}$ 趋于 $a(n)\operatorname{vol}(M)^{n/(n+1)}$。方法为欧氏域的体积比较、扫掠拼接和 Lusternik–Schnirelmann 型估计。本文仅用闭曲面两个固定度量处的正首项 $a(1)\sqrt{\mathrm A_g}$。不要求常数的具体值，不要求关于度量的一致余项。

**A · Chodosh、Mantoulidis。** O. Chodosh, C. Mantoulidis, *The p-widths of a surface*, Publ. Math. Inst. Hautes Études Sci. **137** (2023), 245–342. [DOI](https://doi.org/10.1007/s10240-023-00141-7) · [刊本 Theorem 1.2，p. 246](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=2) · [Definitions 2.1–2.3，Lemma 2.4，p. 252](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=8) · [Proposition 2.13，p. 256](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=12)。

每个闭黎曼曲面的第 $p$ 个模二宽度由有限条互异本原闭测地线的正整重长度之和实现。宽度随度量在 $C^0$ 拓扑连续。证明经相变正则化和极限结点分析，排除只得到平稳测地网的困难。定理没有泛型假设，也不要求全局定向。临界值模型只需给每个参数提供**某一种**表示，完全允许退化及分支切换。

**C · Dey。** A. Dey, *A comparison of the Almgren–Pitts and the Allen–Cahn min–max theory*, Geom. Funct. Anal. **32** (2022), 980–1040. [刊本](https://doi.org/10.1007/s00039-022-00610-x) · [预印本 p. 3 的维数约定和 Theorems 1.1–1.2，p. 4](https://arxiv.org/pdf/2004.05120#page=3)。

以双覆盖参数空间比较 Allen–Cahn 的相变宽度和 Almgren–Pitts 宽度，反向界与 Guaraco、Gaspar–Guaraco 的界合用，归一化后收敛到相同宽度。Dey 所查版本陈述前写 $n+1\ge3$。曲面情形直接引用 Chodosh–Mantoulidis Proposition 2.13 及其 Theorem 1.2，避免把高维叙述原样降到二维。相变能量提供实现技术，不增加最终黎曼长度的一阶角测试。

## 2. 泛型等分布与可允许扰动

**B · Li、Staffa。** X. Li, B. Staffa, *On the equidistribution of closed geodesics and geodesic nets*, Trans. Amer. Math. Soc. **376** (2023), no. 12, 8825–8855. [DOI](https://doi.org/10.1090/tran/9028) · [v3 Theorem 1.1，pp. 1–2](https://arxiv.org/pdf/2205.13694v3#page=1) · [Remark 1.6，p. 6](https://arxiv.org/pdf/2205.13694v3#page=6) · [Proposition 4.5，p. 20](https://arxiv.org/pdf/2205.13694v3#page=20)。

闭曲面上，所有光滑黎曼度量取 Baire 泛型，存在闭测地线列按弧长汇总后在底面等分布。证明沿可选多参数度量族使用宽度、微分与凸组合。Remark 1.6 明确讨论将 Irie 的接触方法改造成每个固定度量的共形扰动，并指出尚需处理因子仅依赖底点及从逐类结论取得全局 Baire 结论。这里的设想不能当作已证的固定类定理使用。本轮的度量开见证同时解决这两个量词问题。若主证明直接引用宽度定理，Li–Staffa 仍宜在引言和保轨扰动比较处出现。

**B · Liu、Liu。** H. Liu, L. Liu, *Equidistributed Closed Geodesics on Closed Finsler and Riemannian Surfaces*, [arXiv:2206.15152v3，2025 年 7 月 6 日修订](https://arxiv.org/abs/2206.15152) · [Theorems 1.1–1.4 及两页间的评述，pp. 3–4](https://arxiv.org/pdf/2206.15152v3#page=3)。未确认期刊定稿。

闭曲面，全体光滑黎曼度量泛型时，Theorem 1.4 的非退化轨道序列对底函数按长度等分布。Theorem 1.2 的轨道一维流以 $f\lambda_g$ 测试，$f$ 是底面函数。作者在 (1.2) 后提出对可逆 Finsler 可取任意偶的余球丛函数，对一般 Finsler 可去偶性。此项扩充没有赋给黎曼度量。论文以 ECH 谱、横截性、有限组合和序列化为工具。

**B · Irie。** K. Irie, *Equidistributed periodic orbits of $C^\infty$-generic three-dimensional Reeb flows*, J. Symplectic Geom. **19** (2021), no. 3, 531–566. [DOI](https://doi.org/10.4310/JSG.2021.v19.n3.a2) · [v2 Theorem 1.1、Corollary 1.4，pp. 2–3](https://arxiv.org/pdf/1812.01869v2#page=2)。

在固定余定向接触结构的闭三维接触流形上，取光滑定义接触形式的泛型，得到有向轨道积分汇总趋于归一接触体积。取 $\alpha=f\lambda$ 可测试任意相空间函数，关键在于允许任意相空间因子。若 $g_t=e^{2tf}g$，固定余球丛上的接触形式变为 $e^{t f\circ\pi}\lambda_g$。这个因子只来自底面。剩余集与较小的参数空间相交可能为空。

**C · Cristofaro-Gardiner、Hutchings、Ramos。** D. Cristofaro-Gardiner, M. Hutchings, V. G. B. Ramos, *The asymptotics of ECH capacities*, Invent. Math. **199** (2015), no. 1, 187–214. [DOI](https://doi.org/10.1007/s00222-014-0510-7) · [v4 Theorem 1.3，p. 6](https://arxiv.org/pdf/1210.2167v4#page=6)。

闭连通接触三流形，固定 $\Gamma$ 满足 $c_1(\xi)+2\mathrm{PD}(\Gamma)$ 为挠元，对于非零齐次类列且绝对次数 $I\to\infty$，$c_\sigma^2/I\to\int\lambda\wedge d\lambda$。余球丛的此体积为 $2\pi\mathrm A_g$。通过 ECH 谱的作用量实现与适当序列，这条体积律可替代曲面宽度输入，但另须处理非退化逼近与谱类选择，故暂仅保留为方法来源。

**C · Irie、Marques、Neves。** K. Irie, F. C. Marques, A. Neves, *Density of minimal hypersurfaces for generic metrics*, Ann. of Math. (2) **187** (2018), no. 3, 963–972. [DOI](https://doi.org/10.4007/annals.2018.187.3.8) · [刊本 Main Theorem，p. 963](https://annals.math.princeton.edu/wp-content/uploads/annals-v187-n3-p08-p.pdf#page=1)。

闭流形，环境维数 $3$ 至 $7$，光滑泛型度量下光滑闭嵌入极小超曲面之并稠密。局部增体积迫使宽度改变，再配合持续性取可数开集的交。只保证与每个开集相遇，不保证各处所占的归一化质量。

**B · Marques、Neves、Song。** F. C. Marques, A. Neves, A. Song, *Equidistribution of minimal hypersurfaces for generic metrics*, Invent. Math. **216** (2019), no. 2, 421–443. [DOI](https://doi.org/10.1007/s00222-018-00850-5) · [v2 Main Theorem，pp. 1–2，问题 p. 3](https://arxiv.org/pdf/1712.06238v2#page=1)。

环境维数 $d=3,\ldots,7$ 的闭流形，光滑泛型度量有光滑、嵌入、连通闭极小超曲面列。面积汇总后，底投影是归一体积，对对称二张量 $h$ 的切空间迹则给归一的 $(d-1)\operatorname{tr}_g(h)/d$ 积分。有限参数变分、梯度凸包和近似序列化提供技术参考。二维时形式上的切线迹 $h(v,v)$ 有下文的角模限制，且该原定理的维数范围不包括曲面。

**B · De Rosa、Halavati。** A. De Rosa, A. Halavati, *The anisotropic Weyl law and Grassmannian equidistribution*, [arXiv:2610.18599v2，2026 年 11 月 11 日修订](https://arxiv.org/abs/2610.18599) · [Theorems 1.2–1.4，p. 3](https://arxiv.org/pdf/2610.18599v2#page=3)。未确认期刊定稿。

Theorem 1.3 在固定光滑闭连通 $3\le d\le6$ 维黎曼流形上选择严格椭圆光滑各向异性 integrands $F_j\to1$，由各自的平稳超曲面按普通面积累积，对全部无向切超平面丛连续测试得到自然概率。这里每项泛函可不同。方向变量的直接变分给出完整测试空间。不能据此得到二维固定黎曼度量中每一项都为该度量测地线的序列。

## 3. 共形保轨和指定初值

**A · White。** B. White, *On the bumpy metrics theorem for minimal submanifolds*, Amer. J. Math. **139** (2017), no. 4, 1149–1155. [DOI](https://doi.org/10.1353/ajm.2017.0029) · [v1 Lemma 2.6，Step 1，pp. 3–4](https://arxiv.org/pdf/1503.01803v1#page=3)。

在极小子流形只有单片的区域，通过沿子流形消失到一阶、法向二阶导为正的因子，保持极小性并移动有限覆盖上的 Jacobi 零特征值。本轮仅引用其局部设计，曲面上单条闭轨道的所有遍历次数由 [Wronskian 正交证明](../04-independent-audit/weyl-review.md) 自行处理。无需从有限阶范畴论证外推 $C^\infty$ 结论。

**B · Bernard。** P. Bernard, *Non-degeneracy of closed orbits for generic potentials*, J. Éc. polytech. Math. **11** (2024), 363–393. [DOI](https://doi.org/10.5802/jep.255) · [刊本 Theorem 1，p. 365](https://jep.centre-mersenne.org/item/10.5802/jep.255.pdf#page=4)。

固定纤维 Hessian 正定的光滑 Hamiltonian，光滑势 $u$ 泛型时，零能级正则，全部周期轨道的受限线性返回无重特征值和单位根。取 $H=(|p|_{g_0}^2-1)/2$，限制到 $u<1/2$ 的开集。零能层与度量 $(1-2u)g_0$ 的单位余球相同，正的特征线重参数不改返回映射。$u\mapsto(1-2u)g_0$ 是到整个共形类的同胚。这提供每个固定光滑共形类中的 bumpy 性，但仍不产生周期方向稠密性。主线只需见证轨道的非退化，可省去这一整套外部理论。

**C · Lazrag、Rifford、Ruggiero。** A. Lazrag, L. Rifford, R. O. Ruggiero, *Franks’ lemma for $C^2$-Mañé perturbations of Riemannian metrics and applications to persistence*, J. Mod. Dyn. **10** (2016), 379–411. [刊本](https://doi.org/10.3934/jmd.2016.10.379) · [作者稿 Theorem 1.1](https://math.univ-cotedazur.fr/u/rifford/Papiers_en_ligne/LRR_DEF.pdf#page=5)。

紧光滑黎曼流形，维数至少二，在可单独扰动的测地弧小管上保持轨道，以光滑共形扰动控制其横截线性映射到邻近辛矩阵。定量控制是 $C^2$ 大小，参数为矩阵扰动量。该结论讨论既有轨道的线性化，无法以此直接把新周期轨道移到任意初态。本轮 [二参数控制](../03-alternative-proofs/weyl-closing.md) 的目标是移动端点，仅需法向一阶导。

**A · Rifford。** L. Rifford, *Closing geodesics in $C^1$ topology*, J. Differential Geom. **91** (2012), no. 3, 361–381. [DOI](https://doi.org/10.4310/JDG/1349292669) · [刊本 pp. 362–364，Theorem 3、Corollary 4、Conjecture](https://archive.ymsc.tsinghua.edu.cn/pacm_download/21/936-JDG-91-3-a1-rif.pdf#page=3)。

已核刊本。紧无边界流形、维数至少二、$C^k$ 度量 $k\ge3$ 或光滑输入。Theorem 3 以 $C^1$ 小的 $C^{k-1}$ 共形因子作扰动，光滑输入可取光滑因子，得到附近的单位初值周期。Corollary 4 用近恒等微分同胚移回指定初值，输出度量不再承诺共形。p. 364 的猜想要求光滑输入，使用 $C^2$ 小的光滑度量扰动实现指定初值。原稿 Theorem 1.2 为曲面给更强的光滑逼近。刊本 p. 363 推论前的坐标映射行含明显的点值笔误，使用时应直接写 $F(x)=\widetilde x$、$dF_xv=\widetilde v$，如原稿所做。

**B · Irie。** K. Irie, *Dense existence of periodic Reeb orbits and ECH spectral invariants*, J. Mod. Dyn. **9** (2015), 357–363. [DOI](https://doi.org/10.3934/jmd.2015.9.357) · [v2 Theorem 1.5、Remark 1.6，p. 2](https://arxiv.org/pdf/1508.07542v2#page=2)。另见 *Strong closing lemmas in Hamiltonian dynamics*, Proceedings of the ICM 2026, vol. 4, 179–198. [刊本 DOI](https://doi.org/10.1137/25M1805400) · [§3.3，Corollaries 3.7–3.8，pp. 4–5](https://arxiv.org/pdf/2512.05523v1#page=4)。

对每个闭黎曼曲面，在固定共形类中光滑泛型度量的闭测地线之并在底面稠密。强闭合版本给任意非零非负光滑 $h$，可沿 $e^{th}g$、$t\in[0,1]$ 找到一条遇到 $\operatorname{supp}h$ 的闭测地线。ICM 文中紧接两条推论明示只控制投影。本轮能够指定附近方向，且在某些情形能够精确指定射线。这里未证明限制为每条给定非负单参数路径仍能指定射线。

**B · Chen。** D. Chen, *On the $C^\infty$ closing lemma for Hamiltonian flows on symplectic 4-manifolds*, [arXiv:1904.09900v1，Theorems 1.1–1.3，p. 2](https://arxiv.org/pdf/1904.09900v1#page=2)，2019。未确认期刊定稿。

闭曲面的光滑 Finsler 度量可在同类作光滑小扰动闭合给定向量，可逆输入能保留可逆性。通过局部对偶透镜映射的实现改变返回映射。即便可逆，纤维范数的平方仍不必是二次型，故此结论没有覆盖固定黎曼共形类。

**原稿身份与范围。** [Yangyang Li 个人研究页的 December 2026 draft](https://yangyanglisite.com/research.html) 链接 [Xinze Li、Yangyang Li 的同题草稿，p. 2，Theorems 1.1、1.2](https://yangyanglisite.com/math_papers/CLGE.pdf#page=2)。其作者题名、量词与本项目基线对应，属于同一研究的公开版本。Theorem 1.2 允许 $g_j$ 取遍全体光滑度量，并明确要求 $(g_j)_x(v,v)=1$。不能将其计作独立的竞争文献、也不能据此证明每类内的版本。本轮检索没有找到比这里的固定共形类方向结论更早的相同定理。该观察限定于所查文本，不是优先权保证。

## 4. 能否从普通度量变分恢复全部角信息

**一阶的精确空间。** 对单位向量 $v$ 和对称二张量 $h$，长度导数的被积函数为 $\tfrac12h(v,v)$。选正交标架和 $v=(\cos\theta,\sin\theta)$，有

$$
h(v,v)=\tfrac12(h_{11}+h_{22})
  +\tfrac12(h_{11}-h_{22})\cos(2\theta)+h_{12}\sin(2\theta).
$$

故一般黎曼一阶变分只给 $0,\pm2$，共形一阶变分只给 $0$。这对移动临界曲线同样成立，因为一阶曲线项消失。归一化只增减一个底面常量。对长宽均一的平坦方环面，取归一面积与四个等权方向 $\pm e_1,\pm e_2$ 的乘积。它流不变、翻转不变、底投影为面积，对每一对称二张量的积分与 Liouville 概率相同，却对 $\cos4\theta$ 积分为一。以越来越细的横竖周期线网取有向或对称平均可得到该概率。由此连全部一阶张量矩、流不变性和周期凸闭包都不足以在任意固定度量恢复方向。

**冻结曲线时，高阶矩确实更强。** 若保持同一条曲线不变并令 $g_t=g+th$，长度密度的第 $k$ 阶导数为

$$
k!\binom{1/2}{k}\, h(v,v)^k\, ds_g .
$$

对所有 $h$ 作极化得到任意有限个二次测试的乘积。其生成的实代数在无向单位切线丛中包含常数、区分底点和不同无向切线。Stone–Weierstrass 给出偶连续函数中的一致稠密性。若有同一测度对所有这些冻结曲线的高阶导数数据，则偶方向信息可恢复。纯共形变化的冻结长度只产生底函数，任何阶数均如此。

**移动的临界值有响应项。** 以局部圆柱 $y\in(-a,a)$、$\theta\in\mathbb R/(2\pi\mathbb Z)$ 为例，取

$$
g_t=e^{2(cy^2/2+ty)}(dy^2+d\theta^2),\qquad c>0 .
$$

在外部用截断延拓到闭曲面即可。$y=-t/c$ 是闭测地线，长度 $2\pi e^{-t^2/(2c)}$，沿移动临界值的二阶导数在零处为 $-2\pi/c$。若保持 $y=0$ 不动，长度恒为 $2\pi$。此例在 $t=0$ 的轨道曲率为 $-c$，法 Jacobi 方程无非零周期解。故即使不退化且临界分支光滑，二阶谱导数也不能单独解释为冻结曲线上的四阶矩。对多个一阶积分取非线性组合只掌握积分的乘积，不能替换成同一点各函数乘积的积分。前述平坦方环面已给出区分两者的例子。

**后续研究边界。** 若尝试追踪许多宽度分支的高阶联合变分，至少还须控制临界分支切换、法 Jacobi 逆带来的响应项，并证明可在同一个极限测度上恢复乘积测试。当前端点 Weyl 律只提供函数值的首项。各向异性泛函、Finsler、一般接触因子都允许更丰富的方向变分，但需要另证其临界对象仍属于同一个黎曼测地流。本轮没有得出高阶方法普遍不可能的结论，仅否定了上述几种直接推理。

## 5. 发表定位

本轮贡献的可辩护表述，是在固定的每一个共形类内建立光滑泛型的**方向**等分布，并给出一个同时在环境空间和逐个共形类中为稠密 $G_\delta$ 的见证构造。位置部分与 Li–Staffa、Liu–Liu 的工作一致，固定类思路早已见于 Li–Staffa Remark 1.6。单测试程序节约的是多参数正则族和退化临界点分支选择，方向提升仍须独立的 Fourier 或积分几何机制。精确指定射线的共形版本应分为 [剩余射线和低复杂度曲面](../03-alternative-proofs/weyl-closing.md) 以及 [额外动力条件](../03-alternative-proofs/weyl-hyperbolic.md)，避免写成任意曲面、任意给定度量、任意射线的无条件结论。
