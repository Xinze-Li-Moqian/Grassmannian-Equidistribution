# 固定共形类、宽度选择与闭合的独立审计

本审计的对象是原稿 Theorems 1.1–1.4 中从谱到周期测度的选择问题。分开记录外部文献输入、本文的实变与几何推导及形式化边界。以下引用以实际读取的版本编号为准。详细清单另见 [变分来源与在先结果](../01-literature/weyl-sources.md)。

## 1. 结论和依赖顺序

**可确认的加强。** 单测试的稠密性可以在所有光滑度量的任意非空开集、也可以在每一个预先指定的共形类的任意非空相对开集内证明。测试见证可取为一次返回非退化的本原闭测地线。对于任意预先指定的有限个迭代次数，可同时要求相应返回非退化。在实现稠密性时甚至可以避开所有迭代的退化，但后者未必是开条件。

将无共轭点分支的**单轨道**选择与有共轭点分支的**凸组合**选择分开，可以得到同一个环境 $G_\delta$ 集 $R$，它在全空间及每个固定共形类中均稠密，因而 $R\cap\mathscr F$ 在每类内剩余。此结论使用不同分支各自的确定性推导，并无对一个未知构造的环境剩余集作限制。下文说明各接口。

$$
\begin{array}{c}
\text{曲面宽度实现及两端 Weyl 极限}\\
\Downarrow\\
\text{一参数、单测试的严格周期见证}\\
\Downarrow\quad\text{保轨平方扰动、持续性}\\
\text{环境开集，逐个共形类稠密}\\
\Downarrow\quad\text{可数测试及分离}\\
\text{投影为面积的周期凸闭包元素}\\
\Downarrow\quad\text{支撑及局部刚性，仅在有共轭点分支}\\
\text{Liouville 概率在周期凸闭包中}
\end{array}
$$

无共轭点分支另用 currents、有限维选取及角刚性得到相对内部中的度量逼近，再以保轨扰动进入环境开见证。最后才使用满支撑得到周期稠密以及 [指定射线的闭合](../03-alternative-proofs/weyl-closing.md)。无需先假设待证的方向稠密。

原始依据包括 [研究历史](../../PROOF-HISTORY.md)、[已有连续临界值构造](../../alternative-rigidity/sources/scalar-critical.md)、[原有单测试可微方案](../../alternative-rigidity/sources/single-test-from-widths.md)、[曲面 Weyl 研究报告](../../reports/曲面%20Weyl%20定律与等分布证明.md)、[论文中原始选择论证](../../../overleaf/sections/06-selection/20-selection.tex)。以下对退化临界值采用逐层降维的短证明，平坦层只需覆盖空间变量。

## 2. 连续临界值与单侧割线

**引理。** 设 $w\in C([0,b])$ 且 $w(b)>w(0)$。给定可数个开集 $U_j\subset\mathbb R\times\mathbb R^{d_j}$ 和 $G_j\in C^\infty(U_j)$。每个 $0<t<b$ 至少有一种表示 $G_j(t,x)=w(t)$、$D_xG_j(t,x)=0$。则存在内点 $t$，此时任何这样的表示都有 $\partial_tG_j(t,x)\ge0$。

**证明。** 对 $y\in(w(0),w(b))$，取首次到达 $t(y)=\min\{t:w(t)=y\}$。连续性给出 $0<t(y)<b$ 和严格递增性。固定一种模型 $G$，维数 $d$，考察所有表示在首次到达时刻且 $\partial_tG<0$ 的点组成的集合 $S$。只需证明 $G(S)$ 的外测度为零。

