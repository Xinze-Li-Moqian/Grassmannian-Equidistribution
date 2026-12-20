# 从曲面宽度到单个底面测试

## 结论和用途

令 \(M\) 为闭连通光滑曲面，允许不可定向。给定 \(f\in C^\infty(M,\mathbb R)\)、\(\varepsilon>0\) 和 \(C^\infty\) 度量空间的任意非空开集 \(\mathcal U\)，存在 \(h\in\mathcal U\) 和一条带正周期 \(T\) 的单位速闭 \(h\)-测地线 \(\gamma\) 满足
\[
 B_h(f):=\frac{1}{\mathrm A_h}\int_M f\,d\mathrm A_h
 <\frac1T\int_0^T f(\gamma(s))\,ds+\varepsilon .
 \tag{1}
\]
这里 \(d\mathrm A_h\) 表示面积密度，\(\mathrm A_h=\int_M d\mathrm A_h\)。可以要求 \(\gamma\) 为本原曲线。允许依赖 \(f,\varepsilon,\mathcal U\) 选择 \(h,\gamma\)。初始轨道无需非退化。常数 \(f\) 也包括在内。

这恰是 `theorem13_of_dense_tests` 的前提。下文先给出一个直接证明。证明从曲面宽度的两个既有定理出发，用一条**固定的光滑共形路径**得到 `ScalarTestPath`。之后说明若只采用 Li–Staffa 原文，能从哪些较早命题取得此结论，以及原文需谨慎处理的步骤。本笔记不依赖本项目论文的 Theorem 1.1、1.2、1.3。

## 1. 直接证明所用的文献输入

