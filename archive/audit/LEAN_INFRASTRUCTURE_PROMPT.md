# Lean 后续任务 · 整理文件，用 Tau Ceti 补全闭曲面论文的基础设施

上一轮收尾后再开始。先按学科整理现有证明，验证迁移，再直接补齐论文所需的数学结果。**首个数学验收点是从闭定向实解析黎曼曲面出发证明 Lemma 3.3。** 已经有坐标版的两个结论。下一步要从论文的对象构造出调用它们所需的数据。

按下面的顺序执行。每到一个验收点就记录可复现结果和未解决的最小命题，随后继续下一项，无需等待确认。若用户指定只做某一阶段，就以该阶段的验收点为终点。遇到前置困难时继续独立的证明，保留未闭合项。

只改 `formalization/` 内的源码、测试和文档。对照 `overleaf/sections/` 的陈述与 `paper/sections/` 的完整证明，按 label 核对，差异单列。保持 Lean、Mathlib、Tau Ceti 锁定版本。不要手改 `.lake/`、更新依赖、改动论文或 Git 索引、提交或推送。

## 交接基线

先读交接时最新的 `README.md`、`Checks.lean`、根导入和实际源码。以交接时的代码为准。对比所有本地 `.lean` 文件与根模块的传递导入，单独核对新增和未导入模块。按定理完整类型、实际编译和 `#print axioms` 更新交接清单。下表是已验证的起点，不限定后续新增成果。已完成的部分做回归测试，未完成的部分沿用原有工作。

| 已有接口 | 已经证明的内容 |
| --- | --- |
| `mem_chartAnalyticWaveFrontSet_iff_of_pullback`、`hasAnalyticRepresentative_iff` | 坐标域上的解析波前集变换、解析代表与纤维上无波前协向量的等价 |
| `SmoothMotion.pull_eq`、`FlowAtlas.invariant` | 从分布方程及相容的局部流推出局部、沿轨道的拉回不变性 |
| `SmoothMotion.inverse_variation`、`FlowAtlas.toOrbitCharts` | 逆微分演化与轨道数据的构造 |
| `AngularData.HasSurfaceFrame.brackets`、`MotionAtlas.ofSurfaceFrames` | 从底面的局部结构方程得到三个 Lie bracket 并构造 `FlowAtlas` |
| `MotionAtlas.analytic_time_maps` | 从解析向量场、解析换图和已有光滑流推出各时间映射在标记点解析 |
| `MotionAtlas.analytic_waveFront` | 曲面轨道的相容坐标数据下，Lemma 3.3 的两项结论 |
| `OrbitCharts.smooth_of_constant_real_part` | 在光滑轨道及正频假设下，实部局部为常数推出局部光滑性 |
| `integral_mode_second_vertical`、`modeDistribution_pairing` | 通过两次角向求导和可求和的原函数系数构造分布 |
| `hasSum_angularSeries`、`angularSeries_expansion` | 给定保体积的线性坐标识别及统一几乎处处有界的可测系数，证明测试配对收敛并得到正频展开 |
| `hardySeries_equation`、`hardySeries_singular` | 全部正频系数为 1 的例子满足几何级数恒等式，角度零处属于奇异支撑 |

迁移前从 `Microlocal/AnalyticAtlas.lean` 的 `MotionAtlas.analytic_waveFront` 逆向检查依赖。另查 `ModeCalculus.lean`、`SeriesPrimitive.lean`、`AngularSeries.lean`、`HardySeries.lean`、`FlatMotion.lean` 和交接时新增的后继模块。

**保留平直模型作为回归测试。** `FlatModel.motion` 和 `FlatModel.surface_frame` 在展开的角坐标中给出平直流和零曲率标架数据。`FlatModel.solves` 与 `hardySeries_singular` 一起说明，正频分布即使满足 $Xu=0$，仍可在 $\theta=0$ 处有奇点。该例含奇频，不能充当反向不变概率的正频部分。平直模型也不验证一般曲面换图或负指标情形。复用已写的例子后，回到 A 的曲面构造。

## 一、按学科整理，保持证明不变

