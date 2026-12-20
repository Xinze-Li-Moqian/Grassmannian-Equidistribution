# 形式化的外部输入与剩余工作

本表解读的是机器检查的命题。纸笔论证能否成立应同时对照 [反向选择](../03-alternative-proofs/currents-selection.md)、[角能量](../03-alternative-proofs/currents-energy.md) 及 [独立审计](../04-independent-audit/currents-review.md)。未把文献检索本身当作 Lean 证明。所有 Lean 标识符大小写保留源码形式。

## 核心信任边界

最低逻辑依赖是 `propext`、`Classical.choice`、`Quot.sound` 的子集。基线 `Grassmannian/External/` 下的九项都是**命题已有类型、证明体含 `sorry` 的声明**。在旧证明的闭包中，它们通过同一个 `sorryAx` 进入。下表每一项对应一个文件和一个项目声明，某项会打包多个文献结论。“无未证声明”表示没有可达的 `sorryAx`，仍须查看定理的显式前提。

## 基线的九项

表中第一列须加 `Grassmannian.Surfaces.external` 前缀。第二列只描述文件真正要求的内容，不能视为与同名文献原文逐字等价。

| 标识符后缀 | 机器接口与作用 | 对应旧目标 |
|---|---|---|
| `LiStaffa` | 全度量空间的残余集上存在一个带正周期标记的序列，对所有光滑实测试，以各周期积分总和除以总周期，极限是归一化面积积分。没有每个轨道单独收敛或固定共形类断言 | 1.1、1.2、1.3 |
| `Bonahon` | 可数群在 Klein 盘上保定向、自由、适当不连续、保持所写距离函数并在非空内部的凸核上余紧地作用。无向弦空间的群不变正则测度以紧支连续测试拓扑处理。给出正权单条闭叶计数 current 的稠密性，交数有限、对称、双线性、连续及计数公式 | 1.1、1.2、1.4 |
| `SingularSupport` | 定向曲面的弱第一积分是分布，0、1 模光滑。奇异支撑闭、流不变且全由无共轭点的测地线组成 | 1.1、1.2、1.3 |
| `GenericJets` | $4\le r\le\infty$，指定度量拓扑下可数个开稠密集之交上的流形横截性，以及对每条单位周期测地线及每一正周期标记成立的截面返回与指定 jet 条件 | 同上 |
| `Homoclinics` | 给定文件所定义 Kupka–Smale 度量及双曲标记轨道，要求其稳定和不稳定分支有横截同宿交点 | 同上 |
| `StableGraph` | Banach 空间乘积上的双向 $C^k$ 局部映射有原点双曲分裂，其中稳定算子和不稳定算子的逆均严格压缩。要求给定小球族上的局部稳定图 | 同上 |
| `UniqueContinuation` | 实解析流形图册上具有局部密度分布表示且解析波前集中无相反协向量对的复线性泛函。要求跨超曲面的局部延拓与连通时从非空开集到全局的零性 | 同上 |
| `WhitneyEmbedding` | 给定有限阶或光滑结构，要求与某实解析模型 $C^r$ 微分同胚，且该模型实解析嵌入指定欧氏空间 | 同上 |
| `WhitneyApproximation` | 给定嵌入的实解析源和目标，对光滑映射给出满足文件中有限阶导数控制的实解析逼近 | 同上 |

`externalBonahon` 的假设中包含保定向条件。其结论中的弦无向。不可定向曲面上的处理要通过原库的几何归约，不能直接当作任意非保定向群的有向 current 定理。基线 `theorem14` 的图依赖这项，未依赖 `externalLiStaffa`。本次 `relative_individual` 继承完全相同的未证声明，未将其升级为有向或逐点版本。

## 曲面谱

基线文件 `Paper/Theorem_1_3/Alternative/CriticalTestDensity.lean` 和 `Analysis/Calculus/CriticalSelection/Minmax.lean` 区分以下输入。在各个使用该接口的声明中，给定同一个 $W:\mathbb N\to\operatorname{Met}^{\infty}(M)\to\mathbb R$。

1. `IsSurfaceMinmax W`。每对 $(n,g)$ 给一个由有限正测度集合组成的族 $S_{n,g}$。这个族在此对下独立于测试和参数。每个实值光滑 $f$ 及每个 $t\in\mathbb R$ 有
   $$
   W_n(e^{2tf}g)=\inf\left\{a:\exists P\in S_{n,g},\
       \forall \sigma\in P,\ \int e^{tf}\,d\sigma\le a\right\}.
   $$
   库中用 `IsGLB` 而非约定空集的实上确界。此性质用于推出共形射线上的连续性。它不是已经构造好的 Almgren–Pitts 空间。
