# 从底面等分布到非退化的正系数轨道和

独立脚本 `MarkedBlocks.lean` 在隔离的 `formalization` 目录中用
`lake env lean ../research/alternative-rigidity/verification/MarkedBlocks.lean` 检查。结果见 `MarkedBlocks.log`。
五条公开结论的 `#print axioms` 均只有 `propext`、`Classical.choice`、`Quot.sound`。
这些都是具有显式前提的 A 类定理。脚本没有引入关于底面等分布或泛型度量的新公理。

## 输入与结果

固定同一个光滑度量 $g$。已知 `ha : MarkedApproximation g`，并给定一列正周期标记轨道
$\gamma_j=(z_j,T_j)$，满足 `he : ProjectedEquidistributed γ g.base g.areaProbability`。
各 $T_j$ 可以是迭代周期。无需原序列中的标记周期非退化。

- `ha.projectedUnitBlocks γ he` 给出第 $n$ 行实际使用前 $n+1$ 项的三角阵。每个新标记周期都非退化，且对每个固定的 $j$，新标记对的相点和周期同时趋于 $(z_j,T_j)$。该阵列对所有连续底面测试函数同时有效。
- `ha.projectedRegularMixtures γ he` 对每行采用弧长系数 $1$，除以该行新周期的总和，得到 `ProjectedRegularMixtures g`。
- `ha.smoothPositiveOrbitSums γ he` 把每一行的弧长系数改为共同的正数 $2\pi\mathrm A_g/\sum_{j\le n}T_{n,j}$，得到 `SmoothPositiveOrbitSums g`。
- `ProjectedRegularMixtures.smoothPositiveOrbitSums` 和 `projectedRegularMixtures_iff_smoothPositiveOrbitSums` 适用于任意正系数的块。反向蕴涵引用已形式化的 `SmoothPositiveOrbitSums.projectedRegularMixtures`。

## 证明

由 `MarkedApproximation.sequence`，对每个 $j$ 选取非退化标记对 $(z_{j,k},T_{j,k})\to(z_j,T_j)$。
对固定 $H\in C(M,\mathbb R)$，用 `continuous_segmentAverage` 和 `segmentAverage_eq` 得
\[
 T_{j,k}\int_0^1 H(\pi\varphi^g_{sT_{j,k}} z_{j,k})\,ds
 \longrightarrow \int_0^{T_j}H(\pi\varphi^g_t z_j)\,dt .
\]
因此对每个固定 $n$，替换前 $n+1$ 项、用替换后的总长度归一化，所得底面概率 $b_{n,k}$ 随 $k\to\infty$ 弱收敛于原前缀概率 $a_n$。分母是有限个正周期之和。这里用 `orbitBlock_integral_base` 识别投影概率，正反方向的对称化不改变底面测试值。

底面是紧的第二可数 Hausdorff 流形，概率空间的弱拓扑可度量化。选相容距离 $d$，取 $k(n)\ge n$ 使
$d(b_{n,k(n)},a_n)<1/(n+1)$。由 $a_n\rightharpoonup\bar m_g$ 得 $b_{n,k(n)}\rightharpoonup\bar m_g$。
选择 $k(n)$ 在弱拓扑中完成，因而不依赖于事后选用的测试函数。条件 $k(n)\ge n$ 另保证每一固定列的标记收敛。
本论证允许各行独立地逼近各个前缀，没有要求逼近的行彼此嵌套。

对于一般正系数 $w_{n,j}$，令 $L_n=\sum_j w_{n,j}T_{n,j}>0$。
由 $\bar m_g=m_g/\mathrm A_g$ 及 $0<\mathrm A_g<\infty$，选
$w'_{n,j}=2\pi\mathrm A_g\,w_{n,j}/L_n$，便有
\[
 \sum_j w'_{n,j}\int_0^{T_{n,j}} f(\pi\varphi^g_t z_{n,j})\,dt
 \longrightarrow 2\pi\int_M f\,dm_g.
\]
此处 $m_g$ 表示底面面积测度，在项目中即 `g.area`。每行的新总质量恰好为 $2\pi\mathrm A_g$，
也没有要求额外迭代非退化或假设各条轨道互异。

## 泛型入口交叉验证

在隔离的 `formalization` 目录运行 `sh ../research/alternative-rigidity/verification/verify-marked-generic.sh`。
该脚本通过标准输入在 `MarkedBlocks.lean` 后衔接原 Li–Staffa 型光滑测试前提、
`extendTests` 和 `genericMarkedApproximation`，得到
`positiveSums_of_smoothBaseInput`，再由 `target_of_smooth_positive_sums`
得到 `target13_via_positiveSums : SmoothBaseInput B M → Target13 B M`。
`marked-generic.log` 中这两个蕴涵只用三项标准公理。
`SmoothBaseInput` 在这里是显式前提，其内容与原 `externalLiStaffa` 在连通曲面上的陈述一致。
脚本没有验证这个外部文献定理本身，也没有使用 `externalLiStaffa` 的占位证明。
