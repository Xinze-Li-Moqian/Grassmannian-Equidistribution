# Lean 形式化与验收状态

## 结论

[A 类入口](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/Proof.lean) 的实际声明如下。完整的模型空间、流形和可测结构参数与旧定理一致。

```lean
theorem Grassmannian.theorem13_alternative : Grassmannian.Target13 B M
```

| 分类 | 在本目录中的含义 |
|---|---|
| A | 精确写出的 Lean 命题已有证明，闭包至多用 `propext`、`Classical.choice`、`Quot.sound`。如果命题本身是蕴含式，A 只覆盖这个蕴含式 |
| B | 给出原目标，但证明项实际触及明确登记的外部数学输入，或须先实例化另列的数学前提 |
| C | 已给出数学推导、例子或文献到对象的纸面翻译，未将该具体推导全部写成 Lean |
| D | 数学上仍缺关键论证。两个 1.3 证明在各自声明的范围内没有已知 D 项。可选方案中对文献细节的保留意见不作为证明前提 |

主入口的传递闭包只含三个标准基础公理。**这并不表示整库没有未证声明。** 旧证明维持八项外部输入，五页正文对应的短证维持一项。所有计数均可在[闭包表](verification/final/closures.json)和[逐声明表](verification/final/new-declarations.tsv)查询。

## 对象和语义

- 原 [Target13](../../formalization/Grassmannian/Paper/Definitions/Theorem_1_3.lean) 未改。[类型检查](verification/final/CheckAlternative.log)比较两层 universe 与全部 15 个参数，并检查最终头常量。无额外曲面可定向性、序列存在性、正则性或动力学假设。
- [SmoothMetric](../../formalization/Grassmannian/Geometry/Riemannian/SmoothMetric.lean) 是实际光滑黎曼度量。`g.flow` 是单位切丛测地流。[Jacobi/Index](../../formalization/Grassmannian/Geometry/Jacobi/Index.lean) 中的 `noConjugatePoints_iff` 使用完整参数线上的共轭点。[开子空间的稠密 Gδ 推论](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/Proof.lean) 另调用度量空间的 Baire 性及无共轭点条件的闭性。
- [IsAdmissible](../../formalization/Grassmannian/MeasureTheory/InvariantMeasures/Admissible.lean) 的三项分别是所有实时间下的流不变性、反向不变性与向归一化面积的前推。[g.liouville](../../formalization/Grassmannian/Geometry/Liouville/Probability.lean) 为归一化面积与角向 Haar 概率的混合。
- [对称轨道概率](../../formalization/Grassmannian/MeasureTheory/OrbitalMeasures/Orbital.lean) 用完整正周期。[cumulative](../../formalization/Grassmannian/Paper/Definitions/Cumulative.lean) 再按周期加权。`range (n+1)` 表示从零开始的非空前缀。[ProjectedEquidistributed](../../formalization/Grassmannian/Paper/Definitions/ProjectedEquidistribution.lean) 使用连续实测试，并非逐轨收敛。
- [StatementAudit](verification/StatementAudit.lean) 在原项目外另证三组等价式，得到 [expanded](verification/final/StatementAudit.log)。它把底面条件写成前推概率弱收敛，把结论写成对每个连续测试，正反积分之和除以 \(2\sum_j T_j\) 的极限。并核对 \(\neg g.\mathrm{noConjugatePoints}\iff \exists z\in\mathcal K_g\)。这五条检验均为 A。

## 入口矩阵

根命名空间为 `Grassmannian`。为便于查找，下表中 `Alternative` 指 `Grassmannian.Surfaces.Alternative`，`NoWidth` 指 `Grassmannian.NoWidth`。[源码目录](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/) 独立于历史各证明目录。