1. 盘点所有本地 Lean 文件，包括未跟踪文件。保留可恢复的源码副本和迁移前的构建结果、公开声明与类型。保留未完工作，避免覆盖并行编辑。此阶段先做迁移，不混入新数学。
2. 在 `GrassmannianEquidistribution/` 内参照 Tau Ceti 的学科划分。按实际依赖放置文件，只建立有内容的模块。建议如下。

| 目录 | 归属 |
| --- | --- |
| `Analysis/Distribution/WaveFrontSet` | 分开光滑与解析结果，保留共用估计、拉回、正则性 |
| `Analysis/Fourier`、`Analysis/ODE` | 角频展开与 Abel 极限、Picard 论证与解析依赖 |
| `Geometry/Manifold/Riemannian` | 单位切丛、曲面标架、测地流、Jacobi 场、指标型 |
| `MeasureTheory`、`Topology`、`Geometry/MeasureTheory` | 概率分解、丛与商空间、varifold |
| `Dynamics`、`Geometry/GeodesicCurrents` | 局部流与不变性、双曲动力系统、geodesic currents |
| `Paper` | 论文特有定义、从具体曲面调用通用结果的证明、各节结论 |

3. 通用模块不得依赖 `Paper`。先移动文件，保留公开声明的名字和类型，按调用需要提供兼容导入。避免同义别名和过度抽象。更新根导入、`Checks.lean`、`Infrastructure.lean` 与 `README.md`，保留旧路径到新路径的映射。

**迁移验收**　用只含当前项目源文件和锁定依赖的独立构建目录验证新路径，排除旧的本地 `.olean` 掩盖错误。逐模块比对公开声明及类型，重跑基线测试，解释任何差异。完成后立即开始第二项。

## 二、从具体对象补齐证明

在 `formalization/INFRASTRUCTURE.md` 逐项记录论文 label、准确命题、上游声明、本地调用或证明、剩余假设和测试结果。查阅锁定版本的完整类型，优先直接调用已有定理，其次证明必要的转换，最后补证缺失的数学。`#check` 用于定位，完成状态需要实际调用。

### A · Lemma 3.3 的流形版本（`lem:analytic`）

按下面四步构造 `MotionAtlas.analytic_waveFront` 的实际输入。每一步都应产出可单独调用的 Lean 结果。

1. **曲面标架。** 在闭定向实解析曲面的局部构造正向解析正交标架 $a,b$。取 Levi-Civita 联络，令 $\omega(w)=\langle\nabla_w a,b\rangle$，$p=\omega(a)$、$q=\omega(b)$。由无挠性及曲率公式在坐标中证明
   \[
   [a,b]=-pa-qb,\qquad a(q)-b(p)+p^2+q^2=-K_g.
   \]
   优先检查 Tau Ceti 的 `IsLocalFrameOn.mextDeriv_connectionForm_eq_neg_sectionalCurvature`（`Metric/RankTwo.lean`）。核对截面曲率与论文的高斯曲率。实际构造 `SurfaceFrameAt`，再证明局部 `geodesicField` 确实生成测地流，$V$ 是正向纤维旋转，$H$ 与水平法向提升一致。复用已有旋转与括号计算。
2. **单位切丛与轨道。** 从 $S_gM$ 的角坐标、测地线完备性和光滑依赖构造 `MotionAtlas`。验证共同定义域、逆映射、时间零归一化以及同一时刻换图的 `overlap`、`frameOverlap` 和 `AnalyticOverlaps`。允许每段使用不同的固定目标图。证明 $K(t)=K_g(\gamma_{x,v}(t))$ 连续，生成场在各图解析。直接调用已有的时间映射解析性和流不变性证明。
3. **分布与余切坐标。** 从原文的 $Xu=0$ 和每张定向解析角坐标中已给定的正频展开得到 `SolvesAnalyticTransport`、`HasPositiveAngularExpansion`。保留每个紧集上的一致本质界。若直接使用原文的分布配对，毋须再由系数构造 $u$。若调用 `angularSeries_expansion`，须先局部化并证明与原分布相等。这里的 `MeasurePreserving e volume volume` 针对线性识别 $e:B\times\mathbb R\to E$，不能要求流形换图保体积。按测试密度核对 Jacobian、$2\pi$、频率 $k+1$ 和换标架相位。复用解析拉回等价，证明余切丛上的结论与坐标无关。
4. **原文定理。** 在任意 $(x,v)\in S_gM$ 调用坐标版，沿原测地线识别指标型，得到
   \[
   \operatorname{WF}_A(u)\subseteq\{((x,v),\xi):\xi(X)=0,\ \xi(V)>0\},
   \]
   并证明有紧支撑负指标变分的方向附近，$u$ 由解析函数表示。这里 $u$ 是满足原文假设的一般分布，不要求它来自概率测度。