对 $d$ 归纳。用可数个紧包含于定义域、其上 $\partial_tG<0$ 的开矩形覆盖 $S$。在每个这样的矩形中，若 $d=0$，递减函数不可能命中两个不同的首次到达值。设 $d\ge1$。平坦部分取 $1,\ldots,d$ 阶纯空间导数全为零的点。若 $(t(y),x),(t(z),x')$ 在同一矩形的该部分，$y<z$，则

$$
0<z-y\le G(t(y),x')-G(t(y),x)\le C|x'-x|^{d+1}.
$$

第一步使用固定 $x'$ 后严格递减，第二步仅沿空间线段展开。把有界的空间矩形用 $O(r^{-d})$ 个边长 $r$ 的小立方体覆盖。每个小立方体上方的全部平坦点的值域直径至多 $C'r^{d+1}$，故总外测度为零。这里无须再覆盖时间变量。

对其余点按首个非零纯空间导数的阶 $2\le k\le d$ 分层。在每一点附近，选某个 $k-1$ 阶空间偏导 $\phi$，在本层消失且某个空间偏导非零。$\phi=0$ 局部可写成保持时间坐标的图 $(t,u)\mapsto(t,X(t,u))$。代入 $G$，在所考察的点上 $D_xG=0$，故复合模型的空间偏导为零，时间偏导仍为原来的负数，首次到达值不变。由 $d-1$ 情形，其像零测。每层取可数子覆盖，完成归纳。所有模型的坏值之并零测，取其外任一 $y$ 对应的首次到达时刻即得结论。$\square$

若需要把结论改成严格正，可用普通标量 Sard 定理再去掉 $DG_j=0$ 的值。下文用显式的半个容差，不需加强。普通 Sard 定理用于 $(t,x)\mapsto(t,G(t,x))$ 的二维像零面积结论本身不排除一整条首次到达曲线。

## 3. 几何模型与 Weyl 端点

令 $\alpha_h=d\mathrm A_h/\mathrm A_h$，$m_\gamma(f)=\mathrm L_h(\gamma)^{-1}\int_\gamma f\,ds_h$。在任一非空相对开集 $W$ 取 $g$，任给 $f\in C^\infty(M,\mathbb R)$、$\varepsilon>0$，缩小 $b>0$ 保证 $g_t=e^{-2tf}g$ 在 $[0,b]$ 均属于 $W$。下列三项经原刊核对。

1. [Chodosh–Mantoulidis，Theorem 1.2，p. 246](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=2) 对每个闭黎曼曲面和每个正整数 $p$ 给出 $\omega_p=\sum_i m_i \mathrm L_{g_t}(\gamma_i)$，其中各 $\gamma_i$ 为互异本原闭测地线，$m_i$ 为正整数。它不要求宽度唯一实现或实现轨道不退化。
2. [同文 Definitions 2.1–2.3 及 Lemma 2.4，p. 252](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=8) 给出模二余维一宽度和关于度量 $C^0$ 拓扑的连续性。也可直接比较一维质量得到两时刻宽度之比在 $e^{\pm|s-t|\|f\|_\infty}$ 之间。
3. [Liokumovich–Marques–Neves，§1.1，p. 934](https://annals.math.princeton.edu/wp-content/uploads/annals-v187-n3-p07-p.pdf#page=2) 取 $n=1$，有 $\omega_p(g_t)/\sqrt{p\,\mathrm A_{g_t}}\to a(1)>0$。只取 $t=0,b$，不需要对参数一致的余项。三条输入均未要求曲面可定向。

可选以下任一种临界模型。

* **折线模型。** 将每条实现测地线均匀分为足够多的正长短弧，长度小于注入半径。以各分点为独立变量，循环求相邻点距离之和，仅在各段避开对角线和割点的开集上定义。该开集含所选配置，距离对时间和位置光滑。每个顶点两侧单位切向量相合，一阶边界项消去。固定分点时，各距离的时间导数为对应短弧的 $-\int f\,ds_{g_t}$。取分点数、实现条数、正整数权重和坐标图的可数选择即可。这种表达无需使用全流关于度量的可微性。
* **端点模型。** 对径向识别后的初态 $z$、时间 $T>0$，在起点 $X_0$、终点 $X_T$ 属同一底坐标图的开集内，取 $H=T-\langle p_0,X_T-X_0\rangle$，$p_0$ 为初始单位余向量的坐标。闭合时 $H=T$，长度变分的端点项恰被修正消去，$dH=-(\int_0^T f)\,dt$。这里用初末速度相合消去同一个余向量。此版本与现有 Lean 模块的参数约定差一个 $f\mapsto-f$。

对充分大的 $p$，函数

$$
w_p(t)=-\log\frac{\omega_p(g_t)}{\sqrt{p\,\mathrm A_{g_t}}}
                  +\tfrac12\varepsilon t
$$

满足 $w_p(b)>w_p(0)$。将公式中的 $\omega_p$ 换成上述有限和，限制在分子正的开集上，得到可数临界表示。由第 2 节在某个内点取实际宽度实现，有

$$
0\le\partial_tG=
\frac{\sum_i m_i\mathrm L_{g_t}(\gamma_i)m_{\gamma_i}(f)}
     {\sum_i m_i\mathrm L_{g_t}(\gamma_i)}
       -\alpha_{g_t}(f)+\tfrac12\varepsilon .
$$

因而至少一条本原轨道满足

$$
\tag{W}
m_\gamma(f)>\alpha_{g_t}(f)-\varepsilon.
$$

负号来自 $g_t=e^{-2tf}g$ 和负对数。由于积分面积按 $e^{-2tf}$ 变化，面积归一化贡献 $-\alpha_{g_t}(f)$，没有额外因子二。所有度量位于原来的 $W$，且从未对取极限的谱函数求导。

## 4. 保轨扰动、重复周期与开性

取本原闭轨道 $\gamma$，周期 $T$。在避开自交点的一小段法管内选光滑函数 $a$，使其在全轨道上为零、在一个子弧上 $da\ne0$。这样的弧存在，见 [干净弧及端点控制](../03-alternative-proofs/weyl-closing.md)。令 $h_s=e^{2sa^2}h$。沿轨道度量及一阶导数保持，故同一单位速度参数仍给闭轨道。沿轨道有

$$
K_{h_s}=K_h-2s|da|_h^2=K_h-sq,\qquad q\ge0.
$$

对每个 $k\in\mathbb N_{>0}$，在 $[0,kT]$ 上取平行单位法向，端点相差 $\sigma^k$，$\sigma=\pm1$。$k$ 次返回退化等价于有非零解

$$
j''+(K_h-sq)j=0,\qquad
(j,j')(kT)=\sigma^k(j,j')(0).
$$

对两个不同坏参数 $s,\widetilde s$ 的解 $j,\widetilde j$，积分 Wronskian 导数，扭周期使两端边界项相消，得 $(s-\widetilde s)\int_0^{kT}qj\widetilde j\,dt=0$。由于 $q$ 在一开弧严格正，常微分方程唯一性保证任一非零解的加权范数严格正。可分 Hilbert 空间 $L^2(q\,dt)$ 中非零正交族至多可数。逐个 $k$ 再取可数并，存在任意小的 $s$ 避开所有坏参数。严格不等式 (W) 连同任意有限个关于归一化周期积分的严格条件都由连续性保持。

每个固定有限标记周期的非退化在近旁度量下由 Poincaré 返回方程和隐函数定理持续，因而要求有限多个迭代非退化的存在条件是开条件。若从一个 $kT$ 的非退化见证缩到本原 $T$，则 $DP_T$ 有特征值一将迫使 $DP_T^k$ 也有，故本原一次同样非退化。逆命题错误，典型地 $DP_T$ 有特征值负一。若不可定向论证在双盖上直接要求二次非退化，可在见证开集里明确加上这一项。若采用两局部分支的和与积，只需求底面一次非退化。不要把所有迭代非退化的可选性直接称为开性。

## 5. 单测试如何推出正确的凸闭包陈述

令 $A_{f,m}$ 为存在一次返回非退化轨道满足 (W) 且 $\varepsilon=1/m$ 的度量。用 $C(M)$ 中一致稠密的可数光滑实测试及所有正整数 $m$，令 $A=\bigcap A_{f,m}$。每一个 $A_{f,m}$ 在全度量空间开，并由上述相对证明在每一共形类中稠密。对固定 $g\in A$，取所有这种非退化轨道的对称概率的弱闭凸包 $H_g$。在紧空间 $S^gM$ 上它紧，元素不变且反向对称。每个实连续 $f$ 满足

$$
\sup_{\rho\in H_g}\rho(f\circ\pi)\ge\alpha_g(f).
$$

这是先在可数测试上令 $m\to\infty$ 再用一致逼近所得。若 $\alpha_g\notin\pi_\#H_g$，则 Hahn–Banach 严格分离紧凸集，得到相反的严格不等式。因此有 $\rho\in H_g$ 且 $\pi_\#\rho=\alpha_g$。它的支撑包含在所用非退化周期向量并的闭包中，因为该闭集合对每个生成概率均有全质量。

若 $\mathcal K_g\ne\varnothing$，另由 Fourier–Jacobi 支撑结论得 $\mathcal K_g\subset\operatorname{supp}\rho$。这给出非退化周期点在 $\mathcal K_g$ 中稠密，继而局部刚性和单侧 Fourier 延拓给出 $\mathcal P_g=\{\bar\mu_g\}$。因此 $\bar\mu_g\in H_g$。此处没有假设已知 $\bar\mu_g$ 被周期轨道逼近。

对有限凸组合 $\sum_i p_i\,\nu_{\gamma_i}/\mathrm L_i$，取遍历次数 $k_i=\lfloor Bp_i/\mathrm L_i\rfloor$ 并令 $B$ 充分大，其归一化长度权趋于 $p_i$。为获得所有前缀极限而非一列块端点，先选好趋于目标的有限块 $B_m$，长度 $\ell_m>0$。第 $m$ 阶段重复第 $m$ 块，直到累计总长至少 $\max(m,m\ell_{m+1})$，每阶段至少用一块。进入下一阶段后不完整末块的相对重量至多 $1/m$，固定初段权趋零，完整后续块均已逼近目标。这允许重复几何轨道。若需平均有向概率，可将同一闭测地线的两个定向配对作为一个块，再作同样的前缀控制。单条有向概率收敛需要额外论证。

## 6. 两个分支和通用环境开集

令 $\mathcal C$ 为有共轭点的度量，$\mathcal N$ 为其补集。在每个 $\mathscr F$ 中必须使用

$$
\mathcal C_{\mathscr F}=\mathcal C\cap\mathscr F,\qquad
\mathcal O_{\mathscr F}=\operatorname{Int}_{\mathscr F}(\mathcal N\cap\mathscr F).
$$

由于 $\mathcal C$ 开，二者并在 $\mathscr F$ 中开稠密。对于 $\mathcal O_{\mathscr F}$，原稿 [最小代表的唯一性](../../../overleaf/sections/06-selection/10-minimizers.tex) 的缩短扰动是纯共形的，故原证明照用。同一个中心甲板变换的位移函数论证排除 $\chi(M)=0$，普适覆盖为平面排除 $\chi(M)>0$。不需要 $\mathcal O_{\mathscr F}=\mathscr F\cap\operatorname{Int}(\mathcal N)$。

相对内部中可直接采用原稿的有限维极大点法。$c_n,w_n$ 满足 $w_n\eta_{c_n}\to\mathcal L_g$。将有限个底函数组为 $f$，取 $g_t=e^{2t\cdot f}g$ 的小闭球仍在相对内部。对固定 $t$，

$$
w_n\mathrm L_{g_t}(c_n)\longrightarrow
  \mathrm L_{g_t}(\mathcal L_g)\le \int e^{t\cdot f}d\mathrm A_g,
$$

且 $t=0$ 取等。用该积分和 $|t|^2$ 惩罚左边，最大点 $t_n\to0$，因为沿 $t_n\to a$ 的子列可按 $e^{\pm\|(t_n-a)\cdot f\|_\infty}$ 与固定 $a$ 比较。有限 $n$ 的最短长度导数可由新旧最短代表互作竞争者和唯一性下的紧性直接得到。故同一条曲线满足全部有限测试，常数测试确定质量。极大点位于球内后才求导，未交换 $n\to\infty$ 和求导。结合自交下界与角刚性，得到附近度量上的单条**对称**概率逼近。若已获有向提升，还可用相应的有向版本。另有 [统一的单测试替代证明](../03-alternative-proofs/weyl-unified.md)，它只解决对称凸闭包，不能独立替代单轨道结论。

为避免不同类上的剩余集拼接，固定射线丛 $D$ 上的一种弱概率距离 $\operatorname{dist}$。记 $B_m$ 为存在一次非退化周期轨道使归一化对称概率与该度量的 Liouville 概率距离 $<1/m$ 的度量。若有向单轨道已证，可将 $B_m$ 同时换成有向版本。两种 $B_m$ 均环境开。任何非空相对开集或者与 $\mathcal C$ 相交，或者整个落在 $\mathcal O_{\mathscr F}$。在后一情形，用刚才的附近单轨道选择及第 4 节保轨扰动，得到其中的 $B_m$ 见证。于是

$$
R=A\cap\bigcap_{m\ge1}(\mathcal C\cup B_m)
$$

是同一个环境 $G_\delta$，且每一因子在每个 $\mathscr F$ 和环境空间稠密。固定 $g\in R$，若 $g\in\mathcal C$ 用第 5 节，若 $g\in\mathcal N$ 则每个 $B_m$ 都成立。后一推论在 $\mathcal N$ 的边界也成立，但没有说明 $R\cap\mathcal N$ 在整个 $\mathcal N$ 内相对稠密。对任意固定 $g$，单轨道概率若趋于光滑 Liouville 概率，则任何有限几何轨道集只能命中有限项，否则有常值定向子列与非原子极限矛盾。因此可取几何互异子列。各长度由注入半径统一正下界，立即得到累积长度平均。

**固定度量的新路线。** 采用 [有向单轨道的反向选择证明，第 3–4 节](../03-alternative-proofs/currents-selection.md) 时，$\mathcal O_{\mathscr F}$ 中每个固定度量已有有向单轨道列，以上有限维极大点步骤可全部省略，直接对一个严格见证作保轨扰动即可。这一新方法利用周期端点纤维唯一性得到有向闭轨道概率闭包的凸性。它无须将泛型提升到所有内点。对任意向量场自动具有该闭包凸性的说法没有依据。

**不必要的额外输入。** 这一步无需将全空间的 bumpy metric theorem 限制到共形类，也不需要同时对所有共形类取不可数个剩余集的交。由每个共同开集的逐类稠密性直接推出目标量词。

## 7. 审计结论及未验证事项

| 陈述 | 状态 | 严格边界 |
|---|---|---|
| 模二宽度的连续性、实现、两端 Weyl 极限 | 已核原刊的外部定理 | 不含渐近式的求导 |
| 退化临界值单侧选择 | 纸笔证明，已有相关抽象 Lean 结果 | 本短证的空间立方体版本未单独形式化 |
| 保轨平方扰动 | 纸笔证明，任意迭代的坏参数至多可数 | 开性只要求每次有限个标记周期 |
| 同一 $R$ 在每类稠密 | 由上述构造和两分支几何输入推出 | 不从另一全空间剩余集限制而来 |
| 方向刚性和有向单轨道 | 此审计按外部模块接口使用 | 对称凸包不足以推出有向单轨道 |
| 指定初值 | [单列完整论证](../03-alternative-proofs/weyl-closing.md) | 一般曲面全体射线的共形闭合尚未由此推出 |

[原有 Lean 证明说明](../../alternative-rigidity/sources/scalar-critical.md) 与 [单测试验证](../../alternative-rigidity/sources/single-test-from-widths.md) 将临界值选择、一阶变分及宽度输入接口分开。已有 CriticalSelection 中的割线定理和 WidthSourceTranslation 中的条件推导没有形式化 Almgren–Pitts 的谱构造、Chodosh–Mantoulidis 实现或 Liokumovich–Marques–Neves 的 Weyl 定律。针对此轮的剩余集同时适用于每类、共形指定射线控制和有向提升，本文档不作完整 Lean 认证声明。