| 定理 | 文件 | 状态及准确边界 |
|---|---|---|
| `theorem13_alternative` | [Proof](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/Proof.lean) | **A**，双轨道证明直接得到原目标 |
| `theorem13_via_distributions` | [NoWidth/Distributions](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/NoWidth/Distributions.lean) | A，从同一双轨道引理先证任意边缘下的单射性，再取得原目标 |
| `NoWidth.denseGδ` | 同上 | A，在 \(\mathcal C\) 的相对拓扑中明确给出一个稠密 \(G_\delta\) 及两个结论 |
| `NoWidth.genericLocalIntegralRigidity` | [LocalIntegral](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/NoWidth/LocalIntegral.lean) | A，单个残余集适用于所有共轭开片和满足端点不变性的光滑复函数。独立于 1.3 主入口 |
| `theorem13_of_liStaffa` | [SequenceProof](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/SequenceProof.lean) | A，显式蕴含，从光滑底面测试的残余序列命题到原目标 |
| `theorem13_via_liStaffa` | 同上 | **B**，调用 `externalLiStaffa`，实际含 `sorryAx` |
| `theorem13_via_genericJets` | [ComparisonJets](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/ComparisonJets.lean) | B，另用 `externalGenericJets`，仅作依赖比较 |
| `theorem13` | [原 Proof](../../formalization/Grassmannian/Paper/Theorem_1_3/Proof.lean) | B，原八项输入和原证明指纹保留 |
| `RigidityCheck.downstream11`、`downstream12` | [下游测试](verification/Downstream.lean) | B，实际仍有 Li–Staffa、Bonahon。未改写旧 1.1、1.2 |

## 从原研究文件到正式库

[研究原件](../lean/PeriodicRigidity.lean) 仍可单独编译，[原始输出](verification/baseline/scratch.log)和[复验](verification/final/independent.log)均只报标准基础公理。正式库保留 `Grassmannian.PeriodicRigidity` 命名空间。这两个文件集合是替代实现，无需同时导入同名声明。

| 原定理 | 正式模块和假设 | 实际使用 |
|---|---|---|
| `critical` | [Dynamics/Flow/PeriodicRigidity](../../formalization/Grassmannian/Dynamics/Flow/PeriodicRigidity.lean)。有限维实空间、可微的不动点映射、无非零固定向量、复值函数在该点可微并局部不变 | A，两条证明均用。由单射推出满射，再由链式法则得到零微分 |
| `periodic_dense` | [PeriodicDensity](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/PeriodicDensity.lean)。紧空间、反向与流的关系、投影序列、对可容许概率的支撑包含 | A，在短证中具体实例化为 `Alternative.periodicDensity` |
| `local_constancy` | [Dynamics/Flow/PeriodicRigidity](../../formalization/Grassmannian/Dynamics/Flow/PeriodicRigidity.lean)。给定流盒、含中心的邻域、周期密度、每个附近周期点至少一个好返回、横截面上 \(C^1\) 与端点不变 | A，保留为推论。两条主路线实际使用其推广 `local_constancy_of_dense_set`，将稠密集合取为非退化标记向量 |
| `constant_from_base` | [LocalConstancy](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/LocalConstancy.lean)。组合上一条与底面假设，得含指定中心的非空常值开片 | A，保留完整接口。正式应用允许只在一个开片有非退化稠密性，分开调用推广引理。此条本身没有给出全局分布延拓 |

## 对应五页候选正文的证明链

以下每个内部推理为 A。数学论文和 Lean 选取等价的局部实现方式，差异逐项注明。相对文件名以 [Alternative](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/) 为根。

