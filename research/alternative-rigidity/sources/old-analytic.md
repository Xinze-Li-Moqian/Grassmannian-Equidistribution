# 历史 Lemma 4.1 与当前光滑路线

历史目录 `Paper/Theorem_1_3/Lemma_4_1` 的 `analyticBound` 对应解析度量下的一侧 Fourier 展开正则性。它的适用条件包括实解析曲面结构、解析度量、定向、复值弱首积分，以及在角坐标中具有局部一致本质有界系数的正频展开。结论同时给出解析波前余向量在全轨道的严格正竖直分量，以及每个具有负法向指标测试函数的向量附近相对于归一化 Liouville 测度的解析代表。新论证只需后一个结论的光滑版本。

| 环节 | 历史路径 | 当前路径 |
|---|---|---|
| 负竖直锥 | `AngularCutoffs`、`Cone` 构造共同支撑的截断族，控制二阶及第 \(N+2\) 阶导数，使 Fourier 估计满足解析波前判据。 | `SmoothCone` 仅需逐阶快速衰减。固定阶常数可以依赖阶数。 |
| 特征条件 | `Density`、`FlowInvariance` 先除以解析正密度，将局部分布变为满足标量输运方程的 `scalarDist`。`Multiplier` 证明乘以处处非零的解析函数保持解析波前。`Characteristic` 用逆主符号和阶乘估计排除非特征方向。 | `WeakField`、`WeakCharacteristic` 对图内分布直接使用散度方程，保留零阶项。光滑微局部椭圆正则性给出同一特征条件 \(\xi(X)=0\)。 |
| 沿流输运 | `FlowInvariance` 由弱方程得到有限时间不变性，另证时间映射及其逆解析、密度的 Jacobian 公式。`StrictPositive` 借助 `analyticMap` 比较两端解析波前。 | `FlowPushforward.lean` 中的 `wave_transport` 用局部截断和光滑推前的波前估计。逆时间微分的对偶若给出零余向量，其竖直分量也是零，足够用于非负性论证。 |
| Jacobi 与共轭点 | `StrictPositive` 由全时非负和零点单性得到严格正性。`AnalyticRepresentative` 以正 Jacobi 解排除负指标，继而用 `analyticLocal` 恢复解析代表并除以正的坐标密度。 | `ConjugateCovectors` 对共轭方向上非零特征余向量直接证明某时刻竖直分量为负，和一侧锥矛盾。`ChartRepresentative` 与 `SmoothRegularity` 给出光滑代表。两条路线共享光滑 Jacobi 输运和正解所蕴含的指标不等式。 |

旧项目中两处外部输入应与解析正则性分开统计。`Lemma_3_1/Regularity.lean:217` 调用 `externalSingularSupport` 处理支撑包含所需的 \(F=1+2u\)。新 `SupportBridge` 通过 `smooth_completion` 取得同一用途的局部光滑代表。`Proposition_4_2/PositivePart.lean:324` 调用已证明的 `analyticBound` 处理 \(u\)，而 `Proposition_4_2/Continuation.lean:663` 另调用 `externalUniqueContinuation` 从开集传播到全局。新证明相应使用 `smooth_positive` 及单侧 Fourier 延拓，不必证明文献中两个外部定理的完整一般形式。

关键区别在后续动力学。旧论证要由横截同宿交点及解析零集性质得到开集常值。新论证用稠密的非退化周期向量和连续微分，局部 \(C^1\) 已够。仅把旧论证中的“解析”换成“光滑”无法完成这一步。单侧频谱也不单独保证光滑性，必须结合弱输运、波前随流输运和共轭点几何。

实际运行 `OldAnalytic.lean`，包括 `analyticBound`、`strictPositive`、`clear` 在内的十二个受检声明均只依赖 `propext`、`Classical.choice`、`Quot.sound`。旧解析正则性本身已经形式化。更换这部分减少的是数学工具、适用度量的限制及后续逼近的需要，不能把它列作原有的未证明外部结果。这里的判断只覆盖该目录受检引理，不代表旧总入口的全部公理状态。