2. `RealizedLengths W`。每个 $W_n(g)$ 都等于非空有限列标记闭测地线的周期之正整数线性组合。允许迭代及重复，无需选取随参数连续的几何实现。
3. `hweyl`。存在同一 $c>0$，对每个 $g$ 有 $W_n(g)/\sqrt{n+1}\to c\sqrt{\mathrm A_g}$。索引从零开始。未假设一致收敛，未微分此极限。

上述三项对所有度量给出，强于逐个共形类局部需要的输入。结论相对化的关键在于对各自的参数空间独立建立单测试估计和保持标记的扰动，随后在其子空间拓扑取可数交。宽度输入并未由全空间的残余结论导出。若要无条件形式化，仍须在 Lean 中构造扫掠族并验证质量变化、曲面宽度由闭测地线实现及 Weyl 渐近。

## 端点与角分布

[Endpoint.lean](proofs/Optimization/Endpoint.lean) 的 `EndpointData S r I L Z` 是显式参数。这里 $S$ 指已经选定的相对开片，$r$ 是用于径向识别的参考度量。$J$ 与 $J^+$ 是以实数测试族表示的无向、有向 current。$I,L$ 是测试索引，$Z$ 可编码两条轨道及一个交点。为简化表示，$J$、$J^+$ 在所有概率上有值，性质只在明确指定的子集要求。该接口**没有**假设 Liouville 或任意偶不变概率可由一条条有向闭轨逼近。

| 字段 | 仍须构造或验证的几何事实 |
|---|---|
| `J`、`Jo`、`length`、`crossing` | 选择真实的端点、横截测度、长度与交数函数，将相同 current 表示为全部测试上相等 |
| `lifts.continuous`、`continuousOriented`、`reversal` | 在有向单轨道概率闭包 $P(g)$ 上两种 current 映射连续。无向映射在翻转下不变 |
| `lifts.counts` | 对两个有向周期概率的凸组合的**有向 current**，存在有向单周期 current 的加权逼近，其倍率趋于 1。只要求有向端点拓扑上的收敛 |
| `lifts.periodicFiber` | 若 $p\in P(g)$ 的有向 current 等于这类二元组合，则其无向 current 及任意连续测试积分都等于相应组合。纸笔途径是周期端点的单一几何提升。此输入很强，不能仅由无向计数流稠密性替代 |
| `unit`、`hom`、`positive` | 对不变概率在自身度量的 current 长度为 1，跨度量为正，并在所需正射线上齐次 |
| `counts` | 对两个度量 $g,h\in S$，每个 $h$-不变概率 $m$ 的无向 $J_hm$ 可由 $g$-周期概率的无向 current 乘 $w_n$ 逼近，其中 $w_n\to\mathrm L_g(J_hm)$。尚须端点计数稠密和相应长度收敛 |
| `bound` | 若 $h=e^{2tf}g$，则每个 $g$-不变概率 $p$ 满足 $\mathrm L_h(J_gp)\le\int e^{tf}\,d\pi_\#p$。此处要求任意不变概率，包括奇异概率 |
| `change` | $h_n\to g$ 且不变概率经径向识别后弱收敛，则相应无向 current 在各个坐标上收敛 |
| `modes` | 对相同底面投影的两个偶不变概率，逐模实际交叉计算成立，且差的实际二次交率可写成四项 current 交数的双差，具体见下 |

[Joint.lean](proofs/Optimization/Joint.lean) 的 `Angular.Modes p q A μ I` 附加输入为一个正测度 $\mu$、可测交角 $\theta$、处处以外允许零测异常的横截性、可积带符号密度 $s$，且 $\int s\,d\mu=I$。对每个 $k=n+1$ 需要平方可积振幅 $a_n$ 与恒等式
$$
\int s(z)\frac{1-\cos(2k\theta(z))}{|\sin\theta(z)|}\,d\mu(z)
=-\int |a_n(x)|^2\,d\mathrm A_g(x).
$$
振幅可取几何 Fourier 系数模长。还须给出测试族，使各个振幅几乎处处为零时对应测试积分相等，且所有族的实线性张成稠密。常数模和奇模可由相同投影、翻转对称另行处理。尤其对奇异投影，不允许把任意两个条件概率的密度相乘。这一步的椭圆正则性、几何局部化、近相切一致控制和真实测试稠密性尚未全部形式化。

`Angular.partition`、`Angular.energy`、`Angular.Modes.energy_identity` 和 `Angular.joint_unique` 从这些逐模假设证明完整级数、符号、严格等号情形与联合单射。系数为 $4/(\pi(4k^2-1))$。`Comparison.compare_limit` 对移动概率给一致指数余项估计，`recover_projection` 用实弱对偶强分离。`generic_follow_surface` 在同一个相对残余集上同时延拓任意不变概率。`distinct_even` 证明一旦偶目标在有向单轨道闭包中，即可抽取几何互异、最小周期标记的有向序列。上述逻辑均不需遍历或混合假设。