| 正文 | Lean 模块与可查定理 | 数学作用 |
|---|---|---|
| §§2–3、Lemma 4.1 | [EquidistributionUpgrade](../../formalization/Grassmannian/Paper/Preliminaries/EquidistributionUpgrade.lean) 中 `admissible_of_mapClusterPt`，`PeriodicDensity.lean` 中 `PeriodicRigidity.periodic_dense`，`GenericRigidity.lean` 中 `periodicDensity` | 取见证聚点，证明每个支撑开邻域被某条正向或反向轨道命中 |
| Proposition 3.1 | `SupportBridge.lean` 的 `support_of_regular`、`support_oriented`，`SupportOnCover.lean` 的 `Alternative.supportInclusion` | 先证完成式光滑，支撑空隙的角导数符号与 Jacobi 方程矛盾。没有使用旧的 `Surfaces.supportInclusion` |
| 式 (4.1) | [PositivePart](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/PositivePart.lean) 的 `Surfaces.strictPart_hasSum`、`Surfaces.positivePart_smooth` | \(u=(F-1)/2\) 的测试级数、弱不变性、所有 \(k\le1\) 的零模态、恢复 \(\mu\)。定理名中的 smooth 指光滑度量，尚未断言 \(u\) 全局光滑 |
| Lemma 4.2 | `SmoothCone.lean`、`ConjugateCovectors.lean`、`ChartRepresentative.lean`、[SmoothRegularity](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/SmoothRegularity.lean) 中 `smooth_of_cone`、`smooth_positive`、`smooth_completion`、`invariant_on_conjugate` | 证明普通光滑波前半锥、特征性、流输运、某时刻竖直配对为负及光滑代表。纸面直接用有限时刻分部积分 |
| 正则性局部化 | [Analysis/Distribution/Locality](../../formalization/Grassmannian/Analysis/Distribution/Locality.lean) 的 `Surface.representsOn_of_local` | 对紧支集有限覆盖并用局部截断粘合，无需一般奇异支撑输入 |
| Definition 4.3 | `ReturnCriterion.lean` 的 `nondegenerateReturn_iff_invertible`、`nondegenerateReturn_iff_det_of_hitting`、`nondegenerateReturn_iff_exists_smooth_return`，`ReturnGeometry.lean` 的 `nondegenerateReturn_flow` | 几何返回图、可逆性、行列式与流移共轭 |
| Lemma 4.4 | `TransverseSection.lean` 的 `constant_on_section`、`constant_on_patch` | 采用原 `FlowCoordinates` 将不同周期点投到同一盘，逐点选择返回 |
| 单侧延拓 | [OneSided](../../formalization/Grassmannian/Analysis/Fourier/OneSided.lean) 的 `oneSided_eq_zero_of_eventuallyEq`，[OneSidedTests](../../formalization/Grassmannian/Analysis/Fourier/OneSidedTests.lean) 的 `IsDistribution.zero_on_rotated`，`RotatedTests.lean` 的 `rotated_constant_of_nonnegative`，`FourierContinuation.lean` 的 `propagate` | 最低非零频率的有限乘积。用旋转测试和 [turn_flow_turn](../../formalization/Grassmannian/Geometry/Surface/RotationReach.lean) 传播，允许零次项 |
| 从胚到概率 | `FixedMetricRigidity.lean` 的 `zero_of_constant_germ`、`oriented_of_germ`、`oriented_on_patch`，`Recovery.lean` 的 `probability_of_constant` | 零模排除非零常数，光滑测试确定概率 |
| Proposition 4.7 与定向双盖 | [TwoBranches](../../formalization/Grassmannian/Dynamics/Flow/TwoBranches.lean) 的 `TwoSheeted.invariant_branch`，`ReturnCover.lean` 的 `localLift`，`OrientationCover.lean` 的 `fixedMetric_on_patch`、`fixedMetric` | 选取端点不变分支，避免要求倍周期非退化。`PeriodicLift.lean` 另证 `periodic_lift_alternative`、`lift_periodic_dense_relative`、`lift_nondegenerate_dense` 和 `conjugateDirection_lift_iff` 等附条件命题 |
| Lemmas 4.8–4.9 | [ImmersedZero](../../formalization/Grassmannian/Geometry/Surface/ImmersedZero.lean)、[SquarePerturbation](../../formalization/Grassmannian/Geometry/GeodesicFlow/SquarePerturbation.lean)、`DegenerateJacobi.lean` 的 `jacobi_of_degenerate_return`、[countable_periodic_jacobi](../../formalization/Grassmannian/Analysis/ODE/PeriodicJacobi.lean)、`ExceptionalParameters.lean` 的 `square_countable_exceptions` | 沿轨保一阶数据，共形曲率变分，退化给 \(2T\) 周期 Jacobi 障碍。Lean 可用固定余向量而非右特征向量 |
| 泛型非退化近似 | `OpenReturns.lean` 的 `nondegenerateReturn_persists`，`GenericApproximation.lean` 的 `perturb_period`、`genericPeriodicApproximation`，`MarkedApproximation.lean` 的 `isGδ_markedApproximation`、`dense_markedApproximation` | 固定开命中集，避免其边界。更强版本控制标记时间 |
| 两个结论 | `GenericCriterion.lean` 的 `target_of_generic_input`，`GenericRigidity.lean` 的 `target_of_base_and_approximation`，`SequenceProof.lean` | 限制到原开子空间，唯一性蕴含所有满足底面假设的序列收敛 |


## 双轨道证明和独立局部定理

模块基准目录为 [Alternative/NoWidth](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/NoWidth/)。这一条链的每个步骤均为 A。附记 Theorem 1.1、Corollary 5.1 是附记自己的编号。后者对应正式论文 Theorem 1.3。

