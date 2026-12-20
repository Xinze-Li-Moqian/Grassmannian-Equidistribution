# 加强结果：保留嵌套前缀的非退化序列

在隔离的 `formalization` 目录运行
`lake env lean ../research/alternative-rigidity/verification/MarkedSequence.lean`。独立脚本和 `MarkedBlocks.lean` 不互相导入。
`MarkedSequence.log` 中两个 `#print axioms` 都只有 `propext`、`Classical.choice`、`Quot.sound`。

## 形式化陈述

给定 `ha : MarkedApproximation g` 和 `he : ProjectedEquidistributed γ g.base g.areaProbability`，
`ha.nondegenerateSequence γ he` 给出同一光滑度量上的序列 $\beta$，使每一项的标记周期非退化，
且 `ProjectedEquidistributed β g.base g.areaProbability` 成立。这与原有的
`projectedRegularMixtures_of_projectedEquidistributed g β hnd hβ` 直接衔接。

加强入口 `ha.nondegenerateSequenceIn γ he U hU` 可为每一项预先指定
$(z_j,T_j)$ 的任意邻域 $U_j\subset S^gM\times\mathbb R$，并要求新标记
$(z'_j,T'_j)\in U_j$。同时 $\sum_j|T'_j-T_j|<\infty$。
这里保留整段标记周期，不将其缩短为最小周期。结论无须假设轨道互异，也没有要求所有迭代非退化。

## 证明

底面紧且第二可数，故 $C(M,\mathbb R)$ 在一致范数下有一列稠密测试 $F_0,F_1,\dots$。
记
\[
 I_m(z,T)=\int_0^T F_m(\pi\varphi_t^g z)\,dt.
\]
由 `segmentAverage_eq` 和 `continuous_segmentAverage` 得 $I_m$ 在正时间处连续。
对第 $j$ 项，通过 `MarkedApproximation.sequence` 一次性选取满足下列条件的非退化标记对
$(z'_j,T'_j)\in U_j$：
\[
 |T'_j-T_j|\le 2^{-j},\qquad
 |I_m(z'_j,T'_j)-I_m(z_j,T_j)|\le 2^{-j}\quad(0\le m\le j).
\]
每次只需满足有限个同开邻域相容的条件。每个固定 $m$ 的误差从第 $m$ 项起有几何级数控制，故总误差绝对可求和。

紧单位切丛上的测地流无静止点，由 `Flow.exists_pos_period_le_closedOrbit`，存在
$\epsilon>0$ 使 $L_n=\sum_{j\le n}T_j\ge(n+1)\epsilon$。
于是对每个固定 $m$，新旧积分和之差除以 $L_n$ 趋于 $0$，且 $L'_n/L_n\to1$。
新序列的归一化积分和因此与原序列有相同极限。
最后对任意连续 $H$ 用 $F_m$ 一致逼近。归一化的弧长平均和归一化面积积分对测试函数都是
$1$-Lipschitz 泛函，因此可将收敛性推广至所有 $H$。

这一版本在同一序列的全部前缀上成立。`MarkedBlocks.lean` 中的另一种构造使用概率弱拓扑的对角选择，
无需周期统一下界，并得到 `SmoothPositiveOrbitSums` 的精确归一化换算。
