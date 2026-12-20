# 四个主定理逐项对照

比较对象为[冻结原稿](../00-baseline/reading-copy.pdf)、[强化稿](../07-optimized-manuscript/main.pdf)和[精简稿](../07-optimized-manuscript/compact/main.pdf)。下列 1.1–1.4 采用相同编号。补篇均有各自的编号。除特别写明外，下述加强的状态是纸笔证明并经复核。Lean 所覆盖的范围见[外部前提](../05-formalization/EXTERNAL-INPUTS.md)。

## 公共约定和量词

$M$ 是闭、连通的光滑曲面，可不可定向。$g$ 总是光滑黎曼度量。$\mathscr G=\operatorname{Met}^{\infty}(M)$ 及子空间取 $C^\infty$ 拓扑。闭集 $P\subset M$ 称为本表允许的指定集，若每条光滑浸入弧在其中经过的弧长为零。可取空集或任意有限集。记

$$
\mathscr F_{g_0,P}=\{e^{2u}g_0:u\in C^\infty(M),\ j^\infty_Pu=0\},
\qquad
\mathscr F_{g_0}=\mathscr F_{g_0,\emptyset}.
$$

$D=(TM\setminus0)/\mathbb R_{>0}$ 是有向射线丛。正射线同一各 $S^gM$。$R$ 翻转速度，$\pi$ 投影到底面。$\mathrm A_g$ 是总面积，$\alpha_g=d\mathrm A_g/\mathrm A_g$，$\mu_g=d\mathrm A_g\,d\theta$，$\lambda_g=\bar\mu_g=\mu_g/(2\pi\mathrm A_g)$。$\mathcal I_g$ 是流不变概率，$\mathcal I_g^{\rm ev}$ 是其中的偶概率，$\mathcal P_g$ 再要求投影恰为 $\alpha_g$。$\mathcal K_g$ 由整条轨道上有一对共轭点的向量组成。$\mathcal C=\{g:\mathcal K_g\ne\varnothing\}$ 为开集，$\mathcal N=\mathscr G\setminus\mathcal C$。对任意上述族 $\mathscr F$，记

$$
\mathcal C_{\mathscr F}=\mathcal C\cap\mathscr F,\qquad
\mathcal O_{\mathscr F}=\operatorname{Int}_{\mathscr F}(\mathcal N\cap\mathscr F).
$$

每份新稿各自构造一个公共稠密 $G_\delta$，满足

$$
\exists\mathcal R\subset\mathscr G,\quad
\forall g_0\ \forall P,\quad
\overline{\mathcal R\cap\mathscr F_{g_0,P}}^{\,\mathscr F_{g_0,P}}
                     =\mathscr F_{g_0,P}.
$$

强化稿的集合可取为精简稿集合的子集。故可在同一 $\mathcal R$ 上同时陈述两稿结论。这里先固定全空间的可数开条件，逐个证明在任意预指定族中的稠密性。没有对不可数个剩余集取交。$\mathcal R\cap\mathcal N$ 在环境空间中未断言稠密，也没有声称在整个闭子空间 $\mathcal N$ 中相对剩余。它在每个 $\mathcal O_{\mathscr F}$ 上的截面是相对剩余的。

## 1.1　找哪一列闭测地线