| 附记位置 | Lean 文件与声明 | 核查重点 |
|---|---|---|
| Lemma 1.2 | 上述 `genericPeriodicApproximation` | 同一残余集上每个已有周期向量可被非退化标记逼近 |
| Lemma 1.3 | `PairRelation.lean` 的 `generic_closed_limits`、`genericPairStable` | 一般命中关系的闭极限引理。实际 `PairStable` 只取两个固定初值及同一时间序列，允许时间无界 |
| §2 起点 | `Seed.lean` 的 `free_patch_of_failure`、`seed_of_failure`，`SeedPatch.lean` 的 `constant_of_no_seed`，`SeedRecurrence.lean` 的 `dense_recurs`，`SeedRecenter.lean` 的 `seed_at_regular` | 若唯一性失败则有无周期开片及正则复现截面。取局部分支后仍在底面的度量空间扰动 |
| Proposition 2.1 | `Strip/Normalization.lean` 的 `Seed.normal`，`Strip/Returns.lean` 的 `Panel.translation`、`Panel.period`，`Strip/Recurrence.lean` 的 `Panel.grid` 和 `strip_of_seed`，`Strip/Proof.lean` 的 `band_of_seed` | 接触坐标、两个回归、合法的整数格步进、共同频率、层参数仿射化。`Strip/Chart.lean`、`Pairing.lean`、`Deck.lean` 分别给出局部逆、接触配对和同层平移性质 |
| Lemma 3.1 | `PairLimits.lean` 的 `Band.pair_limit` 和 `Meeting.lean` 的 `Band.meet` | 同一时刻迫使共同平移，局部逆处理多重参数化 |
| 式 (3.2)–(3.3) | `FamilyStep.lean` 的 `step_smooth`、`action_step`，`Action.lean` 的 `Band.contact_step`，[UniformStep](../../formalization/Grassmannian/Dynamics/Contact/Band/UniformStep.lean) 的 `Band.uniform_step` | 单步提升和共形一阶变分。径向识别不改变基点 |
| Proposition 3.2 | `Iteration.lean` 的 `Band.iterate_bound`，[DiscreteDrift](../../formalization/Grassmannian/Dynamics/Flow/DiscreteDrift.lean) 的 `DiscreteDrift.affine_on_torus`，`Obstruction.lean` 的 `Band.affine` | 先固定 \(L\) 令 \(n\to\infty\)，再令 \(L\downarrow0\)。Haar 积分无需整数平移稠密 |
| §4 | `AffineSlice.lean` 的 `Band.center_density`，[Submersion](../../formalization/Grassmannian/MeasureTheory/Disintegration/Submersion.lean) 的 `compact_bound`，`TorusRank.lean` 的 `central_rank_loss`，`TorusDensity.lean` 的 `no_bounded_density_at`，`BandDensity.lean`、`NonAffine.lean`、`Obstruction.lean` 的 `Band.impossible` | 有界投影密度与 Jacobi 降秩导致的小面积像不相容 |
| Theorem 1.1 | [LocalIntegral](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/NoWidth/LocalIntegral.lean) 的 `dense_germs_of_pair_stability`、`constant_if_dense_germs`、`locally_constant_of_pair_stability`、`genericLocalIntegralRigidity` | 在开片上取具有局部光滑环境延拓的函数。环境延拓可由径向归一化获得。内部版本只检验光滑盘上的复合。允许轨道中途离开开片 |
| Corollary 5.1 | [Proof](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/Proof.lean) 的 `NoWidth.rigidity`、`theorem13_alternative` | 直接调用失败给出截面、接触带和不可能性。与独立局部定理共用证明引理，两个最终入口均不反向引用对方 |

[独立重放记录](verification/pure/PureReplay.log)覆盖无外部源文件的主定理及稠密集推论。早期阶段的[十三个根的联合重放](verification/final/Replay.log)同时检验局部定理、若干显式蕴含式和几何接口。

## 附记第 6 节

以下命题在各自写出的假设下均为 A。证明和符号见[两个低模](distribution-rigidity.md)。[正则性核对](verification/final/LowModeAudit.log)与[分布及投影核对](verification/final/DistributionAudit.log)分别检查 10 和 16 处声明。

