# 单测试函数到方向等分布

## 一、若只求短证，哪一个现成输入够用？

### Takeaway

最短路线是直接采用 Liu–Liu 给出的非退化底面序列。若希望完全依靠已刊论文，用 Li–Staffa 配合 bumpy 度量定理。两者均能同时给出定理 1.3 和定理 1.1 的有共轭点分支，后半段见第三节。

### Cited Findings

- [Hui Liu、Lei Liu，v3，2025-07-06](https://arxiv.org/abs/2206.15152v3)，[pp. 3–4，Theorems 1.2、1.4](https://arxiv.org/pdf/2206.15152v3#page=3)。p. 3 对曲面没有定向假设，明确说 1.1–1.2 适用于所有闭曲面。1.2 给有限正组合，1.4 给非退化闭测地线序列的长度加权底面极限。[p. 5](https://arxiv.org/pdf/2206.15152v3#page=5) 定义横截回归，[p. 10，(2.13) 前后](https://arxiv.org/pdf/2206.15152v3#page=10) 定义非退化为回归无特征值 1。Legendre 对应下接触平面给流方向商的代表，故与本稿一致。余球丛本身有接触定向。关于任意偶函数的讨论针对对称 Finsler 度量。
- [Li–Staffa，v3，Theorem 1.1，pp. 1–2](https://arxiv.org/pdf/2205.13694v3#page=1)，[刊本](https://doi.org/10.1090/tran/9028) 给闭曲面泛型底面等分布。其 [Proposition 6.1，pp. 33–34](https://arxiv.org/pdf/2205.13694v3#page=33) 用受扰动的多参数度量族上的几乎处处可微性。[Marques–Neves–Song，pp. 1–3、7，Main Theorem、Lemma 3](https://arxiv.org/pdf/1712.06238v2#page=2) 处理环境维数 3–7，允许对称二张量的切面迹测试。
- 经典 bumpy 引用为 [Anosov，Math. USSR-Izv. 21 (1983)，§2 Theorem 1，p. 4](https://doi.org/10.1070/IM1983v021n01ABEH001637)，见[本地原文核查](../../literature-review/references/04-homoclinics.md#AnosovB)。也可采用本次直接核对的 [Bernard，J. Éc. polytech. Math. 11 (2024)，Theorem 1，p. 364](https://www.numdam.org/item/10.5802/jep.255.pdf#page=4)，固定光滑凸 Hamiltonian，泛型光滑势下零能层的周期回归没有单位根。

### Inferences

直接引 Liu–Liu 1.4 即可。若想独立掌握重排细节，只引 1.2，取 $f=1$ 归一化，便得第三节所需的有限凸组合，参见 [§4.4，(4.9)，p. 26](https://arxiv.org/pdf/2206.15152v3#page=26)。对于要求集合中每条轨只需存在一个非退化标记周期的论证，有限组合按系数重复同一条轨即可。

若用 Bernard，任给 $g$，取 $H=(|p|_g^2-1)/2$ 和 $u<1/2$。$H+u=0$ 即 $(1-2u)g$ 的单位余球面，特征流只差正时间变换，截面回归相同。在任意度量邻域都可这样找到所有迭代非退化的度量。对每个 $n$，所有周期在 $[1/n,n]$ 内的回归均无 1 是开条件，因固定参考单位丛紧、有限时间的流及其导数连续，坏回归沿收敛子列仍坏。故所得全空间剩余集可与 Li–Staffa 剩余集相交。

### Gaps

Anosov 旧 MathNet PDF 此次重定向，页码据本地核查。Liu–Liu 按预印本陈述，未重审 ECH 及整套横截性证明。非退化不排除 $-1$，不可直接用于双倍周期。引文核对中没有发现限制底面定向的假设。

## 二、如何只从宽度实现、连续性及 Weyl 律得到同一度量上的单项不等式？

### Takeaway

仅在共形小段的两个端点使用 Weyl 律。对倾斜后的连续标量谱按首次到达水平作 Sard 型归纳，得到严格单项见证。把见证本身扰成非退化后再取 Baire 交集，可省去另一次泛型回归逼近。

### Cited Findings

- [Liokumovich–Marques–Neves，刊本 §1.1，p. 934](https://annals.math.princeton.edu/wp-content/uploads/annals-v187-n3-p07-p.pdf#page=2) 给 $\omega_p(g)/\sqrt p\to c\sqrt{A_g}$，$c>0$ 普适。[Chodosh–Mantoulidis，Theorem 1.2、Corollary 1.5，pp. 3–4](https://arxiv.org/pdf/2107.11684#page=3) 给每个宽度的正整数重数闭测地线实现及 $c=\sqrt\pi$。证明无需常数具体值。由同一 sweepout 中各条周链质量的共形比较，$|\log\omega_p(g_t)-\log\omega_p(g_s)|\le |t-s|\|f\|_\infty$，其中 $g_t=e^{2tf}g$。紧曲面上的等价度量保持平坦拓扑、无质量集中条件及 sweepout 类。
- 归纳原型见[仓库 Lean 探索存档](../../../archive/exports/rigidity-exploration-2026-12-19.zip) 内 formalization/Grassmannian/Analysis/Calculus/CriticalSelection 的 Secant.lean、Null.lean、Flat.lean。Paper/Theorem_1_3/Alternative/CriticalTestDensity.lean 中 theorem13_of_surface_widths 明列 min-max、实现和 Weyl 三个前提。标记轨保存见[备选 §4，preserve-period](../../alternative-rigidity/section4-alternative.tex)，另参见 [White，Lemma 2.6 Step 1，pp. 3–4](https://arxiv.org/pdf/1503.01803v1#page=3)。

### Inferences

**标量引理。** $w:[a,b]\to\mathbb R$ 连续，$w(b)>w(a)$，每个内点都有一个实现 $w(t)=F(t,x)$、$D_x F(t,x)=0$，来自可数多个开域上的光滑函数，$x\in\mathbb R^d$，维数可以随模型而变。则至少一个实现满足 $\partial_tF\ge0$。实现可预先限定于任意指定的临界点子集。

若全部时间偏导为负，对每个 $w(a)<y<w(b)$ 取首次到达时间 $t_y$，随 $y$ 严格递增。对任一模型，证明所有被选中水平的集合外测度为零。按空间维数归纳，局限于紧含在 $\partial_t F<0$ 区域中的可数小矩形，$d=0$ 时每块至多一个水平。若某阶纯空间导数非零，取最小阶 $k\ge2$，则某 $k-1$ 阶空间导数 $H$ 满足 $H=0$ 且 $H_{x_i}\ne0$。依多重指标及 $i$ 分组，在该零超曲面上消去 $x_i$，取可数个图。由于 $D_xF=0$，限制函数仍空间临界且时间偏导不变，归纳适用。对余下全平坦点，若 $y<z$ 且在同一矩形内，则
\[
0<z-y\le F(t_y,x_z)-F(t_y,x_y)\le C|x_z-x_y|^{d+1}.
\]
空间边长 $\delta$ 的网格只需 $O(\delta^{-d})$ 个小盒，水平像总外长度为 $O(\delta)$。可数并不可能覆盖开区间，证毕。不要求可测选择或临界点随 $t$ 连续。

**应用。** 对任意非空开集 $U$、光滑实函数 $f$、$\epsilon>0$，取 $g\in U$ 及 $[0,b]$ 使 $g_t\in U$。记 $\alpha_t=dA_{g_t}/A_{g_t}$。对充分大而固定的 $p$，
\[
 w(t)=\log(\omega_p(g_t)/\sqrt{A_{g_t}})+\epsilon t/2
\]
右端点高于左端点。每条实现闭轨切成正长度、短于注入半径的弧，顶点 $x$ 作独立变量，令 $L_i(t,x)$ 为第 $i$ 个闭折线各相邻顶点距离之和。端点对远离对角线与切割轨迹，距离由指数映射局部反函数光滑给出。分段数、重数、图册均可数。取
\[
 F(t,x)=\log\big(\sum_i m_iL_i(t,x)/\sqrt{A_{g_t}}\big)+\epsilon t/2.
\]
在真实闭轨对应的配置，空间导数因出入切向相同抵消。固定顶点对时间求导，弧内部变分项由测地性消失。写 $\ell_i=L_i(t,x)$、$a_i=\ell_i^{-1}\int_{\gamma_i}f\,ds_{g_t}$，则
\[
 \partial_t F=\sum_i\frac{m_i\ell_i}{\sum_jm_j\ell_j}a_i-\alpha_t(f)+\epsilon/2.
\]
引理给某个时间某个实现中至少一条轨 $a_i\ge\alpha_t(f)-\epsilon/2>\alpha_t(f)-\epsilon$。此处仅选一条，既没有对 Weyl 极限求导，也没有对宽度选择作可微性假设。

**在邻域内保留见证。** 将该度量记为 $h$，标记周期记为 $T$。用有限个嵌入紧弧覆盖轨迹，其中一弧在轨迹中有相对内点，避开端点并缩小坐标邻域，整条轨迹在此都落在同一条坐标轴上。故可取带截断的横向坐标 $a$，沿全轨为零且某段 $da\ne0$。自交和多次遍历均无碍。$h_s=e^{2sa^2}h$ 沿轨保持一阶喷射，故保持单位速参数、周期及轨道平均。面积平均连续，严格不等式对小 $s$ 保持。

沿轨 $K_s=K_h-sB$，$B=2|da|_h^2\ge0$ 在一段正。平行法向在 $2T$ 后回到自身。若 $2T$ 退化，存在非零 $2T$ 周期解 $j_s''+(K_h-sB)j_s=0$。不同例外参数对应的 $\sqrt B\,j_s$ 由交叉积分两两正交，且由 ODE 唯一性均非零。可分 $L^2[0,2T]$ 仅容可数个，故任意小扰动可同时保证 $2T$ 和 $T$ 非退化。这里直接排除 $2T$ 退化，逻辑方向是 $T$ 退化必导致 $2T$ 退化。

令 $U(f,\epsilon)$ 为存在满足上述严格不等式且 $T,2T$ 均非退化的标记轨之度量集。隐函数定理延拓横截固定点，附近周期 $T'$ 允许变化，二次回归随之连续，因此该集开而稠密。取 $C(M)$ 中一致稠密的可数光滑实函数族 $f_j$ 和
\[
 \mathcal R=\bigcap_{j,n\ge1}U(f_j,1/n).
\]
对每个固定 $g\in\mathcal R$，每个连续实函数 $f$ 和每个 $\epsilon>0$ 都有一条同一个 $g$ 的合格轨满足 $a_\gamma(f)>\alpha_g(f)-\epsilon$，由两次一致误差与 $1/n$ 相加即得。不同测试允许不同轨。若用第三节双盖法，只要求 $T$ 非退化即可。

### Gaps

上述 Sard 归纳与存档的连续谱论证实质相同，坐标化写法较短。存档 Segments.lean 采用端点协向量乘子，ScalarCriterion.lean 取严格见证集的内部，SingleTest.lean 另交 genericPeriodicApproximation。短弧距离模型、直接保留非退化见证的一次 Baire 交集及下文对称多项式是本文建议的纸面改写。没有重编译 Lean，也不把条件定理当作已形式化曲面宽度理论。

## 三、从固定度量的投影逼近到方向等分布，是否存在循环？

### Takeaway

用一个可容许极限的支撑找到稠密非退化回归，随后对任意可容许测度使用光滑刚性。获得唯一性以后再拼接轨道。全程不调用定理 1.1 的结论。

### Cited Findings

- [稿件定理陈述](../../../overleaf/sections/01-introduction/00-main-results.tex) 1.1 仅要求非平凡，1.4 才要求几何互异。[§3 支撑命题](../../../overleaf/sections/03-conjugate-points/00-opening.tex) 适用于每个可容许概率。[定向双盖和正频部分](../../../overleaf/sections/03-conjugate-points/30-fourier.tex) 与[备选 §4 光滑性、横截回归、单边延拓](../../alternative-rigidity/section4-alternative.tex) 是以下推导的稿内输入。

### Inferences

记 $\eta_\gamma=\nu_\gamma/\ell_\gamma$ 为对称切向概率，$D$ 为具有某个非退化正回归的向量集。反向的回归与原回归逆共轭，所以合格轨的对称提升均载于 $D$。在固定 $g$ 上，取这些概率的弱闭凸包 $Q$。由紧性 $\pi_\#Q$ 是紧凸集。若 $\alpha_g\notin\pi_\#Q$，严格分离给某连续实函数 $f$ 使 $\alpha_g(f)>\sup_\gamma a_\gamma(f)$，与第二节矛盾。若采用第一节任一现成输入，有限组合极限直接给同一结论。

取 $\rho\in Q$ 投影为 $\alpha_g$。流不变性与反向不变性在弱极限下保持，故 $\rho\in\mathcal P_g$。所有组合及其极限均载于闭集 $\overline D$，§3 给
\[
 \varnothing\ne\mathcal K_g\subseteq\operatorname{supp}\rho\subseteq\overline D
 \quad(g\in\mathcal C).
\]
对**任意** $\mu\in\mathcal P_g$，有向时按备选 §4 取 $u=\sum_{k\ge1}\mu_k$，在开不变集 $\mathcal K_g$ 上光滑且流不变。在每个非退化回归上 $d(u|_\Sigma)(D\Phi-I)=0$，流方向导数也为零。由稠密性 $du=0$，故在一小球上为常数。单边延拓应用于 $u-c$，再用零模得 $u=0$，即 $\mu$ 为 Liouville 概率。

**非定向时的缩写。** 等权提升 $\widehat\mu$ 到连通定向双盖，局部等距给 $\widehat{\mathcal K}=\Pi^{-1}\mathcal K_g$，上楼正频部分 $\widehat u$ 在此由同一光滑性引理光滑。两局部分支 $h_1,h_2$ 随换图只置换，故 $h_1+h_2$ 和 $h_1h_2$ 在楼下 $\mathcal K_g$ 全局光滑。流逐纤维双射且保持上楼函数，二者均流不变。楼下横截论证使二者在一均匀覆盖的连通小球上常值，故 $\widehat u$ 在任一提升球上只取同一个二次多项式的根。连续性给常值，单边延拓后推下即得结论。此法不需 $T$ 非退化推出 $2T$ 非退化，后者会被乘子 $-1$ 阻碍。备选 §4 原有的局部选支法也可用。

于是任何底面等分布序列的任一切向极限必为 Liouville，紧性给全列收敛，这就是 1.3 的推论。并且 $\rho$ 即 Liouville，所以从 $Q$ 中选有限凸组合趋近它，权重 $a_i$ 按 $r_i=\lfloor N a_i/\ell_i\rfloor$ 取重复次数，$N$ 足够大即可使实际长度权重的 $\ell^1$ 误差小于 $1/k$。预选各块 $B_k$，长度 $b_k>0$。阶段 $k$ 至少重复一整块 $B_k$，并重复至累计长度至少 $k b_{k+1}$。完整块端点由加权平均收敛，累计长度趋于无穷，因为固定闭曲面非平凡闭轨长度有正下界。阶段 $k\ge2$ 中最后一段不完整块对任意连续 $F$ 造成的额外误差不超过 $2\|F\|_\infty/(k-1)$，故任意前缀收敛。引 Liu–Liu 1.4 或 Li–Staffa 时直接用原序列即可省去拼块。

### Gaps

该证明允许重复，无法据此声称几何互异或单条轨等分布。若已独立证明 1.1，则全支撑直接给周期向量稠密，再加 bumpy 定理及固定度量刚性可推 1.3。现稿有共轭点一支由 1.3 推 1.1，倒用会循环。本文没有替代无共轭点分支。
