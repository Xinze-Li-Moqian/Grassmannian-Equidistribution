# 相交能量、有向选择与无共轭点的文献增补

本次独立复查范围为优化稿 §§4–6、投影刚性的正测度分支以及原稿 §§5–7。旧稿的完整索引另在 [currents 与计数](../../literature-review/references/05-currents.md)、[投影](../../literature-review/references/06-projection.md)、[无共轭与条带](../../literature-review/references/07-strips.md)。本页给新增项目和重新核查过的关键结论。分类 A 表示所列证明实际调用，B 为直接比较，C 为解释背景，D 仅为边界核对。定理号和页码按附链接版本。检索对否定性结论只提供范围有限的证据。

相应本次推导见[相交能量及定量估计](../03-alternative-proofs/currents-energy.md)、[固定度量和泛型选择](../03-alternative-proofs/currents-selection.md)、[独立审查](../04-independent-audit/currents-review.md)。

## 1　有向端点与个体逼近

**A　有向单条计数稠密。** F. Bonahon, *Geodesic currents on negatively curved groups*, in R. C. Alperin (ed.), *Arboreal Group Theory*, Math. Sci. Res. Inst. Publ. **19**, Springer, New York, 1991, 143–168. [刊方题录及摘要](https://doi.org/10.1007/978-1-4612-3142-4_5)　[作者目录第 36 项](https://dornsife.usc.edu/francis-bonahon/francis-bonahon-list-of-publications/)。该章全文未获，以下精确使用形式由 EPS 明述，另有 CS 可独立替代。

V. Erlandsson, H. Parlier, J. Souto, *Counting curves, and the stable length of currents*, J. Eur. Math. Soc. **22** (2020), no. 6, 1675–1702. [刊方](https://doi.org/10.4171/JEMS/953)　[§3.4，v1 pp. 14–15](https://arxiv.org/pdf/1612.05980v1#page=14)　[Theorem 1.5 的证明，p. 21](https://arxiv.org/pdf/1612.05980v1#page=21)。无挠 Gromov 双曲群的有序双边界上，正倍数的单个有向共轭类计数 current 稠密于所有不变正 Radon 测度。§3.4 把这个事实归于 Bonahon [4]，并说明幂的重数。Theorem 1.5 本身是稳定长度连续齐次延拓，勿把其编号写成稠密性定理。优化稿 Lemma lift 只需 §3.4。不把单条有向计数换成若干无向计数之和。曲面允许不可定向，甲板群仍无挠双曲，且边界是理想圆。

**A 的替代引证。** Y. Coudène, B. Schapira, *Generic measures for geodesic flows on nonpositively curved manifolds*, J. Éc. polytech. Math. **1** (2014), 387–408. [刊方](https://doi.org/10.5802/jep.14)　[刊本 Proposition 2.4，p. 392](https://www.numdam.org/item/10.5802/jep.14.pdf#page=7)。连通完备非正曲率流形，非游荡集 $\Omega$ 中不界定平坦条带者 $\Omega_{\rm NF}$ 相对开，且至少三条不同周期轨道不界定平坦条带，则这一集合上的单条周期概率在其不变概率中稠密。工具为闭合、局部乘积与连接。用于**辅助闭双曲度量**时，非游荡性由有限满支撑不变体积给出，严格负曲率排除平坦条带，非平凡类无穷多。任一有向 current 乘辅助弧长后给楼下有限不变正测度，归一、逼近、以端点映射推回、再乘总质量，即得 EPS 所述的曲面特例。此处没有把该命题直接用于一般无共轭点度量。

**B　平坦柱反例。** Y. Coudène, B. Schapira, *Counterexamples in non-positive curvature*, Discrete Contin. Dyn. Syst. **30** (2011), no. 4, 1095–1106. [刊方](https://www.aimsciences.org/article/doi/10.3934/dcds.2011.30.1095)　[Theorems 7–8，v1 pp. 6–8](https://arxiv.org/pdf/1004.5272v1#page=6)。嵌入平坦柱内纵线的有向周期概率不能由满支撑遍历概率逼近，p. 8 另指出内纵线概率的非平凡凸组合会脱离遍历概率的闭包。沿横向直线穿越柱的停留时间比例给定量阻碍。[审计 §6](../04-independent-audit/currents-review.md) 特取同一纵线的正、反两向，并另用子柱中最短环路给共形方向的一阶障碍。这些结论不涉及否定 Liouville 目标。

**B　负曲率下的长度微分。** A. Fathi, L. Flaminio, *Infinitesimal conjugacies and Weil-Petersson metric*, Ann. Inst. Fourier **43** (1993), no. 1, 279–299. [DOI](https://doi.org/10.5802/aif.1331)　[Theorems 1.2–1.5，pp. 281–283](https://www.numdam.org/article/AIF_1993__43_1_279_0.pdf#page=4)。严格负曲率下，沿 Morse 轨道等价和时间改变得到标记长度对度量参数的光滑依赖，第一导数由二次张量积分给出。对一般无共轭内点，不能未经证明假定固定 current 与度量求导相容。新推导 §9 的单侧导数分别为同端点 current 各提升的投影极小和极大值，明确了不可直接交换极限的原因。

**B　几何中已有条带假设。** D. Constantine, *Marked length spectrum rigidity in nonpositive curvature with singularities*, Indiana Univ. Math. J. **67** (2018), no. 6, 2337–2361. [DOI](https://doi.org/10.1512/IUMJ.2018.67.7545)　[Theorem 1，pp. 1–2](https://arxiv.org/pdf/1507.04970v1#page=1)　[§4，pp. 9–10](https://arxiv.org/pdf/1507.04970v1#page=9)。一侧无共轭点时，非唯一线形成的条带零体积是单列条件。该文比较两侧标记谱并讨论锥奇点。它支持 Crofton 归一化的比较，也提示不能把该零集条件默认为每个无共轭点度量的性质。

## 2　有界渐近的加强

**A　非周期端点下的渐近子列。** J. P. Schröder, *Minimal rays on closed surfaces*, Israel J. Math. **217** (2017), no. 1, 197–229. [期刊](https://doi.org/10.1007/s11856-017-1443-9)　[分篇稿 *Minimal rays on surfaces of genus greater than one – Part II*，v1，Main Theorem 1.3，p. 3](https://arxiv.org/pdf/1409.1813v1#page=3)　[Theorem 1.2，p. 2](https://arxiv.org/pdf/1409.1813v1#page=2)。定向闭高亏格曲面上任意 Finsler 范数，指向同一非甲板固定端点的两条最短射线，一条上趋于无穷的点到另一条延长线的辅助双曲距离沿某个子列趋零。该文使用极端最短线的排序及甲板复现。刊本页码和题名已由 Springer 核实，正文的编号只按可读分篇稿。合订稿所加的投影 $\omega$-极限含非空紧不变集条件在本案自动满足。此结果单独仍允许条带在子列上收窄。

本次将该子列与**反向同端点射线的统一 Lipschitz 估计**相接，得到有界渐近下非周期端点纤维单点，详见[选择证明 §10](../03-alternative-proofs/currents-selection.md)。估计用有限终点 Jacobi 场自证。故所有 current 无原子的有向不变概率均可由单条轨道逼近，特别包含每个这样的度量的 Liouville 概率。这一步没有假定奇异向量全周期。

**B　有界渐近及其边界。** W. Wu, *On ergodic properties of geodesic flows on uniform visibility manifolds without conjugate points*, [arXiv:2405.11635v2，定义所在 pp. 6–7](https://arxiv.org/pdf/2405.11635v2#page=6)，[§4，pp. 26–33](https://arxiv.org/pdf/2405.11635v2#page=26)。另见同一作者 *The ergodic theory of geodesic flows over certain manifolds without conjugate points*, Math. Res. Rep. **7** (2026), 81–93. [DOI](https://doi.org/10.5802/mrr.29)　[Theorem A，p. 84](https://mrr.centre-mersenne.org/item/10.5802/mrr.29.pdf#page=5)。长稿写明无焦点蕴含有界渐近，后者蕴含连续 Green 丛。稳定 Jacobi 场正向由其初值长度的统一倍数控制。长稿在 §4 也使用同一稳定叶中子列靠近可提升为正向靠近的事实。关于整个 Liouville 遍历性的结论另有奇异轨道条件，本文只使用稳定 Jacobi 场条件本身。

**A 的旧路线。** K. Gelfert, R. O. Ruggiero, *Geodesic Flows Modelled by Expansive Flows*, Proc. Edinb. Math. Soc. (2) **62** (2019), no. 1, 61–95. [DOI](https://doi.org/10.1017/S0013091518000160)　[分发稿 §§3–4，pp. 9–10](https://arxiv.org/pdf/1703.07455v2#page=9)　[Corollary 6.4，pp. 26–28](https://arxiv.org/pdf/1703.07455v2#page=26)。无焦点高亏格曲面非平凡极大平坦条带至多可数。单用此性质与有向端点提升即给原稿 §7.2。若改用 Schröder 加有界渐近，商流的时间平移、提升和唯一测度提升均无需再引。

**B　一般无共轭点情形。** E. F. Mamani, *Geodesic flows of compact higher genus surfaces without conjugate points have expansive factors*, Nonlinearity **37** (2024), no. 5, 055019. [DOI](https://doi.org/10.1088/1361-6544/ad371d)　[Theorem 6.1，p. 12](https://arxiv.org/pdf/2309.08091v2#page=12)　[Lemma 7.1 及后文，pp. 18–19](https://arxiv.org/pdf/2309.08091v2#page=18)。商流可拼接，周期可通过区间不动点提升。E. Mamani, R. Ruggiero, *Density of Expansivity for Geodesic Flows of Compact Higher Genus Surfaces without Conjugate Points*, Bull. Braz. Math. Soc. (N.S.) **56** (2025), no. 3, article 39. [DOI](https://doi.org/10.1007/s00574-025-00463-6)　[Corollary 7.2，p. 16](https://arxiv.org/pdf/2409.15768v1#page=16)。原流周期向量稠密。两项均未给出一般 Liouville 概率的唯一提升，亦未给出有向单条周期概率逼近全体偶概率。在使用商流替代有向 currents 时只可对具有唯一测度提升的目标直接回推。


## 3　相交能量和 Wasserstein 估计

检索分别以 geodesic currents, intersection form, negative definite, signed invariant measures, zero projection, angular distributions, self-intersection, Liouville, Fourier, negative Sobolev, Wasserstein on the circle 为关键词，也比较了通常的 pressure intersection。检到三条不同的已有脉络。

**B　短时相交核。** S. P. Lalley, *Statistical regularities of self-intersection counts for geodesics on negatively curved surfaces*, Duke Math. J. **163** (2014), no. 6, 1191–1261. [DOI](https://doi.org/10.1215/00127094-2649425)　[Definition 2.1、Lemma 2.2，pp. 1197–1198](https://www.stat.uchicago.edu/~lalley/Papers/duke.pdf#page=7)。紧负曲率曲面上的短时弧相交核给 U 统计量，常函数为相对 Liouville 概率积分算子的特征函数，局部雅可比为 $\lvert\sin\theta\rvert$。正文可在定义短弧核时引。该文自交无序，在其式 (10) 明列 $1/2$；本文数有序参数对，且以圆上角平均单独核定常数。那里所作谱分析没有给出本次对任意实符号流不变测度的纤维 Fourier 能量恒等式。

**B　相交计算面积。** M. Cossarini, S. Sabourau, *Minimal area of Finsler disks with minimizing geodesics*, J. Eur. Math. Soc. **26** (2024), no. 3, 985–1029. [DOI](https://doi.org/10.4171/JEMS/1339)　[刊本 Theorems 3.2、3.4，Corollary 3.5，p. 992，(3.4)–(3.6)](https://ems.press/content/serial-article-files/47252?nt=1#page=8)。对几乎没有困陷轨道的可逆 Finsler 曲面，以穿过该区域的有向测地线空间及辛测度计数。Holmes–Thompson 面积公式是对两条测地线的交点数积分乘 $1/(8\pi)$。该系数采用未除 $2\pi$ 的有向 Liouville 规范。本文每份横截测度再除 $2\pi$，故相同局部计算给 $8\pi/(2\pi)^2=2/\pi$ 乘面积。闭曲面上的全局空间不满足无困陷假设，本文在短段和万有覆盖上直接计算。

**B　纯角度核的严格负性。** G. Björck, *Distributions of positive mass, which maximize a certain generalized energy integral*, Ark. Mat. **3** (1956), 255–269. [DOI](https://doi.org/10.1007/BF02589412)　[Theorem 4、Lemma 1，pp. 258–259](https://archive.ymsc.tsinghua.edu.cn/pacm_download/116/6922-11512_2007_Article_BF02589412.pdf#page=4)。欧氏空间紧集上，$\lvert x-y\rvert^\lambda$、$0<\lambda<2$ 对非零、总质量零的实符号测度有严格负积分。方法是 Riesz 势。二倍角下
$$
 \lvert\sin(\theta-\phi)\rvert=\tfrac12\lvert e^{2i\theta}-e^{2i\phi}\rvert,
$$
故单个无向角圆上的负性是经典事实。原结论没有处理随基点变化、可能奇异的流不变测度及其交率。把角核在底点逐点成对积分需要有意义的乘积，不能直接处理任意共同奇异投影。

**B　单圆 Wasserstein 公式。** C. Graham, *Irregularity of Distribution in Wasserstein Distance*, J. Fourier Anal. Appl. **26** (2020), article 75. [刊方](https://doi.org/10.1007/s00041-020-09786-y)　[Proposition 2 (5)，预印本 p. 2，§2 证明](https://arxiv.org/pdf/1910.14181v1#page=2)。单位区间和周长 1 的圆上，任意概率到均匀分布的 $W_p$ 等于差值的齐次负阶 $W^{-1,p}$ 范数，$1\le p\le\infty$。对周长 $2\pi$，$W_2^2=\sum_{n\ne0}|\widehat m(n)|^2/n^2$，其中 $\widehat m(n)=\int e^{-in\theta}\,dm$。本次证明只需上界，可由零均值原函数的一维映射自证。与交叉能量的 $\sum|\widehat m(n)|^2/(n^2-1)$ 比较才给出 Sasaki $W_2$ 估计。平坦环面的等分网格说明通用常数最优。

**C　熵与自交。** T. Torkaman, *Entropy and self-intersection number of geodesic currents on compact hyperbolic surfaces*, [arXiv:2604.05174v1，Theorems 1.1–1.3，pp. 2–4](https://arxiv.org/pdf/2604.05174v1#page=2)，2026 年预印本。紧双曲曲面上，单位长度遍历 current 的测度熵由自交数、亏格和最短非平凡闭测地线长度（systole）控制。使用低自交闭曲线计数及典型长轨抽样。本文不预设遍历性，约束是底面投影，结论为相交式及极值判别。这项熵上界不给投影联合单射性。

**D　pressure intersection 的歧义。** M. Bridgeman, R. Canary, A. Sambarino, *An introduction to pressure metrics for higher Teichmüller spaces*, [§§2–3，作者讲义](https://arxiv.org/pdf/1507.03894#page=8)。比较变形的长度、熵与压力的 Hessian，可和双曲面 Teichmüller 空间上的几何交数相联系。所用正性不是本文所需的零投影仿射纤维上严格凹性。此项作为术语消歧，未据此引入任何数学依赖。

**评估。** 在所核查原文中，未见一般闭曲面上对流不变实符号测度的实际短弧交率等于全部偶 Fourier 模的带权平方差，也未见由此导出的联合单射性或以实际交率亏损为右端的最优 $W_2$ 界。宜把主张限于这些组合结论和奇异投影下的严格推导。避免将负型核、单圆输运或 Crofton 公式本身写成首次发现。


## 4　零投影实符号测度与正测度遍历分支

**A　严格单侧波前锥。** J. Bohr, T. Lefeuvre, G. P. Paternain, *Invariant distributions and the transport twistor space of closed surfaces*, J. Lond. Math. Soc. (2) **109** (2024), no. 5, e12894. [DOI](https://doi.org/10.1112/jlms.12894)　[刊本 Theorem 4.1、Corollaries 4.2–4.3，pp. 18–20](https://api.repository.cam.ac.uk/server/api/core/bitstreams/31b16d40-bdbf-4103-b8aa-21e3a35b67a3/content#page=18)　[预印本 v3](https://arxiv.org/pdf/2301.07391v3#page=16)。闭定向曲面、流不变分布、低两阶模光滑给所有模光滑及在共轭区域上的光滑性。对模从下方有界者，Corollary 4.3 式 (4.8) 的闭锥包含于 $\langle\xi,V\rangle>0$，紧性给正的分离角。这是比较一般坐标卷积与竖直 Abel 边界所需的严格锥。单凭形式上的正频没有此定量分离。

**B　均匀投影和有界变换。** X. Han, *Invariant measures with uniform projection on surfaces and billiards*, [arXiv:2611.18817v1，Theorem 1.1，p. 3，§2.3，pp. 14–17](https://arxiv.org/pdf/2611.18817v1#page=3)，2026 年预印本。连通完备定向有限面积黎曼曲面，若 Liouville 遍历，投影恰为归一面积的流不变概率是 Liouville 概率，结论不要求反向对称。正测度使单侧全纯函数具有正实部，Cayley 变换有界。任意相同投影的偶概率之差仅为实符号测度，不能未经证明作相同有界变换。另一方面本次零投影实符号测度结论需要偶性，不能由此恢复一般有向概率的奇模。

**A　正体积遍历分量。** Ya. B. Pesin, *Geodesic flows on closed Riemannian manifolds without focal points*, Math. USSR-Izv. **11** (1977), no. 6, 1195–1228. [DOI](https://doi.org/10.1070/IM1977v011n06ABEH001766)　[Part I，§1.6，Theorem 1.1，p. 1199](https://yakovpesin.com/papers/geodesic-flows.pdf#page=6)。第一部分为保等价于光滑体积的有限测度的一般流，正测度的非零横向 Lyapunov 指数集模零可分解为至多可数个正测度遍历块。这里采用去掉流方向后横向双曲的标准形式。没有调用 §9 将局部结论外推到整个 Liouville 概率的强断言。

**现代交叉核验。** F. Ledrappier, Y. Lima, O. Sarig, *Ergodic properties of equilibrium measures for smooth three dimensional flows*, Comment. Math. Helv. **91** (2016), 65–106. [DOI](https://doi.org/10.4171/CMH/378)　[刊本 Theorem 1.4，pp. 66–67](https://ems.press/content/serial-article-files/43404?nt=1#page=3)　[§8，几何势定义及适用域](https://ems.press/content/serial-article-files/43404?nt=1#page=36)。紧光滑三维无边界流形、处处非零 $C^{1+\epsilon}$ 流，几何势的平衡测度只有至多可数个正熵遍历分量。三维保体积测地流若有正 Liouville 熵，Oseledets 与 Ruelle 不等式给正测度横向双曲集。将 Liouville 限制到该集再归一化，Pesin 公式及 Ruelle 不等式给几何势的平衡测度。因几何势只在双曲集上定义，不能无条件把整个体积代入 §8。由正熵与遍历分解至少存在一个正测度遍历块。此核验比直接调用 Pesin 谱分解更重。

**B　一般无共轭情形不具无条件正熵输入。** A. Freire, R. Mañé, *On the entropy of the geodesic flow in manifolds without conjugate points*, Invent. Math. **69** (1982), no. 3, 375–392. [DOI](https://doi.org/10.1007/BF01389360)　[刊本 pp. 378–381，特别是 p. 381 §I 之前](https://gdz.p.sub.uni-goettingen.de/download/pdf/PPN356556735_0069/LOG_0041.pdf#page=8)。无共轭下得到 Riccati 熵公式和上界；Corollary II.3 的下界用严格负曲率。非平坦无共轭蕴含 Liouville 正熵在该文明确提出为猜想。A. J. García, G. Brandão Guglielmo, *A Metric Entropy Formula for Magnetic Flows without Conjugate Points*, [arXiv:2606.18434v2，pp. 3–4](https://arxiv.org/pdf/2606.18434v2#page=3)，2026 年预印本仍把一般情形列为开放，Theorem B 的正熵假定无焦点。此次后续检索未找到去掉附加条件的原文。正拓扑熵及某个正熵概率的存在不等价于给定光滑体积具有正熵。

**B　连续 Green 丛的可用输入。** K. Gelfert, R. O. Ruggiero, *Geodesic flows modeled by expansive flows: Compact surfaces without conjugate points and continuous Green bundles*, Ann. Inst. Fourier **73** (2023), no. 6, 2605–2649. [DOI](https://doi.org/10.5802/aif.3574)　[Theorem B(3)，pp. 2608–2609](https://aif.centre-mersenne.org/item/10.5802/aif.3574.pdf#page=5)　[§5，p. 2638](https://aif.centre-mersenne.org/item/10.5802/aif.3574.pdf#page=35)。高亏格闭无共轭点曲面且 Green 丛连续，横截集 $\mathcal R_1$ 开而稠密，后文归正 Liouville 熵于 G. Knieper, *Mannigfaltigkeiten ohne konjugierte Punkte*, Bonner Math. Schriften **168** (1986), Chapter IV。未取到该学位论文原页。亦可从 Theorem B(3) 直接推所需非零指数集有正测度。设 $u^u,u^s$ 为不稳定和稳定 Riccati 解，$u^u-u^s\ge0$ 且在 $\mathcal R_1$ 上严格，$u^u\circ R=-u^s$。故 $\int u^u\,d\lambda_g>0$。Birkhoff 给其时间均值为正的正测度集合，其不稳定法 Jacobi 解随时间按正指数增长，Oseledets 和保体积性给两横向指数异号，进而可用 Pesin。只需要 $\mathcal R_1$ 有正体积，并非每点都有非零指数。去掉连续性时，单靠相空间中某集合稠密不能推出正体积。

## 5　对应关系和引用建议

| 优化稿机制 | 建议正文保留 | 可留在审计说明 | 缺少的推论 |
|---|---|---|---|
| §4 实际交叉 | Lalley §2、Graham Proposition 2 | Björck Lemma 1、Cossarini–Sabourau 3.5 | 单圆极值不处理共同奇异投影 |
| §5 端点与长度 | Bonahon 的归一化、EPS §3.4、CS 2.4 | Fathi–Flaminio、Constantine | 全局导数不能由标记曲线稠密直接推出 |
| §6 反向变分和全体偶测度 | 上一行的有向稠密性 | 正向变分、单侧导数及误区 | 固定每个内点上任意偶目标的延拓 |
| 有界渐近 | Schröder 分篇稿 Main Theorem 1.3 | Wu、GR、Mamani | 无统一控制时仅有 $\liminf$ |
| 零投影有限测度的正体积判据 | BLP Cor. 4.3、Han、Pesin Part I | LLS、Freire–Mañé、GR 连续 Green | 一般无共轭度量未核有正 Liouville 熵 |