记 $L_j=\mathrm L_g(\gamma_j)$，$p_j=\mu^+_{\gamma_j}$ 为有向单位时间概率，$s_j=(p_j+R_\#p_j)/2$，$\nu_{\gamma_j}=L_js_j$。记 $E_q(N)=\sum_{j\le N}L_j^q p_j/\sum_{j\le N}L_j^q$。

| 版本 | 度量和序列量词 | 结论 |
|---|---|---|
| 原稿 | 全空间剩余 $g$，存在非平凡闭测地线列，可重复 | $\sum_{j\le N}\nu_{\gamma_j}/\sum_{j\le N}L_j\to\lambda_g$ |
| 精简稿 | 每个 $g\in\mathcal R$，存在有向本原列，可重复 | $E_1(N)\to\lambda_g$，并有原对称结论，全部前缀 |
| 强化稿 | 对每个 $g\in\mathcal R$ 及每个预先给定可数 $Q\subset\mathbb R$，存在一列有向本原轨道，可重复，$L_j\to\infty$ | 同一列对每个 $q\in Q\cup\{0,1\}$ 都有 $E_q(N)\to\lambda_g$，分母发散，负指数也允许 |
| [不同轨道补篇](../07-optimized-manuscript/supplements/distinct.pdf) | 另取公共稠密 $G_\delta$ 子集，仍遇每个指定族。可选严格递增、几何互异的有向本原双曲闭轨 | $t_j=\log^3(j+1)$ 时同一列同时适用所有实 $q$。取 $t_j=j^a$，$a>0$ 时适用所有 $q\ge-1/a$。最终 $|L_j-t_j|\le e^{-t_j^{2/5}}$ |

每一项都是全部 $N\to\infty$，未挑选好看的一串截点。补篇对任意属于有向周期概率闭凸包的目标均有效。若目标已经在单轨概率的闭包内，还可逐项收敛。相较主文，补篇增加了扭转、横截性和同宿存在等依赖。Liouville 等分布的泛性不靠这些输入。

## 1.2　闭合的是哪个初值

| 要求 | 正确量词与手段 |
|---|---|
| 固定度量的周期向量稠密 | 每个 $g\in\mathcal R$。由 1.1 和极限的全支撑，对任意开集有一项进入。 |
| 邻近初值，且保持共形类 | 每个 $g\in\mathscr F$ 和每个 $z\in S^gM$，存在 $h_j\in\mathscr F$ 趋于 $g$ 和 $h_j$ 单位周期向量 $z_j\to z$。这里也可取指定集族。 |
| 指定初值，允许一般度量扰动 | 原稿与两份新稿均给出 $\forall g\ \forall (x,v)\in S^gM$，存在 $g_j\to g$ 和 $T_j>0$，$(g_j)_x(v,v)=1$ 且 $\varphi_{T_j}^{g_j}(x,v)=(x,v)$。新稿可同时指定有限多个不同底点，或同点两个独立速度。 |
| 指定初值，严格留在预先给定的共形类 | 每个 $\mathscr F=\mathscr F_{g_0}$ 有同一个稠密 $G_\delta$ 射线集 $\mathcal D_{\mathscr F}\subset D$。对其每条射线、对本类**每个** $g$，该射线的原 $g$ 单位向量都可精确闭合，扰动仍在本类。$\mathcal D_{\mathscr F}$ 与任一光滑嵌入二维子流形之交在其中剩余。 |
| 本类内所有初值 | 球面、实射影平面和环面上的每个度量。另见 [Anosov 情形](../03-alternative-proofs/weyl-hyperbolic.md)和[共同避开圆盘、可分离 Klein 瓶等情形](../03-alternative-proofs/exact-ray.md)。一般高亏格和一般 Klein 瓶的全部初值仍未证。 |

补充的[多初值论证](../02-strengthening/simultaneous-closing.md)另给固定度量及相应的泛型元组版本，球面可同时指定两个不同底点的单位向量。精确闭合不要求像原轨道某个指定长段，也未给周期上界、指定周期、扰动支撑在任意预定小邻域或量化 $C^k$ 代价。射线稠密 $G_\delta$ 在某条给定纤维上可能不给信息。为取回原向量的范数使用常数缩放时，不能顺带承诺保持任意指定点的所有 jets。

## 1.3　什么信息决定不变测度

| 版本 | 假设 | 推论 |
|---|---|---|
| 原稿 | $\mathcal C$ 内剩余度量 | $\mathcal P_g=\{\lambda_g\}$，任一底面累积等分布列的**对称**提升累积等分布 |
| 两份新稿 | $g\in\mathcal R\cap\mathcal C$ | 偶的流不变分布由其投影唯一确定。给定投影可奇异。若任意一列偶不变概率的投影趋于面积，整列趋于 $\lambda_g$ |
| 精简稿的确定性判据 | $\mathcal K_g$ 的某个非空开片上，某次标记周期下孤立的周期轨道稠密 | 结论对分布成立。一般不变分布给出 $0,\pm1$ 三个模即足够 |
| 强化稿的确定性判据 | 上述向量在 $\mathcal K_g$ 内的相对闭包占正体积，或在无穷多个不同底点的纤维中各占正角长度 | 同上。只给投影和第一矩对偶一形式的外微分 $d\beta$ 已足够 |
| [单纤维判据](../04-independent-audit/fourier-review.md) | 只需一根纤维的正角长度。孤立还可改为某一标记周期的不动点集不含通过该点且切向不平行于流的光滑浸入弧 | 仍适用于分布。另用局部取根和两个时间映射的可交换性 |
| [遍历分量判据](../02-strengthening/boundary-rigidity.md) | Liouville 概率有一个正体积遍历分量。例如有正度量熵 | 同样的投影与 $d\beta$ 决定不变**有限符号测度**。未推广至任意分布，不用共轭点假设 |

固定度量的命题独立于所有余集构造。某次非退化返回足以保证该次标记周期孤立。不需要实解析性、定向性、每个重复周期非退化、横截同宿或全支撑遍历性。球面和射影平面由最低非零全纯微分直接排除，无需周期判据。另有对**所有** $g$ 的局部定理，每个 $\sigma\in\mathcal P_g$ 在 $\mathcal K_g$ 上相对于 $\lambda_g$ 有光滑严格正密度。它既不要求该集合是全丛，也不预先假设每个纤维有连续密度。

[解析环面](../02-strengthening/analytic-torus.md)说明即使周期向量全丛稠密，且有一条处处重复非退化的椭圆闭轨位于共轭区，仍可能出现许多偶的面积提升。[椭圆开集](../04-independent-audit/elliptic-review.md)显示省去偶性，或要求有界条数的轨道混合就能近似面积，都会在遇到每个共形类的开集上失败。

## 1.4　单轨道、方向和周期

令 $\mathcal Z_g=\overline{\{p_\gamma:\gamma\ {\rm primitive}\}}$，闭包取弱拓扑，未取凸包。

| 版本 | 量词 | 结论 |
|---|---|---|
| 原稿 1.4 | 全空间中 $\operatorname{Int}\mathcal N$ 内剩余 $g$ | 几何互异，$s_j\to\lambda_g$。原稿 §7 另有无焦点的单独分支 |
| 精简稿 | 每个允许族内**每个** $g\in\mathcal O_{\mathscr F}$ | 几何互异，本原双曲，$p_j\to\lambda_g$ |
| 精简稿与强化稿 | 每个 $g\in\mathcal R\cap\mathcal N$，每个 $m\in\mathcal I_g^{\rm ev}$ | 一列几何互异的本原双曲有向概率 $p_j\to m$，度量集合不依赖 $m$ |
| 强化稿的附加控制 | 前两条新稿结论中的每一目标 | 可取 $L_j$ 严格增加且 $L_j=j+o(1)$，有向时间概率不再对称化 |
| 强化稿 §6 及[条带补篇](../07-optimized-manuscript/supplements/strips.pdf) | $\chi(M)<0$、无共轭点、有界渐近，特别包含无焦点 | 每个有向端点 current 无原子的目标均可由本原双曲轨逐条逼近，含 $\lambda_g$。有周期条带时，长轨极限恰由内部轴的横向分布条件刻画。若再处于相对内点，则 $\mathcal Z_g=\mathcal I_g$ |

指定任意 $t_j\to\infty$ 的调整结论给 $L_j=t_j+o(1)$。当 $t_j=j$ 可额外严格递增。没有把任意增长而可重复的时间表都说成严格递增。负 Euler 示性数在相对内点自动成立。对一般无共轭点的负 Euler 示性数度量，条带条件仍必要，排除非周期多重纤维的内线质量后充分。平坦环面说明不能对所有无共轭点度量一概断言单轨道等分布。

## 另外两类判别

* 任意闭曲面、同一或趋近的光滑度量、任意有向闭轨列。先有底面积等分布，实际横截自交数按**有序参数对**计算后，$D_j/L_j^2\to2/(\pi\mathrm A_g)$ 等价于 $s_j\to\lambda_g$。按无序对则右端减半。若把 $D_j$ 改为记录全部有向速度夹角的离散测度，则归一角律 $\sin\theta\,d\theta/(\pi\mathrm A_g)$ 在相同底面前提下等价于 $p_j\to\lambda_g$。参见[角律和反例](../02-strengthening/crossing-angles.md)。
* 对 $\pi_\#m=\alpha_g$ 的不变概率，角律给出到 Liouville 概率的定量上界。平方 Wasserstein 距离相对于角律的有界 Lipschitz 误差、全变差误差分别有最优指数 $1/3$、$1/2$。这里先对固定不变概率的两段独立弧计交，不能把尚未投影等于面积的单条闭轨直接代入该有限误差估计。见[定量补篇](../07-optimized-manuscript/supplements/angles.pdf)。