* O. Chodosh 与 C. Mantoulidis，[The p-widths of a surface，Publ. Math. IHÉS 137 (2023)，Theorem 1.2，刊本第 246 页，PDF 第 2 页](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=2)。对任意闭黎曼二流形、任意整数 \(p\ge1\)，存在有限条本原闭测地线 \(\gamma_i\) 及正整数 \(m_i\)，使
\[
 \omega_p(M,h)=\sum_{i=1}^r m_i\,\ell_h(\gamma_i).
 \tag{2}
\]
原文甚至允许取几何互异的本原曲线。自交不妨碍按弧长积分。该定理给出曲线，而一般平稳测地线网在一个平衡顶点处未必能拼成光滑的周期轨道。
* Y. Liokumovich、F. C. Marques 与 A. Neves，[Weyl law for the volume spectrum，Ann. of Math. 187 (2018)，§1.1，刊本第 934 页，PDF 第 2 页](https://annals.math.princeton.edu/wp-content/uploads/annals-v187-n3-p07-p.pdf#page=2)。令其环境维数 \(n+1=2\)，得到
\[
 \lim_{p\to\infty}\frac{\omega_p(M,h)}{\sqrt{p\,\mathrm A_h}}=a(1)>0 .
 \tag{3}
\]
[Chodosh–Mantoulidis 式 (1.1) 与 Corollary 1.5，刊本第 248 页](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=4) 明确使用相同的宽度约定，且算出 \(a(1)=\sqrt\pi\)。本证明只需常数与度量无关且严格为正。

两项定理均不要求底面可定向。宽度使用 \(\mathbb Z_2\) 系数。[Chodosh–Mantoulidis 第 252 页 Definitions 2.1–2.3](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=8) 的定义给出下文的度量比较，其[第 296 页](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=52) 也明确讨论不可定向曲面。

## 2. 一维参数的临界值引理

以下论证为本次审查给出的独立推导。使用 Sard 定理证明中的分层和 Taylor 估计方法。这里只主张给出自足的证明，未进行关于结果首创性的判断。

**引理。** 设 \(I\subset\mathbb R\) 为开区间，\(U\subset I\times\mathbb R^d\) 为开集，\(F:U\to\mathbb R\) 光滑，\(w:I\to\mathbb R\) 局部 Lipschitz。对几乎处处的 \(t\in I\)，若 \((t,x)\in U\) 且
\[
 F(t,x)=w(t),\qquad D_xF(t,x)=0,
\]
则
\[
 w'(t)=\partial_tF(t,x).
 \tag{4}
\]
零测例外集可对所有满足条件的 \(x\) 统一选取，因而也可同时处理可数多个 \(F\)，其定义域和有限维数允许不同。局部坐标给出第二可数有限维流形版。无需假设存在临界点的连续选择。

**证明。** \(w\) 几乎处处可微。只考虑可微的时刻，证明满足上述临界等式而斜率不合的点集在时间轴上的投影外测度为零。对 \(d\) 归纳。\(d=0\) 时，函数 \(F-w\) 的该类零点导数非零，每一个都是孤立点，故至多可数。

先考虑某个纯空间方向的高阶偏导数非零之处。在这样的临界点，令 \(k\ge2\) 是存在非零空间偏导数的最小阶数。按 \(k\)、多重指标 \(\alpha\) 及坐标 \(j\) 分层，使
\[
 |\alpha|=k-1,\qquad
 \partial_x^\alpha F=0,\qquad
 \partial_{x_j}\partial_x^\alpha F\ne0.
\]
固定这一层，隐函数定理将其局部包含在图 \(x_j=\varphi(t,x')\) 内。对其余 \(d-1\) 个空间变量令 \(G(t,x')=F(t,x',\varphi(t,x'))\)，这里已把第 \(j\) 坐标移到最后。在该层的原临界点上有 \(D_{x'}G=0\) 和 \(\partial_tG=\partial_tF\)。归纳假设适用。每一层可用可数张这样的图覆盖，所有层仍可数。此步只对同一层中使 \(\partial_x^\alpha F=0\) 的点降维。

余下临界点的所有正阶纯空间偏导数均为零。取整数 \(k>d\)。对坏点先用可数个有理数 \(a>0\) 分组，使
\(\lvert w'(t)-\partial_tF(t,x)\rvert\ge3a\)。
可微性又允许按正整数 \(m\) 分组，使每个组中每个点均满足
\[
 |w(s)-w(t)-w'(t)(s-t)|\le a|s-t|
 \quad (s\in I,\ |s-t|<1/m).
\]
用可数多个相对紧的小矩形盒覆盖 \(U\)，要求每个盒的时间跨度小于 \(1/m\)，\(\partial_tF\) 的振幅至多 \(a\)，空间 \(k\) 阶导数有界。固定一个盒和一组。任取其中两个坏点 \((t,x),(s,y)\)，用
\[
 w(s)-w(t)=F(s,y)-F(t,y)+F(t,y)-F(t,x)
\]
先对时间变量作一次估计，再对空间变量在 \(x\) 处作 Taylor 展开。得到
\[
 3a|s-t|\le 2a|s-t|+C|x-y|^k .
\]
因此同一边长 \(r\) 的空间小立方体内所有此类点的时间坐标落在长度 \(O(r^k)\) 的区间中。覆盖盒的空间投影只需 \(O(r^{-d})\) 个立方体，总长度 \(O(r^{k-d})\to0\)。取可数并即证。这里用外测度，无需预设存在可测的临界点选择。\(\square\)

**为何限定几乎处处。** 即使 \(w\) 处处可微，也可能在一个孤立时刻碰到斜率不同的临界值。例如 \(F(t,x)=t+x^2\)、\(w(t)=0\)，在 \(t=x=0\) 有 \(w'=0\)、\(\partial_tF=1\)。加入恒零的另一张临界值图后，每个时间都有实现者，这一例外时刻仍存在。主证明只需要绝对连续函数的几乎处处导数。

## 3. 以有限维光滑函数表示实现者

任取 \(g\in\mathcal U\)。沿
\[
 h_t=e^{2tf}g
\]
取 \(\delta>0\)，使 \(0\le t\le\delta\) 时 \(h_t\in\mathcal U\)。路径可平滑延至两端外侧。以 \(z\in S^gM\) 和径向映射 \(r_t(x,v)=(x,e^{-tf(x)}v)\) 表示 \(h_t\) 的单位初态。对 \(T>0\) 令
\[
 c_{t,z,T}(u)=\pi\bigl(\varphi^{h_t}_{uT}(r_t z)\bigr),\qquad 0\le u\le 1 .
\]
该族光滑，每条曲线在 \(h_t\) 下速度恒为 \(T\)，长度是 \(T\)。若某点满足 \(\varphi_T^{h_t}(r_t z)=r_t z=(x,v)\)，则两端为 \(x\)，两端单位速度均为 \(v\)。

在这两端共同所属的一张底面图 \(\kappa\) 中，写
\[
 b(t,z,T)=\kappa(c_{t,z,T}(1))-\kappa(c_{t,z,T}(0)),\qquad
 H(t,z,T,\lambda)=T-\lambda(b(t,z,T)),
\]
其中 \(\lambda\in(\mathbb R^2)^*\) 是独立变量。这里只需在两个端点都属于图的开集上定义 \(H\)，弧段内部可以离开图。在给定闭合标记处选
\(\lambda=(d\kappa^{-1}_{\kappa(x)})^*v^{\flat_{h_t}}\)。

对任意平滑变分，记变分向量场为 \(V\)，参数 \(t\) 的变分为 \(\dot t\)。弧长第一变分由沿固定曲线的度量变化项和曲线变化项构成。前者的被积项为
\(\tfrac12(2f h_t)(\dot c,\dot c)\dot t/|\dot c|_{h_t}=f(c)T\dot t\)，这里 \(\dot c=\partial_uc\)。后者由测地线方程分部积分只剩端点项。因此在该闭合标记处
\[
 dT=\left(\int_0^T f(c_{t,z,T}(s/T))\,ds\right)dt
       +h_t(v,V(1)-V(0))
     =\left(\int_{\gamma}f\,ds_{h_t}\right)dt+\lambda(db).
\]
因 \(b=0\)，对 \(\lambda\) 微分带来的项消失。于是
\[
 H=T,\qquad dH=\left(\int_{\gamma}f\,ds_{h_t}\right)dt.
 \tag{5}
\]
特别地，对 \(z,T,\lambda\) 的导数全为零。这个构造只需从每条闭合轨道得到一个临界点，其他临界点是否也给出闭合轨道不影响论证。

对式 (2) 的一组实现曲线，取 \(F=\sum_i m_iH_i\)。各项有独立的空间变量，只共享 \(t\)。曲线条数、整重数、端点图和单位切丛的局部图均可数取值。因此一族可数的有限维光滑函数已经覆盖所有需要的实现者。维数无须随 \(p\) 一致有界。亦可把每条曲线细分成短的唯一极小段，以闭合多边形长度为函数，顶点方向的导数由相邻段的单位切向量相消，得到同一结论。

## 4. 宽度导数、归一化与轨道选择

记 \(w_p(t)=\omega_p(M,h_t)\)，\(A(t)=\mathrm A_{h_t}\)。因
\[
 e^{-2\|f\|_\infty|t-s|}h_s\le h_t\le
 e^{2\|f\|_\infty|t-s|}h_s ,
\]
每个一维链的质量在两度量间相差的倍数介于 \(e^{-\|f\|_\infty|t-s|}\) 与 \(e^{\|f\|_\infty|t-s|}\) 之间。等价度量给出相同的平坦拓扑和无质量集中条件。对同一族 sweepouts 取上确界再取下确界，得到
\[
 |\log w_p(t)-\log w_p(s)|\le\|f\|_\infty |t-s| .
\]
故 \(w_p\) 在紧参数区间上 Lipschitz。对 \(w_p\) 使用式 (4)、(5) 及曲面宽度实现定理。对几乎处处的 \(t\)，有
\[
 w_p'(t)=\sum_i m_i\int_{\gamma_i} f\,ds_{h_t},
 \qquad w_p(t)=\sum_i m_iT_i .
\]
又因为曲面面积密度按 \(e^{2tf}\) 变化，
\(\tfrac12(\log A)'(t)=B_{h_t}(f)\)。
于是
\[
 \begin{split}
 W_p(t)&=\log\frac{w_p(t)}{\sqrt{pA(t)}},\\
 W_p'(t)&=
 \sum_i\frac{m_iT_i}{\sum_jm_jT_j}
       \left(\frac1{T_i}\int_{\gamma_i}f\,ds_{h_t}\right)
       -B_{h_t}(f).
 \end{split}
 \tag{6}
\]
式中每个权重为正且总和为 1。取平均值最大的曲线，即得
\[
 W_p'(t)\le \frac1{T_i}\int_{\gamma_i} f\,ds_{h_t}-B_{h_t}(f).
 \tag{7}
\]
若 \(f\) 恒定，右边和左边均为零。取 \(p=n+1\) 便直接满足 `ScalarTestPath` 中关于导数的要求，误差可取零，因而对给定任意正误差均成立。

\(W_p\) 是 Lipschitz 函数。式 (3) 只需用在两个端点，给出 \(W_p(\delta)-W_p(0)\to0\)。若在几乎处处有 \(W_p'(t)\le-\varepsilon\)，则端点差至多为 \(-\varepsilon\delta\)。故对充分大的 \(p\)，满足 \(W_p'(t)>-\varepsilon\) 的点集有正测度。选取其中还满足式 (7) 的一点，得式 (1)。无须把极限移进导数，也无需证明宽度实现者随参数连续。\(\square\)

**与 Lean 的对应。** `SingleTestDensity.lean` 的 `ScalarTestPath` 用 \(n\in\mathbb N\) 编号。取 \(\tau(t)=h_t\)，\(W(n,t)=W_{n+1}(t)\)，对路径区间之外可任意延拓。`dense_testAbove_of_spectral` 和 `theorem13_of_scalar_path` 处理后续积分、开性、残余性与刚性。纸面直接证明中的两个宽度定理承担实质外部输入。不能仅凭项目的条件入口通过编译就把它们记作已形式化。

## 5. 若仅引用 Li–Staffa，可从何处开始

以下页码均对应 [Li–Staffa，arXiv:2205.13694v3](https://arxiv.org/pdf/2205.13694v3)。可选的三个起点按使用原文结论的强弱排列。

### 5.1 Proposition 6.1 加 Weyl 律

[第 33 页 Proposition 6.1](https://arxiv.org/pdf/2205.13694v3#page=33) 给出 \(N\) 参数嵌入经微扰后，几乎处处有对每个 \(p\) 的曲面宽度导数式。它只需要 [第 18–20 页 Proposition 4.1 的论证](https://arxiv.org/pdf/2205.13694v3#page=18) 和曲面特有的配对及实现结论。该命题的编号在 §5 之后，逻辑上在由宽度导数取得等分布之前。

取 \(N=1\)，先选 \(q\ge4\) 足够大，使原度量附近指定的一个 \(C^q\) 球与光滑度量空间的交包含于 \(\mathcal U\)。将闭参数区间取在稍大开区间内部。非零 \(f\) 时共形路径是嵌入，零函数可由任一闭测地线直接处理。原命题允许选一条任意接近的路径 \(k_t\) 取值于 \(C^q\) 度量空间。参数重标度后可使
\[
 \|\dot k_t-2f k_t\|_{\mathrm{op},k_t}\le\rho
\]
在整个闭参数区间成立。这里用到了原文的参数 \(C^\infty\) 逼近，实际只需在紧区间上 \(C^1\) 逼近。取 \(k_t\) 的 \(C^q\) 值始终严格位于上述球内。

对 \(k_t\) 用相同的 \(W_p\)。在原命题提供的点，每条曲线的误差至多为 \(\rho T_i/2\)，因此 \((\log w_p)'\) 与平均值凸组合之差至多为 \(\rho/2\)。另一方面
\[
 \frac{d}{dt}\left(\frac12\log A(t)\right)
   =\frac{1}{4A(t)}\int_M \operatorname{tr}_{k_t}\dot k_t\,d\mathrm A_{k_t}
\]
与 \(B_{k_t}(f)\) 之差至多 \(\rho/2\)。式 (7) 的右边只需加 \(\rho\)。宽度的度量比较还说明 Weyl 律可由光滑度量经一致逼近推广到正定 \(C^q\) 度量。先固定光滑逼近，按度量比较夹住任意 \(p\) 的归一化宽度，再依次令 \(p\to\infty\)、逼近误差趋零。取 \(\rho<\varepsilon/4\)，并选 \(p,t\) 使 \(W_p'(t)>-\varepsilon/4\)，即在某个 \(C^q\) 度量下得到严格余量至少 \(\varepsilon/2\) 的单条闭测地线。

**从有限阶度量到光滑度量还差一步。** 原命题所写的 \(C^\infty\) 扰动指参数正则性，值域仍为 \(\mathcal M^q\)。可取本原曲线，重复走行不改变单条曲线的平均。选避开自交的一小段，用 \(C^q\) 坐标把该段直化，取非负截断乘法向坐标平方为 \(\phi\)，在曲线上 \(\phi=d\phi=0\)。度量 \(e^{-2s\phi}k_t\) 保留这条带参数曲线。沿原曲线的高斯曲率变为 \(K+s\Delta\phi\)，此处 \(\Delta=\operatorname{div}\nabla\)，\(\Delta\phi\ge0\) 且在一段上严格为正。此计算只用二阶导数，直化图可由 \(C^q\) 的正则测地线局部图得到。

沿区间取平行法向标架，闭合 Jacobi 边界条件在双侧轨道上为周期条件，单侧轨道上为反周期条件。若有一列非零 \(s_j\to0\) 使返回退化，取相应 Jacobi 解 \(y_j\)，归一化初值向量为单位向量。取子列使其在 \(C^1\) 中收敛到未扰动的非零解 \(y\)，边界条件相同。将两个 Jacobi 方程交叉相乘相减，积分后两端的 Wronskian 相消，得
\[
 s_j\int_0^T\Delta\phi\,y_jy\,ds=0 .
\]
除以 \(s_j\) 取极限与 \(\int_0^T\Delta\phi\,y^2\,ds>0\) 矛盾。因此任意充分小的非零扰动均可。对已非退化的曲线直接用延续。最后用光滑度量作 \(C^q\) 逼近，回归盘上的隐函数定理、弧长测试和面积的连续性给出 \(\mathcal U\) 内的光滑例子。这一额外步骤在第 1–4 节的独立证明中完全省去。

### 5.2 曲面版 Proposition 5.1

[第 24 页 Proposition 5.1 式 (8)](https://arxiv.org/pdf/2205.13694v3#page=24) 原文写的是平稳测地线网。必须结合 [§6 的曲面替换](https://arxiv.org/pdf/2205.13694v3#page=34)，在结论中有有限组闭测地线的保证，才可据此抽取单条周期轨道。给定 \(g\in\mathcal U\)，取足够细的分割 \(\psi_k\) 和采样点 \(x_k\)，使 \(\|f-\sum_kf(x_k)\psi_k\|_\infty<\varepsilon/4\)，并使式 (8) 的 \(\varepsilon_1\|f\|_\infty<\varepsilon/4\)。于是该组归一化曲线平均的凸组合与 \(B_h(f)\) 相差不到 \(3\varepsilon/4\)。若一项包含多条曲线，则再按带重数长度拆分该项。选平均值最大的单条曲线得到式 (1)。这一推导不必取区分所有测试的残余集，也不依赖 Proposition 5.4 的整数化。

### 5.3 已发表的 Theorem 1.1

[第 1–2 页 Theorem 1.1](https://arxiv.org/pdf/2205.13694v3#page=1) 已直接给出一组残余度量及各自的前缀极限。在 \(\mathcal U\) 中取其中一个度量，选使所给测试平均误差小于 \(\varepsilon\) 的前缀，取该前缀中平均值最大的曲线即可。这个起点最短。若需独立于原文从线网转向曲线的细节，第 1–4 节提供另一条论证。

## 6. Li–Staffa v3 的逐项质疑

以下复核只对可核查的 v3 页码负责。没有核实这些文字问题在正式刊本中是否已修订。除明确举出的反例外，发现的是证明中需补条件、过渡或修正的文字，不由此否定 Theorem 1.1。

| 原文处所 | 审查结果及最小修正 |
|---|---|
| [第 15–16 页，紧性及 Lemma 4.2](https://arxiv.org/pdf/2205.13694v3#page=15) | 仅上界 `C^3` 不蕴含边保持浸入，极限须排除坍缩。实际应用在第 18 页另有统一下速度界。截断最小距离的候选集有时为空，例如短边长度小于注入半径，应按空集下确界为无穷，或直接以每对允许参数满足距离下界陈述。若需证明参数集闭，可改用图上固定距离与像距离的统一双 Lipschitz 下界，再按正整数枚举。此处只要求参数集可测，也可利用可分参数空间中闭条件的投影为解析集。 |
| [第 18 页，Proposition 4.1](https://arxiv.org/pdf/2205.13694v3#page=18) | 同时横截于可数多个 Fredholm 投影并按 Sard 定理排除参数零测集，是在 \(C^q\) 度量空间内对**族**作的构造。单一剩余度量集合不能保证一条预先给定路径上的几乎处处性质。首先取得与所有投影横截的一条扰动路径，再对各投影限制作 Sard 论证，量词顺序是必要的。固定 \(p\) 后构造的横截路径须在所有 \(p\) 之间共用。其选择只涉及可数个图，与 \(p\) 无关。 |
| [第 19–20 页，式 (7)](https://arxiv.org/pdf/2205.13694v3#page=19) | 式前方向写作 \((t-t_m)/\lvert t-t_m\rvert\to v\)，而分子为 \(\omega_p(t_m)-\omega_p(t)\)。应把方向改为 \((t_m-t)/\lvert t_m-t\rvert\to v\)。随后长度差商也按这一约定。第 19 页密度点集的全测性用 \(\widetilde A\setminus A\) 为零，原文反向差集不够。对各可数层取密度点即补足。 |
| [第 20–23 页，Proposition 4.5](https://arxiv.org/pdf/2205.13694v3#page=20) | 对已非退化的分支用开性，不必定义最后一个零特征值。第 21 页坐标平方和的 Hessian 有因子 2。若边以 \([0,1]\) 为参数，第 22 页法向曲率变分还带速度平方因子。第 23 页最后上界为 \(-c(\epsilon)<0\)。这些正系数不影响符号机制。单曲线版本可直接用上面的 Wronskian 证明。 |
| [第 24–25 页，Proposition 5.1 的参数族](https://arxiv.org/pdf/2205.13694v3#page=24) | 题设允许把相邻两个小域的邻域、截断函数都取得相同，因而可能有 \(\psi_1=\psi_2\)。参数族不能单靠缩小参数范围成为嵌入。可选线性独立子族作基并在误差中计入其余函数的展开系数，或把测试函数任意近似为线性独立的光滑函数。单个非零 \(f\) 的路径无这一问题。 |
| [第 24 页 Definition 5.2 和第 25–26 页的归一化](https://arxiv.org/pdf/2205.13694v3#page=26) | 缩放后的函数误差要除以 \(\delta\)。应在确定 \(\delta\) 后另要求度量值的逼近误差小至 \(O(\delta\epsilon')\)。若 \(f_2\) 与常数 1 按 Definition 5.2 接近，\(f_3(s)=f_2(\delta s)/\delta\) 是接近 \(1/\delta\)。原文写接近 1。后面只需振幅界，改为 \((f_2(\delta s)-1)/\delta\) 即可，梯度不变。 |
| [第 27–28 页，式 (11)–(13)](https://arxiv.org/pdf/2205.13694v3#page=27) | \(p\) 已固定，极限曲线组有共同总长度 \(\omega_p(k_s)\)。用 Weyl 律把 \(a(1)\sqrt{pA(s)}\) 换为 \(\omega_p(k_s)\) 时，相对误差趋零，需由度量紧族的统一比较保证。原文采用归一化宽度的一致 Lipschitz 界。直接证明改用对数，等式 (6) 在每个 \(p\) 都是精确归一化，无需内点一致极限。 |
| [第 28–29 页和第 34 页末](https://arxiv.org/pdf/2205.13694v3#page=34) | 这是曲面版本最需补充的一步。延续平稳线网并不自动保持顶点处的指定穿越配对。例如六条平衡单位向量可由两个各自平衡的等边三元组组成。两组三元组相对相差 \(60^\circ\) 时可配成反向对，稍动相对角度仍平衡，却不再有反向对。这个例子针对顶点的逻辑蕴含，不构成全局定理反例。可把各条互异本原曲线分别选无自交且避开其他曲线的小弧，一起用平方扰动再分别延续。线网分支无需在光滑逼近中维持同一顶点组合。 |
| [第 29–30 页，泛型度量及 Proposition 5.4](https://arxiv.org/pdf/2205.13694v3#page=29) | \(1/m<\operatorname{inj}(g)\) 未必对所有度量同时成立。如把它当作建立集合的限制，可对任意 \(g\) 取更小半径 \(<\min(1/m,\operatorname{inj}(g))\)，构造的开集统一要求实际测试误差 \(<1/(mK)\)。完整的开稠密集合宜由所有符合实际精度、覆盖直径要求的有限可延续曲线组定义。第 30 页 \(D_1\) 应取 \(\max \lvert f\rvert\)，梯度中值式用不等式，半径 \(1/m\) 给直径至多 \(2/m\)，换度量后 \(4/m\) 足够。 |
| [第 31–32 页，整数化和前缀](https://arxiv.org/pdf/2205.13694v3#page=31) | 整数化对象是 \(\alpha_j/L_j\)。若 \(\lvert c_jL_j/d-\alpha_j\rvert<1/(mJ)\)，则总长除以 \(d\) 与 1 相差小于 \(1/m\)，再归一化至多增加 \(\lVert f\rVert_\infty/m\) 误差。把组拆开时保持整重数。拼接预选有限块时，重复第 \(m\) 块直到累计长度至少为下一块长度的 \(m\) 倍且大于 \(m\)，再过渡。最后一个不完整块的影响趋零，与 \(f\) 无关。 |
| [第 33–34 页，Proposition 6.1 的配对](https://arxiv.org/pdf/2205.13694v3#page=33) | 该命题本身记录半边的反向配对，极限保留配对后可恢复曲线。在求方向导数时，附近的隐函数分支只需在用作差商的序列上吻合配对。无需整邻域的配对不变。这个用法与第 29 页要求完整开邻域内有闭曲线的用法不同。若引用 Chodosh–Mantoulidis 的光滑实现定理于 \(C^q\) 度量，先用光滑逼近、正周期统一下界和初态紧性逐条取极限。极限若成为多重走行则拆为本原和重数。 |
| [第 2 页 Remark 1.3](https://arxiv.org/pdf/2205.13694v3#page=2) | 对每个开集写精确质量极限过强。任意固定曲线列的像的可数并面积为零，可取一个面积小于总面积一半而仍包含该并集的开集。每个前缀给它的比例都为一。光滑底函数形式的 Theorem 1.1 不受此反例影响。 |

## 7. 采用建议

若希望只列一项正式外部输入，可引用 Li–Staffa Theorem 1.1 的光滑底测试陈述，并明确后文只取其中的单测试结果。若希望完全避开该文在曲面与线网切换时的省略，可使用第 1–4 节的独立证明。后者把外部依赖改为两个关于同一宽度序列的经典定理，额外引入的有限维分析引理已在上文证明。两种做法的剩余形式化工作量不能仅按外部定理的条数比较。

## 8. 独立的 Lean 校验

有限维临界表示的导数相容性已有独立验证。见验收目录 ScalarCriticalValues.lean 和对应日志，其中 Grassmannian.Analysis.CriticalSelector.ae_deriv_eq_of_countable_critical 允许可数多个开域，空间维数可变。对于任意实函数 \(w\)，在同一满测参数集上，只要 \(w\) 在该参数可微，且某一光滑图 \(F\) 满足
\[
 F(t,x)=w(t),\qquad dF_{(t,x)}=a\,d\operatorname{pr}_1,
\]
就有 \(w'(t)=a\)。这个结论同时覆盖该纤维中的全部临界实现。其单图版本 ae_deriv_eq_of_critical 与可数图版本均只用 Lean 的三项标准基础公理。此处不要求先给临界点选出一任选分支。即使每个参数有无穷多个退化临界点，证明仍适用。

项目中的 CriticalSelection.Secant 另行证明了连续选择函数满足的割线不等式。将不等式用于所有临界表示已足以处理本题，甚至无需先证宽度的 Lipschitz 性。两份证明的结论侧重点不同。有限维引理的完成不包括 Chodosh–Mantoulidis 的宽度实现和 Liokumovich–Marques–Neves 的 Weyl 律。

## 9. 端点变分的另一种计算

为直接复用 TauCeti 的固定度量能量一阶变分，Lean 采用与第 3 节等价的参数化。记 \(h_t=e^{2tf}g\)，取定中心点 \(p\) 和参数方向 \(\zeta\)，记共形参数微分为 \(a=dt_p(\zeta)\)。随 \(p+s\zeta\) 变化的轨道写成 \(F(s,u)\)，在各自的度量 \(h_{t(p)+sa}\) 下单位速。只要求 \(F(0,\cdot)\) 在固定的时间 \(T=T(p)\) 闭合。邻近轨道的端点可自由移动。固定度量 \(h_{t(p)}\) 及积分区间 \([0,T]\)，则
\[
 \left|\partial_u F(s,u)\right|_{h_{t(p)}}^2
   =\exp\bigl(-2sa\,f(F(s,u))\bigr).
\]
能量在 \(s=0\) 的导数为 \(-a\int_0^T f(F(0,u))\,du\)。另一方面，中心曲线为测地线，固定度量的能量变分只剩下端点项
\[
 \langle V(T),v\rangle_{h_{t(p)}}-
 \langle V(0),v\rangle_{h_{t(p)}},
 \qquad V(u)=\partial_sF(0,u).
\]
记 \(X(q)=\kappa(F_q(0))\)、\(Y(q)=\kappa(F_q(T(q)))\)，其中 \(F_{p+s\zeta}(u)=F(s,u)\)。这时端点 \(Y\) 还多出时间变化贡献 \(dT_p(\zeta)v\)，与端点单位切向量 \(v\) 配对后为 \(dT_p(\zeta)\)。令 \(P=((d\kappa_x)^{-1})^*v^\flat\)，这里 \((d\kappa_x)^{-1}=d(\kappa^{-1})_{\kappa(x)}\)，则
\[
 dT_p(\zeta)=a\int_0^T f(F(0,u))\,du+
       P\bigl(dY_p(\zeta)-dX_p(\zeta)\bigr).
\]
这也检查了第 3 节公式的符号和系数。计算用的闭合条件包含端点速度相合，仅有端点位置相等不能得到同一个 \(P\)。

在实际图族中，参数为
\[
 (t,w,T)\in\mathbb R\times(B\times B)\times\mathbb R .
\]
这里 \(w\) 是固定切丛图中的坐标。先在 \(h_t\) 中将初向量归一，再按真实时间取测地流。归一化只在非零向量附近需要光滑性。初态在单位切丛内时这一条件自动成立。选择底面的有限图覆盖，再枚举为一个自然数族，初末点使用同一张底面图。中间轨道完全允许离开它。这样，时间、初向量坐标、旅行时间各自变化，恰好产生所需的差分式。初向量的冗余径向自由度不会改变端点变分。

校验见 GeodesicSegments.lean 和 GeodesicSegmentsClosure.lean。命名空间为 Grassmannian.CriticalSelection。conformal_boundary、firstVariation_of_conformal_speed、smooth_conformal_family 和 exists_segment_models 均只依赖三项标准基础公理。日志 GeodesicSegmentsClosure.log 在本次运行中记录了最后一项的 101 条项目声明，其中历史依赖筛查只命中 SmoothMetric.normalizeVector_smooth，其作用是对初向量作光滑归一化。

## 10. 对照实际的宽度接口

把自然数索引 \(n\) 送到 \(p=n+1\)，令 \(W(n,g)=\omega_{n+1}(M,g)\)、\(\operatorname{scale}(n)=\sqrt{n+1}\)、\(c=a(1)\)。所需接口逐一对应如下。

1. **RealizedLengths。** [Chodosh–Mantoulidis Theorem 1.2，刊本第 246 页](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=2) 的每条本原曲线任选单位速定向和起点，以弧长为正周期。微分方程唯一性将它变成同一度量下的测地流周期标记。单位速度保证不是平衡点。以定理中的 \(m_i\) 为权，有限和即所求值。原文给出的本原性、互异性不是此接口的要求。
2. **沿共形路径的连续性。** 若直接使用连续性版，可援引 [同文 Lemma 2.4，刊本第 252 页](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=8)，该结论已覆盖 \(C^0\) 度量拓扑。还有一条直接用同页 Definitions 2.1–2.3 的途径。固定 \(n,g\)，对每个符合条件的扫掠 \(\Phi\) 取集合 \(S_\Phi=\{\|\Phi(x)\|_g:x\in\operatorname{dom}\Phi\}\)，以所有 \(S_\Phi\) 组成 \(S\)。这里每个元素是底面上的有限质量测度，保留重数而不记录定向。对于任意 \(f\) 和 \(t\)，所有原切片的质量变为
\[
 \mathbf M_{h_t}(\Phi(x))
  =\int_M e^{tf}\,d\|\Phi(x)\|_g.
\]
对固定 \(t\)，两度量在紧底面上一致双 Lipschitz。一维和二维质量有双侧比例界，平坦范数的填充定义因而给出相同拓扑，扫掠的上同调条件不变。球包含和一维质量界保证无质量集中条件在两度量间等价。所以 \(S\) 先于 \(f,t\) 选取并且适用于全部 \(f,t\)。直接取所有统一控制某一个 \(S_\Phi\) 中每个切片质量的实数 \(r\)，其最大下界即 Definition 2.3 中先取上确界再取下确界的数值。写成这种最大下界的形式也允许个别扫掠的上确界为 \(+\infty\)，与 RayMinmax 所用的全称量词一致。由此得到 IsSurfaceMinmax。将抽象集合和实际扫掠对应仍是外部的几何测度论步骤。抽象层面的指数比较和连续性已在 CriticalSelection.Minmax 内验证。
3. **Weyl 极限。** [Liokumovich–Marques–Neves §1.1，刊本第 934 页](https://annals.math.princeton.edu/wp-content/uploads/annals-v187-n3-p07-p.pdf#page=2) 在曲面上给出 \(W(n,g)/\operatorname{scale}(n)\to c\sqrt{\mathrm A_g}\)。沿每一条路径，证明只分别用两个端点的逐点极限。共同正数 \(c\) 在对数之差中抵消，不需要一致化极限。

上述比较对不可定向曲面同样适用。其中曲线可以逐条定向，扫掠采用模二系数。没有使用任何全局定向或闭曲线的无自交性。这一实现仍须在 Lean 外为同一序列提供实际宽度及其定理。只有在这些输入明确给定的条件下，才可称从谱到刚性的后续论证已形式化。


WidthSourceTranslation.lean 另从单位速闭测地线的弧长表述核查这一接口。closedLengths_iff 不增减正整数重数，逐条将给定正周期转为同周期的流标记，并可逆向还原。target_of_closed_widths 以共同扫掠描述为前提，target_of_continuous_widths 直接以每条共形路径上的连续性为前提。两者都从同一宽度序列的弧长实现与共同 Weyl 极限得到项目原有 Target13。三条声明的公理输出见 WidthSourceTranslation.log，均只含三项标准基础公理。这里公理审查通过的对象是明确写出前提的蕴含式。