| 数学内容 | 文件与声明 |
|---|---|
| 模分解、半锥、光滑误差下的输运 | [Analysis/Fourier](../../formalization/Grassmannian/Analysis/Fourier/) 的 `Split.smooth_defect`、`IsDistribution.translate_mod_smooth`、`IsDistribution.singularSupport_invariant`。 [Analysis/Microlocal](../../formalization/Grassmannian/Analysis/Microlocal/) 的 `IsDistribution.nonnegative_waveFront`、`IsDistribution.nonpositive_waveFront`、`Split.wave_transport_smooth` |
| Proposition 6.1 | [LowModeRegularity](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/LowModeRegularity.lean) 中 `Alternative.lowModeSingularSupport`。原登记的连通曲面特例，不要求单侧频谱 |
| Theorem 6.2 | [DistributionRigidity](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/DistributionRigidity.lean) 的 `oneSided_of_germ`、`lowModes_of_oneSided`、`even_distributions_of_projection`。[NoWidth/Distributions](../../formalization/Grassmannian/Paper/Theorem_1_3/Alternative/NoWidth/Distributions.lean) 的 `NoWidth.genericDistributionRigidity` 包括不可定向时的连通双盖 |
| Corollary 6.3 | 同一文件中的 `projection_injective_downstairs`、`genericProjectionRigidity`、`genericProjectionEmbedding`。任意边缘至多一个原像。专取归一化面积给出 `theorem13_via_distributions`，与原目标同型 |

## 可选的条件形式化

| 额外命题 | 文件与定理 | 等级 |
|---|---|---|
| 底面弱收敛、有限混合、未归一化光滑正和 | `SequenceProof.lean` 的 `theorem13_of_projected_sequence`，`GenericRigidity.lean` 的 `target_of_projected_mixtures`、`target_of_smooth_positive_sums` | A 的蕴含，实例化需提供序列或相应正和 |
| 单测试、逐测试稠密性、标量路径 | `SingleTest.lean` 和 `ScalarCriterion.lean` 的 `theorem13_of_single_test`、`theorem13_of_dense_tests`、`theorem13_of_dense_projected`、`theorem13_of_scalar_path` | A 的蕴含。见[分离与闭包](../../formalization/Grassmannian/MeasureTheory/InvariantMeasures/Separation.lean) |
| 可数临界值模型和连续谱 | [CriticalSelection](../../formalization/Grassmannian/Analysis/Calculus/CriticalSelection/)、`GeodesicSegments.lean` 的 `exists_segment_models` 及 `CriticalTestDensity.lean` 的 `theorem13_of_continuous_spectrum`、`theorem13_of_ray_minmax`、`theorem13_of_surface_widths` | A 的蕴含，真实宽度前提未在库内构造 |
| 源文献翻译、标记正和与等分布序列替换 | [GeodesicSourceTranslation](verification/GeodesicSourceTranslation.lean)、[MarkedBlocks](verification/MarkedBlocks.lean)、[MarkedSequence](verification/MarkedSequence.lean)、[WidthSourceTranslation](verification/WidthSourceTranslation.lean) | 验收目录中的独立 Lean 蕴含。曲面外部文献本身、Reeb 对偶的完整几何翻译不随这些测试获得形式证明 |
| 反例、经典核公式的保留意见、论文的直接分部积分与若干等价纸面证明 | [文献与交叉核查](sources/README.md) | C。正文和形式化数学结论一致，具体证明在若干位置不同 |

## 检查的边界

- [新增文件清单](verification/final/new-files.json)给出 128 个模块的 SHA-256。[依赖清单](verification/final/new-declarations.tsv)把 Lean 生成的辅助声明也列入，不能按行数统计为独立数学引理。新增 953 项 `thm` 中 950 项在所写类型下只用标准基础公理，三项触及旧登记。三项为 `theorem13_via_liStaffa`、`theorem13_via_genericJets` 及其辅助 `genericNondegeneratePeriods`。
- Lean 自动为 `DiscreteDrift.drift` 生成一个 `_unsafe_rec` 运行实现。[登记脚本](verification/register.py)核对图中除自身递归外无任何声明引用它，列为 `compiler`，不充当数学证明。证明闭包重放仍拒绝任何不安全或部分定义。
- [原入口回归](verification/final/regression.json)同时比较原四个根的可达数、项目声明集合及依赖指纹。[工作区源码审计](verification/final/audit.log)还核对原模块逐字未变、库根只增导入。正式论文和旧 Lean 证明均保留。
- 验收脚本中的 `run_cmd` 用于读取类型、遍历依赖和内核重放，不在新增数学模块中。源码扫描、声明依赖图、类型等价、空内核重放各自回答不同问题。形式化工作所验证的是项目的精确定义。数学论文表述与定义的对应另经人工审查。