**A 的验收**　在 `Paper` 中给出可编译的曲面定理及其调用测试。检查展开后的完整类型。除原文几何和分布假设外，调用方无需传入 `MotionAtlas`、`SurfaceFrameAt`、解析时间映射、流不变性或 Jacobi 演化。若仍需这些输入，明确列出未证的构造，只标为条件性结果。

### B · Lemma 3.1 的光滑版本（`lem:support`）

从闭连通光滑黎曼曲面和 $\mu\in\mathcal P_g$ 出发，共用 A 的光滑部分。这里要从测度得到正频分布，不增加实解析假设。先证明支撑不变和按归一化面积的纤维分解，再按下列步骤对接已有证明。

1. 对条件概率证明 $a_n(x)=\int e^{-in\theta}\,d\mu_x(\theta)$ 可测，几乎处处 $|a_n|\le 1$，$a_0=1$，反向不变性使奇频为零。
2. 把底图系数在图外延零，用 `angularSeries_expansion` 处理 $a_{k+1}$。证明局部级数在换标架后相容，拼成同一标量分布 $u$。按测试函数验证 $F=1+2u$ 的实部对应 $\mu$，不要求 Fourier 级数逐点收敛。
3. 从 $X\mu=0$ 推导模态递推，单独处理零阶与一阶端点，得到 $Xu=0$ 和 $XF=0$。仅有正频展开不能推出这两个等式。

调用 `OrbitCharts.smooth_of_constant_real_part`，无需先形式化一般 BLP 正则性定理。在支撑之外，$F-1$ 的实部为 $-1$，论文的 $u=(F-1)/2$ 的实部为 $-1/2$。按所选输入核对常数与输运假设。

通过空弧上的 Abel 极限得到 $V\operatorname{Im}F\le -1/2$，从几乎处处推广到轨道各点。由共轭点构造紧支撑光滑标量负变分，补齐从分段光滑向量场的转换。用 $j=-V\operatorname{Im}F$ 沿轨道得到正 Jacobi 解并导出矛盾。再用定向双覆盖处理不可定向情形。

**B 的验收**　仅从原文假设推出所有具有共轭点的完整测地线方向均在 $\operatorname{supp}\mu$ 中。不得把正频展开、正则性或负变分的存在留给调用方。

### C · 全文其余基础设施

按依赖顺序继续完成并在原文对应位置测试。包括负指标开放性、固定与变化度量下的概率极限、轨道概率和无向切线丛上的 varifold，解析唯一延拓、回归映射、横截同宿、黎曼度量的泛性与解析逼近，以及端点对上的 geodesic currents、交数、轨道选择、长度加权平均和 Baire 论证。单列仍需形式化的外部定理及准确使用位置。区分上游已有结论、实际完成的本地证明、条件性结果和未解决项。

## 每次验收与最终交付

- 在 `formalization/` 运行 `lake build`、`lake test` 和 `lake lean Infrastructure.lean`，显式检查默认目标遗漏的模块。检查上述回归项和各阶段最终声明的 `#print axioms`，公理依赖限于 `propext`、`Classical.choice`、`Quot.sound`。
- 禁止 `sorry`、`admit`、新增公理、`native_decide`、空实现或把待证结论移入结构字段。核对定理类型和具体调用，不能单凭公理检查判定数学范围。
- 用中文报告本次完成的最高层结论、声明位置、仍需的最小假设和实际测试结果。全文所需的每项基础结果都有经核验的调用且未证前提已消除时，方可报告全部补齐。
