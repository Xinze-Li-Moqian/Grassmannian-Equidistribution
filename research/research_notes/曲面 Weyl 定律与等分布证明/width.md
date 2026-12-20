# 曲面宽度定律与闭测地线实现

## 哪个谱同时满足 Weyl 定律和闭测地线实现？

### Takeaway

对光滑、闭、连通黎曼曲面，取余维一模二体积谱。每个正指标的宽度都可表示为有限非空组浸入闭测地线的长度正整数和，除以指标平方根后极限为面积平方根乘以普适正常数。缩短证明时只需引用 [LMN 定理 1.1，p.934](https://annals.math.princeton.edu/wp-content/uploads/annals-v187-n3-p07-p.pdf#page=2) 和 [CM 定理 1.2，p.246](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=2)、[引理 2.4，p.252](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=8)。

### Cited Findings

- Liokumovich–Marques–Neves，*Weyl law for the volume spectrum*，Ann. of Math. **187** (2018), 933–961。[刊本定理 1.1，p.934](https://annals.math.princeton.edu/wp-content/uploads/annals-v187-n3-p07-p.pdf#page=2) 给出紧致 $M^{n+1}$ 的余维一公式 $p^{-1/(n+1)}\omega_p\to a(n)\operatorname{Vol}(M,g)^{n/(n+1)}$，$a(n)>0$ 只依赖维数。允许光滑边界或空边界。[§2.1 式 (4)，p.938](https://annals.math.princeton.edu/wp-content/uploads/annals-v187-n3-p07-p.pdf#page=6) 的模二同调条件在 $k=n$ 时归结为连通性。此处 $n=k=1$，环境维数为二，无定向要求。
- LMN [§§2.5–2.6，pp.940–942，式 (7)](https://annals.math.princeton.edu/wp-content/uploads/annals-v187-n3-p07-p.pdf#page=8) 与 Chodosh–Mantoulidis，*The p-widths of a surface*，Publ. Math. IHÉS **137** (2023), 245–342，[§2.1 定义 2.1–2.3，p.252](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=8) 取立方子复形上的 flat 连续扫掠，要求生成元的第 $p$ 次杯幂拉回非零，且质量无集中。取每个族切片质量的上确界，再对族取下确界。CM [p.248 式 (1.1)](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=4) 正对自己的宽度引用 LMN。
- 为免周链空间记号歧义，明确取零分支，即模二边界。LMN [p.938](https://annals.math.princeton.edu/wp-content/uploads/annals-v187-n3-p07-p.pdf#page=6) 的一般周链记号只写闭性，[p.940](https://annals.math.princeton.edu/wp-content/uploads/annals-v187-n3-p07-p.pdf#page=8) 以零为基点。CM [p.252](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=8) 采用弱同伦型 $\mathbb{RP}^{\infty}$，所引 Marques–Neves [§2，预印本 p.6](https://arxiv.org/pdf/1803.04273#page=6) 明写 $T=\partial U$，见其[定理 5.1，p.34](https://arxiv.org/pdf/1803.04273#page=34)。Irie–Marques–Neves [预印本 p.2](https://arxiv.org/pdf/1710.10752#page=2) 亦在这一约定下复述 LMN。不要将不同同调类全部并起来后笼统声称存在唯一生成元。
- CM [pp.245–246，定理 1.2](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=1) 对每个 $p\in\mathbb N^*$ 给 $0<\omega_p(M,g)=\sum_{j=1}^{N(p)}m_j\ell_g(\sigma_{p,j})<\infty$，$m_j$ 为正整数，$\sigma_{p,j}$ 为互异本原闭测地线，允许自交和彼此相交。模二系数用于扫掠，实际长度按整数计。[§4，p.286](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=42) 对逼近宽度的同伦类取实现，再取极限、合并重复项。这只保证存在一组实现，不能推断任一临界网都由完整闭轨道组成，亦不需泛性或非退化。
- CM [p.251 末至 p.252](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=7) 与定理 1.2 只要求闭黎曼曲面。[附录 B，p.334](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=90) 的记号段确有 oriented 字样，但主定理未附此限制，正文也讨论了[不可定向情形，p.296](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=52)。后续 Marx-Kuo 在 [*The p-widths of RP²*，v3，p.2，定理 1.2](https://arxiv.org/pdf/2501.13311v3#page=2) 同样按任意闭曲面引述。此处全程用光滑度量，勿将关于拓扑的连续性误读成对粗糙度量的闭测地线实现。
- CM [定理 1.4，p.247](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=3) 算出单位圆球 $\omega_p=2\pi\lfloor\sqrt p\rfloor$，故由面积 $4\pi$ 校准得 $a(1)=\sqrt\pi$，见[推论 1.5，p.248](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=4)。

### Inferences

- 正文只要 $\omega_p/\sqrt p\to c\sqrt{\operatorname{Area}_g(M)}$，$c>0$ 对所有度量相同。若省略常数的值，便可省去圆球谱计算这一依赖。[LMN 定理 1.1](https://annals.math.princeton.edu/wp-content/uploads/annals-v187-n3-p07-p.pdf#page=2) 已给足。
- 针对曲面直接引用 [CM 定理 1.2](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=2)，避开一般维数的一维周链渐近定律及测地网正则性问题。无需另假设相变谱与体积谱等同，CM 结论直接使用 §2.1 的宽度。

### Gaps

- [LMN 版本记录](https://arxiv.org/abs/1607.08721) 最新列 v2（2018-02-09），[CM 版本记录](https://arxiv.org/abs/2107.11684) 最新列 v2（2023-04-13）。检索论文标题配合 erratum、corrigendum、correction 及[Annals 刊页](https://annals.math.princeton.edu/2018/187-3/p07)、[Springer 刊页](https://link.springer.com/article/10.1007/s10240-023-00141-7)，未找到改动上述结论的正式勘误。这是检索结果，未独立重证整个极小极大理论。

## 如何接到 Lean，是否存在循环？

### Takeaway

令 $W(n,g)=\omega_{n+1}(M,g)$，直接用 [target_of_continuous_widths，第 51–59 行](../../alternative-rigidity/verification/WidthSourceTranslation.lean#L51)。连续性、实现与渐近式三项可在数学论文中引用。该 Lean 定理把它们留作前提。

### Cited Findings

- **hc**。CM [引理 2.4，p.252](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=8) 明言每一固定宽度对度量的 $C^0$ 拓扑连续，原比较证明见 [Irie–Marques–Neves，引理 2.1，预印本 p.4](https://arxiv.org/pdf/1710.10752#page=4)。[Conformal.lean](../../../formalization/Grassmannian/Geometry/Riemannian/Conformal.lean#L28) 的射线为 $g_t=e^{2tf}g$，紧性给出 $t\mapsto g_t$ 在整个实轴上的 $C^0$ 连续性，故可复合。
- **hr**。将 [CM 定理 1.2](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=2) 中每条浸入闭测地线按弧长参数化，任取起点和方向，延拓至 $\mathbb R$，周期 $T_i=\ell_g(\sigma_i)>0$，保留外部系数 $m_i$。这满足 [IsClosedGeodesic](../../../formalization/Grassmannian/Geometry/GeodesicFlow/ClosedGeodesic.lean#L25) 的正周期、周期性、测地性及单位速条件。宽度正保证非空。[closedLengths_iff](../../alternative-rigidity/verification/WidthSourceTranslation.lean#L22) 借助 [exists_trajectory_of_closed](../../../formalization/Grassmannian/Paper/Preliminaries/ClosedGeodesics.lean#L50) 在不改变周期的情况下转为带标记周期轨道，不需要最小周期。
- **hw**。自然数下标从零开始，取 $p=n+1$。[LMN 定理 1.1](https://annals.math.princeton.edu/wp-content/uploads/annals-v187-n3-p07-p.pdf#page=2) 即给 $W(n,g)/\sqrt{n+1}\to c\sqrt{g.\mathrm{area.mass}}$，量词为先有一个 $c>0$ 再对每个 $g$ 逐点收敛。[Borel.lean](../../../formalization/Grassmannian/MeasureTheory/Probability/Borel.lean#L67) 使用未归一化黎曼面积。[ConformalAreaRay.lean](../../../formalization/Grassmannian/Geometry/Liouville/ConformalAreaRay.lean#L33) 给 $A(t)=\int e^{2tf}\,dA_g$，故 $\partial_t\log(c\sqrt{A(t)})=\int f\,dA_{g_t}/A(t)$。
- [CriticalTestDensity.lean 第 51–97 行](../../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/CriticalTestDensity.lean#L51) 把实现、连续性、两端点各自的极限代入分段测地线选择论证，再用稠密测试判据。该入口不要求某一实现随度量连续，不需要对宽度的渐近等式逐项求导，也不要求一致余项。

### Inferences

- 若要解释较强的 [target_of_closed_widths](../../alternative-rigidity/verification/WidthSourceTranslation.lean#L44)，固定 $n,g$，对每个许可扫掠 $\Phi$ 收集其在 $g$ 下各切片的质量测度成集合 $s_\Phi$，再令 $S=\{s_\Phi\}$。紧曲面两光滑度量双 Lipschitz 等价，分解定义下的 flat 距离等价，杯积条件不变，球包含及质量比较保持无集中，故 $S$ 可先于 $f,t$ 选择。每片新质量为 $\int e^{tf}\,d\mu$，因此宽度等于“某一族所有切片共同上界”全体的下确界，正合 [IsSurfaceMinmax](../../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/CriticalTestDensity.lean#L99) 和 [RayMinmax](../../../formalization/Grassmannian/Analysis/Calculus/CriticalSelection/Minmax.lean#L26)。由此 $e^{-K|t-s|}\omega_p(g_s)\le\omega_p(g_t)\le e^{K|t-s|}\omega_p(g_s)$，$K=\|f\|_\infty$。直接引用 CM 引理 2.4 可省去这一整段。
- 宽度路线只需 [CM §4](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=42)、连续性和 LMN 三个独立输入，与 [Proof.lean 末尾](../../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/Proof.lean#L56) 调用 externalLiStaffa 的既有路线分开。依赖方向从宽度指向稠密测试与 Target13，无需以待证的等分布或刚性反推任一输入。

### Gaps

- [归档检查日志](../../alternative-rigidity/verification/staged/WidthSourceTranslation.log) 记载三个条件命题的公理为 propext、Classical.choice、Quot.sound。日志不能证明存在满足前提的具体 $W$。[源文件](../../alternative-rigidity/verification/WidthSourceTranslation.lean#L42) 尚需外部实例，未在此重跑 Lean，也未补写扫掠、LMN 或 CM 的形式化证明。