### 自交判据的较小接口

[Rates.lean](proofs/Optimization/Rates.lean) 和 [Count.lean](proofs/Optimization/Count.lean) 使用固定 $g$。`Windows.actual_iff` 不需要全部端点数据。仍须提供下面两项。

- `SingleModes g s Z` 只在 $\rho\in\mathcal P_g$ 与 $\bar\mu_g$ 之间要求上述振幅、逐模、分离测试和带符号交叉表示，$I$ 为二者窗口自交率之差。几何上需把混合交率识别为 Liouville 交率。
- `hc` 即该短窗口的归一化 Liouville 自交率等于 $2/(\pi\mathrm A_g)$。此处没有将实际窗口计数的常数与无向几何自交最小值混用。

相应的短窗口存在性、窗口内横截唯一性、参数圆矩形分解、有限性、翻转不改变计数、端点与相切边界零测及 Portmanteau 极限均由 Lean 验证。两项输入仍未消去，所以**完整的曲面自交判据是条件形式化**。

## 共同集合与可数实幂

[AllPowers](proofs/Optimization/AllPowers.lean) 的 `Common.common_frozen` 对一个任意参考度量 $r$ 使用以下输入。

1. 上述三项宽度性质。
2. 对任意光滑度量 $g_0$ 与闭集 $K$，若满足 `ArcNull`，则
   $S=\operatorname{Int}_{F(g_0,K)}(\mathcal N\cap F(g_0,K))$ 上有 `EndpointData S g₀ I L Z`。其中索引类型 $I,L,Z$ 先固定，可给不同几何对象统一编码。`K`、$g_0$ 改变时，端点、长度等数据可变。实际角几何属于这一前提的一部分。
3. 每个上述族 $F(g_0,K)$ 内，所有原始返回均非退化的度量稠密。只要求稠密，未将开性或余下迭代非退化作为先验。局部三参数端点满秩、覆盖原始标记的局部框、有限维 Sard 以及族内范畴论证尚未在此证明。基线的全空间 `externalGenericJets` 不给出这个族别结论，核查不使用它。

第 3 项使用的链条为 `some_of_primitive` → `countable_orbits` → `sparse_of_countable` → `Sparse`。其中第二步对每个周期点只需存在某一非退化正返回。最后一步的闭性来自有界标记的紧性，不能由可数性单独推出。只求可数次幂结论时，`Common.every_frozen` 直接允许每个族中满足 `Sparse` 的度量稠密，既没有先验非退化条件也没有先验可数性条件。`Common.common_all` 允许使用其他族的子空间拓扑，直接输入每族 `Both` 度量稠密与 `Sparse` 度量稠密。这一中间定理本身不消除 `Both`。`every_frozen` 和 `common_frozen` 使用了 `Away.frozen11` 提供 `Both`，未将原 1.1 作为输入。

`Common.conjugate_probability` 使用 `fixedMetric_wr`，这里只涉及投影固定为归一化面积的情形。其序列结论允许任意偶流不变概率。对同一 $G_\delta$ 上的分布单射、无共轭点边界、指定长度窗口等候选陈述，当前形式化没有作肯定判断。

## 指定射线

[Prescribed.lean](proofs/Optimization/Prescribed.lean) 的 `EndpointChart r g d` 是一个剩余几何接口。令 $E=\mathbb R^3$。需给出 $x:S^rM\to E$ 在 $d$ 连续，$\kappa:E\to\mathrm{Met}^\infty$ 在 $0$ 连续且 $\kappa(0)=g$，邻近取值属于 $g$ 的共形类。需有 $A:E\times E\to E$ 在 $(x(d),0)$ 为 $C^1$，取值 0，第二变量的导数可逆。附近若 $A(x(z),p)=0$，则把射线 $z$ 径向归一化后在 $\kappa(p)$ 有正时间返回。两个局部共形参数与时间改变量可以作为三个参数。

`conformal_exact12` 假设此数据对类内每个度量及每个有非退化标记的射线都能给出。并未把普通 Poincaré 标记非退化直接当作端点参数导数满秩。后者的变分 Jacobi 计算、局部支撑的选取和参数正则性仍须形式化。隐函数定理求解、对度量空间可数开基取交、常数缩放以保原向量及随后保持该标记的非退化共形扰动已核查。结果是射线的残余集，不能换成每一条射线。

## 可复查内容

具体量词见 [axioms.log](logs/axioms.log)。`EndpointData` 等结构的完整字段见源码，不能从 `#print axioms` 自动识别其数学强弱。核查脚本同时检查新模块直接引入的公理、未证声明、命题本身的传递依赖及实际证明可达的历史未证声明。

