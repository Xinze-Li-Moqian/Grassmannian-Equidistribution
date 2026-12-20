# 3　固定度量上的周期轨道、熵与逼近

[报告](../README.md) · [主题索引](../bibliography.md) · [拓扑型限制](05-currents.md) · [非一致双曲的边界](07-strips.md)

## 三种取样使同一条轨道进入不同的问题

令 $m_\gamma^+=\mathrm L_g(\gamma)^{-1}\int_\gamma\delta_{\dot\gamma}\,dt$，$P(T)$ 为长度不超过 $T$ 的有向本原闭轨集合。以闭负曲率曲面为例，比较

$$
 b_T=\frac{\sum_{P(T)}\mathrm L_g(\gamma)m_\gamma^+}
                {\sum_{P(T)}\mathrm L_g(\gamma)},\qquad
 q_T=\frac1{\#P(T)}\sum_{P(T)}m_\gamma^+,\qquad
 m_{\gamma_j}^+\quad(\gamma_j\text{ 自选}).
$$

前二者是全体截断，第三种可专门逼近某个指定的概率。若满足素轨道渐近 $N(T)\sim e^{hT}/(hT)$，$h>0$，则对每个 $0<a<1$，$N(aT)/N(T)\to0$。故平均长度除以 $T$ 趋 1，且 $\|b_T-q_T\|_{\rm TV}\to0$。这是由计数得到的**权重等价**，没有说两种有限和相同，也不适用于任意子族。下述 CKW 按自由同伦类取代表，有自己的分母和索引。本文 1.1 的前缀序列没有全体截断义务。

## 两个最直接的定量比较

<a id="Kat"></a>

### Kat · B · 熵分离的曲面下界

A. Katok, *Entropy and closed geodesics*, Ergodic Theory Dynam. Systems **2** (1982), nos. 3–4, 339–365. [DOI](https://doi.org/10.1017/S0143385700001656) · [作者所载刊本，Theorem B，p. 341，§3.1–3.3，p. 355](https://akatok.s3.amazonaws.com/pub/AKETDS1982.pdf#page=3)。部分电子记录误作 *geodesies*，原页题名为 *geodesics*。卷页采用刊方数据库及实际尾页，作者扫描首页栏作 339–367。

闭曲面 $\chi<0$，记 $H_g=\sqrt{-2\pi\chi(M)/\mathrm A_g}$。任意光滑度量有 $h_{\rm top}\ge H_g$，非常曲率时严格。对无焦点度量另有 $h_{\bar\mu_g}\le H_g$，等号仅常负曲率。通过等面积常曲率比较、长度增长和熵估计连接动力学与几何。§1.1 应优先引原文，不能单引它把第二个条件放宽为无共轭点。其 p. 341 §1.3 也核对了 Anosov 闭合的常用版本。

<a id="FM"></a>

### FM · B · 可检验投影的熵上界

A. Freire, R. Mañé, *On the entropy of the geodesic flow in manifolds without conjugate points*, Invent. Math. **69** (1982), no. 3, 375–392. [DOI](https://doi.org/10.1007/BF01389360) · [哥廷根数字馆刊本，Theorem I，p. 376，Theorem II，p. 378，Corollaries II.1–2，p. 379](https://gdz.p.sub.uni-goettingen.de/download/pdf/PPN356556735_0069/LOG_0041.pdf#page=6) · [馆藏索引](https://eudml.org/doc/142959)。

紧无共轭点流形，光滑度量足够。Theorem I 给拓扑熵等于万有盖体积增长率。更切题的是 II.1。用可测 Riccati 解、正 Lyapunov 指数、熵不等式和 Cauchy–Schwarz，任意流不变概率在**曲面**上满足

$$
 h_\rho^2\le -\int_{SM} K_g\circ\pi\,d\rho .
$$

取二维消除了高维 Ricci 的归一歧义。若 $\pi_\#\rho=d\mathrm A_g/\mathrm A_g$，Gauss–Bonnet 给右端 $H_g^2$。若有等号，II.1 还给支撑所见的点上曲率恒定。因面积投影具有全支撑，这里可推出全曲面常曲率。无需遍历、反向对称或绝对连续。

**本次推论，建议用于 §1.1。** 在 $\chi<0$ 无共轭点非常曲率时，所有面积投影概率的熵均严格小于 $h_{\rm top}$。因而 $\pi_\#\mu_{\rm MME}\ne d\mathrm A_g/\mathrm A_g$，更有 $\mu_{\rm MME}\ne\bar\mu_g$。常曲率时 II.2 及常曲率的拓扑熵公式给等号，再由最大熵测度唯一得相等。也可由 Anosov 流的熵公式得到常曲率等号。不可定向时上定向双盖，面积和 Euler 示性数同比例变化，流的有限等距覆盖不增加熵，或直接沿用曲面不等式。不能由这一比较推出 $\mathcal P_g$ 是单点。它只排除了某一个候选。

<a id="CKW0"></a>

### CKW0 · B · 不要求无焦点的相空间稠密性

V. Climenhaga, G. Knieper, K. War, *Uniqueness of the measure of maximal entropy for geodesic flows on certain manifolds without conjugate points*, Adv. Math. **376** (2021), 107452. [DOI](https://doi.org/10.1016/j.aim.2020.107452) · [v2，Theorem 1.1，p. 2](https://arxiv.org/pdf/1903.09831v2#page=2) · [Definition 2.27，(2.13)，pp. 12–13](https://arxiv.org/pdf/1903.09831v2#page=12)。

亏格至少二、光滑闭曲面、无共轭点。测地流有唯一、全支撑、Bernoulli 的最大熵测度。取长度至多 $T$ 的两两不同伦周期轨道的极大家族，**每条先按自己长度归一，再等权平均**，弱极限即该测度。尤其周期轨道在 $SM$ 稠密。论证以粗几何、适当尺度的 specification、非扩张部分的熵控制及边界测度构造取代全局双曲乘积。

§1.1 与 §5–7 最直接的固定度量基准。原文已经给出每个这类度量的稠密性，可替代 1.2 在该支的前半。由全支撑只能推出每个开集被访问，不能得到本稿规定的访问频率。其几乎处处扩张对象是最大熵测度，换成 Liouville 需另证。

<a id="CKW"></a>

### CKW · B · 计数与时间窗

V. Climenhaga, G. Knieper, K. War, *Closed geodesics on surfaces without conjugate points*, Commun. Contemp. Math. **24** (2022), no. 6, 2150067. [DOI](https://doi.org/10.1142/S021919972150067X) · [v2，Theorems 1.1–1.3，(1.1)–(1.2)，pp. 1–2](https://arxiv.org/pdf/2008.02249v2#page=1)。

同上曲面，长度至多 $t$ 的闭测地线所代表自由同伦类数 $\sim e^{ht}/(ht)$。对固定 $\epsilon>0$，在 $(t-\epsilon,t]$ 中任取极大的两两非自由同伦的闭测地线族 $C(t)$，

$$
 \frac1{\#C(t)}\sum_{c\in C(t)}\frac{\mathrm{Leb}_c}{t}
 \ \longrightarrow\ \mu_{\rm MME}.
$$

分母为共同的 $t$，质量处于 $1-\epsilon/t$ 与 1 之间。定理未要求每类唯一几何代表。Theorem 1.2 的一般流形情形还要求负曲率背景度量、交射线发散及最大熵测度唯一且几乎扩张，p. 2 解释为何曲面满足。方法把 Margulis 的流盒比较搬到无穷远边界，配合混合。§1.1 宜与上条并列或择一，标题里的 closed geodesics 不意味着统计平带中每一条不同的曲线。

## 历史基准与两个不同的动力学工具

<a id="Anosov"></a>

### Anosov · B · 不换系统的闭合

D. V. Anosov, *Geodesic flows on closed Riemannian manifolds of negative curvature*, Trudy Mat. Inst. Steklov. **90** (1967), 3–210. [Math-Net 原刊与译本](https://www.mathnet.ru/eng/tm2795)。

固定闭负曲率流形，长轨段的首末在相空间足够近，即有周期逼近，周期与原时长之差小。稳定和不稳定方向的收缩及局部乘积给跟踪。这里只使用常规长段表述。原书全文未取得，按 [Katok，§1.3，p. 341](https://akatok.s3.amazonaws.com/pub/AKETDS1982.pdf#page=3) 和 [Coudène–Schapira，§2](https://arxiv.org/pdf/0707.2515v1#page=2) 核验。§1.1 已有对照适当。和 1.2 相比，先验动力学强，初点可动，度量固定。若 $\bar\mu_g$ 遍历，闭合典型长回复段已给单轨逼近，无需统计所有轨道。

<a id="Margulis"></a>

### Margulis · B · 精确渐近的历史出处

G. A. Margulis, *Applications of ergodic theory to the investigation of manifolds of negative curvature*, Funktsional. Anal. i Prilozhen. **3** (1969), no. 4, 89–90, English transl. Funct. Anal. Appl. **3** (1969), no. 4, 335–336. [DOI](https://doi.org/10.1007/BF01076325) · [Math-Net](https://www.mathnet.ru/eng/faa2746) · [俄文原页，Theorems 3–5](https://www.mathnet.ru/links/3ef2f62354ca17aad8a8d9f1fc79d6fe/faa2746.pdf)。

紧负曲率情形。原短报 p. 89 Theorem 3 对变曲率用 $ce^{dR}/R$，Theorem 4 在常曲率 $-K^2$ 写出指数 $(n-1)K$ 和相应分母。p. 90 构造沿叶测度。精确 $e^{hR}/(hR)$ 的一般版本与混合流盒方法可核 [CKW §1.2，pp. 3–5](https://arxiv.org/pdf/2008.02249v2#page=3)，应避免将后来的精确常数表述硬标为短报 Theorem 3 原句。§1.1 用于区分计数和分布。

<a id="Bow"></a>

### Bow · B · 负曲率中的周期轨道分布

R. Bowen, *The equidistribution of closed geodesics*, Amer. J. Math. **94** (1972), no. 2, 413–423. [DOI](https://doi.org/10.2307/2374628) · [JSTOR](https://www.jstor.org/stable/2374628)。

**原文限制**　只取得目录及后续数学论文的直接回指。不可声称通读。闭负曲率情形的经典结论是按长度统计的周期轨道趋向熵最大分布。可独立核到 [CKW，pp. 3–5](https://arxiv.org/pdf/2008.02249v2#page=4) 特别指出此篇 Theorem 4.1 给的是 (1.4) 上下常数界 $N(t)\asymp e^{ht}/t$。[Sharp，Theorem 2.1](#Sharp) 明确将长度窗概率极限归到这一题名。[Parry–Pollicott，Corollary 9.4.1](#PPP)、[CKW0](#CKW0)、[Roblin](#Rob) 分别给可直接核实的精确版本。§1.1 可使用历史归属，避免把这里未经原页核定的定理号当作概率极限定理。

<a id="Bowp"></a>

### Bowp · B · 双曲流的相邻论文

R. Bowen, *Periodic orbits for hyperbolic flows*, Amer. J. Math. **94** (1972), no. 1, 1–30. [DOI](https://doi.org/10.2307/2373590)。

在闭负曲率这个足够的特例中，全体本原有向轨道按截止长度汇集 $dt$，除总长即本页 $b_T$，极限为唯一最大熵测度。双曲性提供 expansivity 与轨段拼接。**间接核验**据 [Erlandsson–Souto，p. 1，(1.1)–(1.2) 和书目 [6]](https://arxiv.org/pdf/2105.01320v1#page=1) 与 CKW §1.2。ES 引的是本篇。两篇 Bowen 不能混用页码或定理号。§1.1 可同时引 Bowen 与直接核过的后续定理，限定所需几何特例。

<a id="PP"></a>

### PP · C · 素轨道定理

W. Parry, M. Pollicott, *An analogue of the prime number theorem for closed orbits of Axiom A flows*, Ann. of Math. (2) **118** (1983), no. 3, 573–591. [DOI](https://doi.org/10.2307/2006982) · [刊方](https://annals.math.princeton.edu/1983/118-3/p07)。

只引拓扑弱混合、正熵的双曲基本集这一非格点情形。本原闭轨数的主项为 $e^{hT}/(hT)$。以符号编码、动力 zeta 函数和素数定理型论证给出。周期谱有共同格点时不能无条件用连续时间主项。核到原刊目录与 [CKW，p. 5](https://arxiv.org/pdf/2008.02249v2#page=5)，未取得原刊全文。正文可省，若强调计数则需将轨道数与相空间概率分成两句话。

<a id="Sig"></a>

### Sig · B · 选一条周期轨道

K. Sigmund, *On the space of invariant measures for hyperbolic flows*, Amer. J. Math. **94** (1972), no. 1, 31–37. [DOI](https://doi.org/10.2307/2373591) · [作者目录，第 6 项](https://homepage.univie.ac.at/karl.sigmund/publications.html)。

在紧传递双曲基本集的经典情形，周期轨道概率稠密于不变概率，全支撑遍历概率为剩余。用周期拼接逼近有限组合，再作 Baire 论证。§1.1 对应 1.4 的自然前例。原刊正文未取得，稠密性另由下条已读的直接证明支持，经典归属见其 p. 1 及 Bonahon [英译，Proposition 4.4](https://www.math.mcgill.ca/pprzytyc/ends.pdf#page=6)。这里的“泛型”指**给定流的不变概率空间**。不可写成泛型黎曼度量。

<a id="CSH"></a>

### CSH · B · 为什么凸包有时可去掉

Y. Coudène, B. Schapira, *Generic measures for hyperbolic flows on non-compact spaces*, Israel J. Math. **179** (2010), 157–172. [DOI](https://doi.org/10.1007/s11856-010-0076-z) · [v1，Corollary 2.3，Proposition 3.2，pp. 3–4](https://arxiv.org/pdf/0707.2515v1#page=3)。

在标准 Borel 的度量空间上，闭合引理让周期测度的凸包稠密。再有传递与局部乘积，可把有理权的多段长绕行连接并闭合，使**单个**周期概率逼近每个有限组合。特别适用于闭负曲率几何。§1.1 连接 1.1 和 1.4，§7.2 在商空间查验同样的拼接结论。更弱的非正曲率情形见[专题 7](07-strips.md)，不可把整个切丛当成有局部乘积的集合。

<a id="Kni"></a>

### Kni · B · 秩一非正曲率

G. Knieper, *The uniqueness of the measure of maximal entropy for geodesic flows on rank 1 manifolds*, Ann. of Math. (2) **148** (1998), no. 1, 291–314. [DOI](https://doi.org/10.2307/120995) · [刊方](https://annals.math.princeton.edu/articles/12990) · [MPI 原作摘要](https://www.mis.mpg.de/publications/preprint-repository/article/1997/issue-6)。

紧秩一非正曲率流形（有一条无非平凡平行法 Jacobi 场的测地线），最大熵测度唯一，高秩部分有较小的指数增长。以 Patterson–Sullivan 边界密度构造测度。核验到原作摘要及 [CKW，p. 6](https://arxiv.org/pdf/2008.02249v2#page=6)，未取得全文。§1.1 若讲从负曲率到无共轭点的推广，可择此作中间层。不能用其唯一性推出指定投影唯一，也没有从中引用精确素轨道渐近。

<a id="Rob"></a>

### Rob · B · 对全体本原轨道的直接可核版本

T. Roblin, *Ergodicité et équidistribution en courbure négative*, Mém. Soc. Math. Fr. (N.S.) **95** (2003), 1–96. [DOI](https://doi.org/10.24033/msmf.408) · [刊本 §5，pp. 67–72](https://www.numdam.org/item/10.24033/msmf.408.pdf#page=73)。

在该书的闭球紧 CAT$(-1)$ 空间、离散非初等群、非算术长度谱框架内，有限 BMS 测度给混合（Théorème 3.1，p. 46）。pp. 67–68 定义每一条本原闭轨上归一的 $D_g$。Théorème 5.1.1 得 $\delta T e^{-\delta T}\sum_{\ell(g)\le T}D_g$ 在紧支撑连续测试下收敛至归一 BMS。Théorème 5.2 在几何有限且 BMS 有限时用有界连续测试，Corollaire 5.3 给计数。方法由共形密度、混合与基本域比较导出。§1.1 如须为 Bowen 配一个有原页的概率极限，可选此条。闭负曲率取尺度后适用。在非紧空间，紧支撑测试不足以随意断言总质量收敛。

## 较远的比较，只在有具体作用时进正文

<a id="OP"></a>

### OP · D · Abel 覆盖中的局部混合

H. Oh, W. Pan, *Local mixing and invariant measures for horospherical subgroups on abelian covers*, Int. Math. Res. Not. IMRN **2019** (2019), no. 19, 6036–6088. [DOI](https://doi.org/10.1093/imrn/rnx292) · [v6，Theorems 1.5–1.6, 1.10–1.12，pp. 3–5](https://arxiv.org/pdf/1701.02772v6#page=3) · [版本说明](https://arxiv.org/abs/1701.02772) 记录 Proposition 3.10 陈述的小修正。

实秩一，$\Gamma_0$ Zariski 稠密凸余紧，正规子群商 $\mathbb Z^d$。框架流的 Haar 局部相关乘 $t^{d/2}e^{(D-\delta)t}$ 后有 Burger–Roblin 两侧测度的乘积极限，$D$ 是模型空间体积熵。Theorem 1.11 的闭底空间假设下，分类的是 horospherical 子群不变遍历 Radon 测度。1.12 对 BMS 零边界的紧区 $\Omega$ 统计本原轨道落入其中的长度比例及 holonomy。取类函数 1 且 $m^{\rm BMS}(\Omega)>0$，主阶为 $e^{\delta T}/T^{1+d/2}$，局部因子是 BMS 质量。技术为带扭曲的符号悬挂与 Ruelle 算子。和 §1.1 有计数上的联系，与 §4 的流不变、指定面积投影问题没有直接蕴含。正文建议省。

<a id="LP"></a>

### LP · D · 带尖点双曲流的速率

J. Li, W. Pan, *Exponential mixing of geodesic flows for geometrically finite hyperbolic manifolds with cusps*, Invent. Math. **231** (2023), no. 3, 931–1021. [DOI](https://doi.org/10.1007/s00222-022-01156-3) · [v2，Theorem 1.1，p. 1](https://arxiv.org/pdf/2009.12886v2#page=1)。

非初等、无挠、几何有限且有抛物元的实双曲等距群。对 $C^1$ 观测量，BMS 概率下的二点相关误差为 $O(e^{-\eta t}\|\phi\|_{C^1}\|\psi\|_{C^1})$。用带尖点的编码与 Dolgopyat 型谱估计，还得到预解式的无共振区。此为固定流、已指定概率的混合速率，不是 1.1 的闭轨序列构造。正文建议省。

<a id="DLVY"></a>

### DLVY · C · 三维保体积 Anosov 熵刚性

J. De Simoi, M. Leguil, K. Vinhage, Y. Yang, *Entropy rigidity for 3D conservative Anosov flows and dispersing billiards*, Geom. Funct. Anal. **30** (2020), no. 5, 1337–1369. [DOI](https://doi.org/10.1007/s00039-020-00547-z) · [v3，Theorems A, B, F，pp. 3–6](https://arxiv.org/pdf/2003.09345v3#page=3)。

紧连通三流形 $C^k$，整数 $k\ge5$，保光滑体积的 Anosov 流。体积达到拓扑熵当且仅当流以 $C^{k-\varepsilon}$ 正则性共轭到代数模型。用周期数据、同宿渐近与 Anosov 类。Theorem F 对满足文中 (5.1) 的有限视界光滑 Sinai 台球，在 MME 等于体积时，含同宿交的正则周期点的**双曲** Birkhoff 正规形线性。这里的高阶项消失与 §4 在**椭圆**点需要非零第一扭转是不同机制。对本文最相关的是 §1.1 的熵比较，曲面有更精确的 Katok–Freire–Mañé 组合，正文可省。

## 改变权重也能得到 Liouville 极限

<a id="PPP"></a>

### PPP · B · 两种计数归一与一种不同的权重

W. Parry, M. Pollicott, *Zeta functions and the periodic orbit structure of hyperbolic dynamics*, Astérisque **187–188** (1990). [出版方 SMF，列 DOI 10.24033/ast.28](https://smf.emath.fr/publications/zeta-functions-and-periodic-orbit-structure-hyperbolic-dynamics) · [Numdam 全书](https://www.numdam.org/item/AST_1990__187-188__1_0/) · [Theorem 9.3、Theorem 9.4、Corollary 9.4.1，pp. 145–147](https://numdam.org/item/AST_1990__187-188__1_0.pdf#page=150) · [pp. 176–181](https://numdam.org/item/AST_1990__187-188__1_0.pdf#page=181)、[Theorem 11.7，p. 187](https://numdam.org/item/AST_1990__187-188__1_0.pdf#page=192)。出版方和存档统计总页数不同，以上按页内印刷号。DOI 未在 Crossref 返回记录，优先用馆藏链接。

对本文所需的闭光滑负曲率曲面，测地流是拓扑弱混合的双曲流。9.3(a) 给素轨道渐近。9.4.1 **同时**给出全体本原轨道的 $b_T$ 和 $q_T$ 都趋向唯一熵最大概率。用符号悬挂、Ruelle 算子和动力 zeta 函数。p. 150 的 Notes 将相关先例指向 Bowen 的 *Periodic orbits for hyperbolic flows*，可查 p. 259 的 [14]。

对同一固定度量，另取不稳定方向的瞬时对数膨胀率与轨道权

$$
 \lambda^u(z)=\left.\frac{d}{dt}\right|_{t=0}
  \log\left|\det (D\varphi_t|_{E^u_z})\right|,\qquad
 W(\gamma)=\exp\left(-\int_\gamma\lambda^u\,dt\right).
$$

对固定 $\epsilon>0$，以 $T<\mathrm L_g(\gamma)\le T+\epsilon$ 的本原轨道为指标，11.7 给

$$
 \frac{\sum W(\gamma)m_\gamma^+}{\sum W(\gamma)}
   \longrightarrow\mu_{\rm SRB}=\bar\mu_g .
$$

p. 181 明确给出此处的 SRB 与 Liouville 同一。11.7 后的文字说明本章分裂正则性在负曲率曲面上的适用性。§1.1 很值得加这一句。**即使变负曲率，双曲理论也可产生 Liouville 极限**。区别在于额外的动力学权重。本文 1.1 可自行选择序列，每条贡献弧长，没有预设全体截断或上述 Jacobian 权重。

<a id="Sharp"></a>

### Sharp · C · 明确回引 Bowen 题名的资料

R. Sharp, *Equidistribution of Periodic Orbits*, Low-Dimensional Dynamics, SCMS, Fudan University, Oct. 2019, lecture notes, 13 pp. [作者本 Theorems 2.1–2.2，pp. 2–4](https://warwick.ac.uk/fac/sci/maths/people/staff/richard_sharp/p2/equidistribution-shanghai-oct2019.pdf#page=2)、[Theorem 3.1，p. 5 及其证明](https://warwick.ac.uk/fac/sci/maths/people/staff/richard_sharp/p2/equidistribution-shanghai-oct2019.pdf#page=5)。

Theorem 2.1 回引 [1] 即 *The equidistribution of closed geodesics*。对本文的拓扑混合负曲率例，按固定长度窗取本原轨，每条先归一再等权平均，极限为 MME。2.2 另给不稳定 Jacobian 的权重。3.1 以大偏差推一般 Hölder 势的窗内 Gibbs 分布。讲义补充间接核实 Bowen 的证据，原刊定理号仍不据此猜测。正文优先引 PPP 的原页。

<a id="ParS"></a>

### ParS · B · 加权闭轨的原始推广

W. Parry, *Equilibrium states and weighted uniform distribution of closed orbits*, in *Dynamical Systems*, Lecture Notes in Math. **1342**, Springer, Berlin, 1988, 617–625. [DOI](https://doi.org/10.1007/BFb0082850) · [Warwick 书目](https://wrap.warwick.ac.uk/id/eprint/24124/) · [Pollicott，Proposition 1，p. 221](https://gdz.p.sub.uni-goettingen.de/download/pdf/PPN266833020_0220/LOG_0018.pdf#page=4)。

章节未取得全文。只采用后文核实的拓扑弱混合双曲流、Hölder 势且压强非负的情形。用 zeta 函数和轨道权 $e^{\int_\gamma G}$ 得平衡态。几何势 $-\lambda^u$ 在本页的双曲情形压强为零。§1.1 可由 PPP 9.4.1、11.7 一并支持两种极限。

<a id="Polg"></a>

### Polg · B · 大偏差如何得到单轨逼近

M. Pollicott, *Large deviations, Gibbs measures and closed orbits for hyperbolic flows*, Math. Z. **220** (1995), 219–230. [DOI](https://doi.org/10.1007/BF02572611) · [刊本 Proposition 1、Theorem 1，pp. 219–222](https://gdz.p.sub.uni-goettingen.de/download/pdf/PPN266833020_0220/LOG_0018.pdf#page=2)。

固定长度窗、拓扑混合双曲基本集、Hölder 势 $G$ 这一适用情形。每轨的归一概率为 $\rho_\gamma$，权为 $e^{\int_\gamma G}$。其落入给定闭集的权重比例有大偏差上界，速率由该集合上 $P(G)-h_\rho-\int G\,d\rho$ 的下确界给出。唯一平衡态、熵上半连续使避开其任一邻域有正代价。取 $G=-\lambda^u$ 便能选出有向单条近 Liouville 的轨道。本文 1.4 对一般 $\mathcal O$ 并没有这样的指数估计。刊本 p. 221 在 Proposition 1 后的 Bowen 特例分母印成 $x+1$，正文不取该行作精确归一依据，直接用 Proposition 1 或 PPP。

<a id="PS"></a>

### PS · C · 收缩长度窗

M. Pollicott, R. Sharp, *On the Hannay–Ozorio de Almeida Sum Formula*, in *Dynamics, Games and Science II*, Springer Proc. Math., Springer, 2011, 575–590. [DOI](https://doi.org/10.1007/978-3-642-14788-3_41) · [作者本 (0.1)–(0.2)、Theorem 1.1，pp. 1–3](https://warwick.ac.uk/fac/sci/maths/people/staff/richard_sharp/p2/hannay26.pdf#page=1)。

紧负曲率曲面，Hölder 测试，可在文中控制的缩窗下用轨道积分乘 $W$，再除以窗宽趋向 SRB 即 Liouville 积分。用 Dolgopyat 谱估计。重要的归一化辨别是这里使用整轨积分并除以窗宽，上一页的 11.7 使用每轨概率并除以总权重。不是本文的取样法，不建议在引言追述速率或无条件缩窗。

## 非正曲率上能否把这种方法照搬

<a id="BCFT"></a>

### BCFT · B · 正则闭轨的权重极限

K. Burns, V. Climenhaga, T. Fisher, D. J. Thompson, *Unique equilibrium states for geodesic flows in nonpositive curvature*, Geom. Funct. Anal. **28** (2018), no. 5, 1209–1259. [DOI](https://doi.org/10.1007/s00039-018-0465-8) · [v3，Theorems A、C，pp. 2–3](https://arxiv.org/pdf/1703.10878v3#page=2)、[§2.3，(2.2)，pp. 6–7](https://arxiv.org/pdf/1703.10878v3#page=6)。

闭非正曲率秩一流形，Hölder 势或几何势的倍数，奇异集有严格压强间隙时，存在唯一全支撑双曲平衡态，由正则闭测地线的加权平均逼近。曲面取 $\phi^u=-\lambda^u$，对每一 $q<1$ 有此结论。固定 $\delta>0$，长度在 $(T-\delta,T]$ 中的正则闭轨按 $e^{q\int_\gamma\phi^u}$ 加权其**归一**概率。使用非一致 specification、轨段分解和压强间隙。§7.2 的固定子类。不能直接令 $q=1$。

<a id="BBFS"></a>

### BBFS · B · 临界势的多重平衡态

K. Burns, J. Buzzi, T. Fisher, N. Sawyer, *Phase transitions for the geodesic flow of a rank one surface with nonpositive curvature*, Dyn. Syst. **36** (2021), no. 3, 527–535. [DOI](https://doi.org/10.1080/14689367.2021.1933914) · [v1，Theorem 2.2，p. 4](https://arxiv.org/pdf/2101.01823v1#page=4)。

紧秩一非正曲率曲面，奇异集非空。在 $q=1$ 时，除支撑于奇异集者外唯一遍历平衡态为正则部分上重新归一的 Liouville 测度 $\mu_L$。证明涉及 Ruelle 不等式的等号判据和条件测度绝对连续性。§7 中这一 $\mu_L$ 的定义本身不含正则集满测度。势的符号按下一条 p. 2。

<a id="BC"></a>

### BC · B · 从单侧逼近临界势

K. Burns, D. Chen, *A remark on the phase transition for the geodesic flow of a rank one surface of nonpositive curvature*, Dyn. Syst. **39** (2024), no. 1, 1–4. [DOI](https://doi.org/10.1080/14689367.2023.2229752) · [v1，Theorem 1，p. 2](https://arxiv.org/pdf/2209.11323v1#page=2)。

在正则与奇异集都非空的上述曲面，$q\uparrow1$ 时 $\mu_q\to\mu_L$。由压强凸性、熵上半连续性及 $\int\phi^u\,d\mu_L<0$ 从众多临界平衡态中选出这个极限。这里的 $D.$ Chen 是 Dong Chen。

**对 §7 的推导。** 每个 $q<1$ 的 $\mu_q$ 遍历，是流不变概率凸集的极端点。若加权平均趋于 $\mu_q$，把各轨的权重放在“不变概率空间”上，任何子列极限之重心均为 $\mu_q$，故该极限只能是 $\delta_{\mu_q}$。否则以连续仿射测试分开两部分就会给出非平凡凸分解。于是可为每个 $q$ 选出一条正则有向闭轨概率逼近它。再取 $q\uparrow1$ 和对角列，得到 $\mu_L$。由 [RRHW](06-projection.md#RRHW) 正则集满测度，$\mu_L=\bar\mu_g$。无奇异向量时直接用 Anosov 理论。此为 §7.2 在光滑非正曲率情形的独立校验，有额外“选正则轨道”信息。更直接的整段证明仍是 GR 或[端点判据](../shortcut-orbits.md)，后二者还覆盖无焦点。没有在 §1.1 展开这三篇的必要。
