# Lean 复核与候选证明

这里保存独立的 Lean 4 工作区。所有文件以 [基线压缩包](../00-baseline/sources-and-history.zip) 中的 `formalization/` 为准。原始项目、缓存和论文未改。这里的编号 1.1–1.4 按基线原稿。

**结论。** 原四个目标的精确类型已重放，原证明分别可达 9、9、8、1 个带 `sorry` 的外部声明。将旧泛型底面等分布输入与旧光滑替代刚性组合，原全度量 1.1 和 1.2 的这类声明均降到 2 个。沿本轮共形变分路线可降至 1 个，并须另给三个显式宽度输入。沿本轮反向 current 路线，四个分支可以只用 Lean 标准公理核查**带假设的定理**。最新的 `Common.common_frozen` 证明同一个全空间稠密 $G_\delta$ 在所有允许的冻结共形族中稠密，并在该集合上同时给出可数实幂的全前缀等分布、非退化标记稠密与共轭分支的面积投影概率刚性。宽度、端点几何、逐模相交公式及族内原始周期泛型非退化尚未在 Lean 中全部构造出来。只有先核对各项有效输入，才能将这些条件推导用于曲面。详见 [外部输入清单](EXTERNAL-INPUTS.md)。

## 最新入口和量词

[AllPowers](proofs/Optimization/AllPowers.lean) 的 `Common.common_frozen` 在附带下文各项输入的前提下，实际证明了如下顺序。记 $G$ 为所有光滑度量，$F(r,K)$ 为 `Frozen r K`。存在**一个** $R\subset G$ 满足

1. $R$ 为稠密 $G_\delta$，对任意 $r$ 和任意满足 `ArcNull` 的闭集 $K$，$R\cap F(r,K)$ 在 $F(r,K)$ 中均为稠密 $G_\delta$。取 $K=\varnothing$ 即预定共形类。
2. $\forall g\in R,\ \forall Q\subset\mathbb R$ 可数，$\exists(\gamma_n)$ 为同一列有向本原周期轨道，允许重复，$L_n\to\infty$。每个 $q\in Q\cup\{0,1\}$ 均有
   $
      \sum_{j=1}^N L_j^q\to\infty,\qquad
      \frac{\sum_{j=1}^N L_j^q\mu^+_{\gamma_j}}{\sum_{j=1}^N L_j^q}
      \rightharpoonup\bar\mu_g.
   $
   翻转对称平均也对同一列和所有这些 $q$ 成立。Lean 的 `cumulative` 从 $0$ 编号，第 $n$ 项包含 $n+1$ 个观测，分母发散以 `Finset.range n` 记。并未声称同一列适用于全部实数。
3. 同一 $R$ 上非退化周期向量稠密。对 $g\in R\cap\mathcal C$ 有 $\mathcal P_g=\{\bar\mu_g\}$，且任意偶不变概率序列的投影趋于归一化面积时，原序列趋于 $\bar\mu_g$。

**与候选稿的差异。** 以上第 3 项只处理投影为面积的概率和相应极限，未机核任意给定投影的分布单射性。`Away.fixed` 对无共轭点相对内点给逐点 Liouville 有向收敛，`Away.all_even` 给另行取的相对残余集上的全偶目标结论。没有证明它们的剩余集合可由上述同一 $R$ 同时实现，也没有机核候选稿中无共轭点边界度量、定长窗口或任意奇部分的进一步加强。指定初值的结论另有端点微分输入，见下表。

## 基线

`Target11` 是残余度量上存在长度加权的**全前缀**对称轨道等分布。`Target12` 对任意度量和每个指定单位切向量，允许改变全部度量分量，要求新度量下原向量仍单位且正时间返回。`Target13` 在有共轭点开集求泛型唯一性，并将所有底面等分布的序列提升为对称的方向等分布。`Target14` 在无共轭点集合的全空间内点中求残余度量上的几何互异**单条对称**轨道收敛。

下列名称省略 `Grassmannian.`。计数按传递依赖图中实际含 `sorryAx` 的项目声明计，不是论文中的引文数量。

| 目标 | 基线 | 有效未证输入 | 可替换的已核查声明 |
|---|---|---|---|
| 1.1 | `theorem11` | 全部九项 | `Optimization.ambient11` 只用 LiStaffa、Bonahon |
| 1.2 | `corollary12` | 全部九项 | `Optimization.ambient12` 同前，原向量不变 |
| 1.3 | `theorem13` | 除 Bonahon 外八项 | `theorem13_alternative` 只用 LiStaffa。`theorem13_of_surface_widths` 显式假设三项谱输入 |
| 1.4 | `theorem14` | Bonahon | `Optimization.relative_individual` 改为相对内点，仍用 Bonahon |
| 固定度量 | `Surfaces.Alternative.fixedMetric_on_patch` | 无 | `Surfaces.Alternative.fixedMetric_on_patch_wr` 用 Wronskian 替代正解判据 |

`theorem13_of_liStaffa` 把既有底面定理作为显式参数，和 `theorem13_alternative` 使用原 `externalLiStaffa` 的逻辑层级不同。基线四条 `replayEq` 的标准公理输出仅重放命题类型，不替原证明消除未证输入。

## 本轮核查范围

以下名称如无另注均在 `Grassmannian.Optimization` 中。假设为连通、紧致、无边界的光滑黎曼曲面，未增加可定向性。`S` 配子空间光滑拓扑，`Slice r` 是所有 $e^{2u}r$ 的像。$C_S=S\cap\mathcal C$，$O_S=\operatorname{Int}_S(S\cap\mathcal N)$。用“宽度”指 [三项曲面谱输入](EXTERNAL-INPUTS.md#曲面谱)。用“端点”指 [EndpointData](EXTERNAL-INPUTS.md#端点与角分布)，只需在有关相对内点上提供。

| 结论和量词 | Lean 入口 | 需额外提供 |
|---|---|---|
| 每个共形类和固定全部度量 jets 的闭子族均为 Baire 空间，光滑度量空间第二可数 | `closed_slice`、`baire_slice`、`metric_second_countable`、`Away.closed_frozen`、`Away.baire_frozen` | 无 |
| 有共轭点，$\mathcal K_g$ 内某非空开片被非退化正返回向量的闭包覆盖，则所有 admissible 概率等于 Liouville 概率 | `Surfaces.Alternative.fixedMetric_on_patch_wr` | 只需所述固定度量条件 |
| 支撑包含 $\mathcal K_g$，包括不可定向曲面 | `Surfaces.Alternative.supportInclusion_wr` | 无 |
| $S$ 对所有光滑共形变化稳定，在 $C_S$ 的相对残余集上得到原 1.3 的两个断言 | `relative_rigidity` | 宽度 |
| 同一 $S$，在 $O_S$ 的相对残余集上得到原 1.4 | `relative_individual` | 基线 Bonahon |
| 每个预定共形类中泛型 1.1，亦适用于任意这样的 $S$ | `conformal11`、`relative11`、`relative_oriented11` | 宽度与基线 Bonahon |
| 预定共形类中泛型非退化周期向量稠密，每个初值均可由邻近初值在类内邻近度量上闭合 | `conformal_dense`、`conformal_nearby12` | 同上 |
| 每个预定共形类存在同一个残余射线集，每条此类射线对**类内所有**度量均能精确闭合对应单位向量，同时有非退化标记 | `residual_exact`、`conformal_exact12` | 前者需类内稠密好度量及局部端点微分输入。后者需宽度、基线 Bonahon 和该局部输入 |
| 每个 $g\in O_S$ 存在原始、几何像互异的**有向单轨道**概率趋向 $\bar\mu_g$。同一相对残余集上的每个偶不变概率都可如此逼近 | `relative_oriented14` | 端点 |
| 共形变化只需支持于闭集 $K$ 外且所有该族测地线对 $K$ 零停留时间，即得相对 1.3、逐点有向 Liouville、泛型全偶以及同一序列的有向和对称全前缀等分布 | `Away.relative_rigidity_off`、`Away.fixed`、`Away.all_even`、`Away.both` | 1.3 只需宽度。单轨道只需端点。全前缀需两者 |
| 在预定共形类中冻结 $K$ 上全部度量导数，得到上述全前缀结论、泛型标记返回稠密以及每个冻结度量上的邻近初值闭合 | `Away.frozen11`、`Away.frozen_dense`、`Away.frozen_nearby12` | $K$ 闭且所有光滑浸入弧的原像为参数零集。另需宽度与端点 |
| 固定度量下，实际有序横截交点集有限，计数与短窗口率相符。趋向 admissible 的任意概率序列的窗口率收敛 | `Windows.short_exists`、`Windows.count_rate`、`Windows.boundary_null`、`Windows.rate_limit` | 无 |
| 固定度量下，若有底面收敛，则实际有序自交数除以长度平方趋向 $2/(\pi\mathrm A_g)$ 当且仅当单条对称轨道概率趋向 $\bar\mu_g$ | `Windows.actual_iff` | 逐模相交输入 `SingleModes`、Liouville 窗口常数 |
| 单测试可任意避短，任意可数实幂同列的全前缀弱收敛、各个分母发散、单项长度趋于无穷 | `Drift.simultaneous` | `Drift.Tail` 与费用为正，见 [证明](SELECTION.md) |
| 每个周期点存在某个非退化标记，则几何轨迹至多可数，有界周期的全部迹包含于零面积闭集 | `Common.isolated`、`Common.countable_orbits`、`Common.sparse_of_countable`、`Common.some_of_primitive` | 无。原始非退化即可，不要求所有重复 |
| 同一全空间 $G_\delta$ 中的可数幂、非退化向量稠密、共轭分支的概率提升 | `Common.common_frozen` | 宽度、每族端点、每族原始周期非退化度量稠密。单求幂次时 `Common.every_frozen` 将最后一项换为每族 `Sparse` 度量稠密 |
| 一项测试、任意正费用、全部前缀收敛 | `Greedy.cumulative_of_single_test` | 每条无限序列总费用发散及单测试上界条件，见 [证明](SELECTION.md) |

表中关于一般 $S$ 的陈述给出的是残余集。若要推出稠密性，需 $S$ 的 Baire 性。共形类、冻结类、全度量空间及各自开子空间满足该条件。选择 `S` 与取相对内部的先后次序已经写入类型。没有把全空间残余集直接限制到共形类。

### 证明关系

```text
给定谱的三个性质
  → 相对单测试选择 + 保持标记的共形扰动 + 开命中集
  → 一个 admissible 极限的支撑在周期向量闭包内
  → Wronskian 支撑定理 → 非退化向量的闭包覆盖共轭方向
  → 光滑固定度量判据 → 相对 1.3 → 有共轭点分支的方向全前缀等分布

Bonahon + 基线无共轭点几何 → 相对内点选取附近度量 → 相对泛型 1.4
  → 加权平均 → 与上一分支在同一 S 内拼合 → 相对 1.1
  → 泛型标记稠密 → 邻近初值
  → 另给三参数端点方程 → 残余射线精确闭合

端点几何 + 逐模公式
  → 有向周期概率闭包凸性 + 双边指数比较 + 紧性与强分离
  → 同时匹配无向 current 与投影 → 翻转平均后由角能量确定
  → 在有向闭包中重选互异本原轨道 → 固定 Liouville 与泛型全偶
  → 与第一分支拼合 → 可冻结的全前缀版本
  → 固定参考球丛上的单测试开集，在每个冻结族中均稠密

原始非退化度量的族内稠密性 + 孤立标记 → 每族有稠密多的度量至多可数条闭轨
  → 短轨投影可被任意小面积测试覆盖 → 可同时取的全空间开条件
  → 与单测试集合相交 → 任意长度阈值下单测试 → 可数幂次同列选择
  → 再与全空间非退化向量稠密的 Gδ 相交 → 各族共同的 Gδ 和面积投影概率刚性
```

- [Wronskian.lean](proofs/Optimization/Wronskian.lean) 把向量 Jacobi 场化为法向标量方程。若 $j$ 无零点，任一两端为零的 Jacobi 解 $u$ 使 $u/j$ 的导数在内点为零。Wronskian 常数迫使该比值全程常值。[Cone.lean](proofs/Optimization/Cone.lean) 在微局部正则性中使用此法，[Gap.lean](proofs/Optimization/Gap.lean) 在支撑空隙上使用 $-V\operatorname{Im}F>0$ 再调用同一论证。[Direct.lean](proofs/Optimization/Direct.lean) 将它接入定向双盖和固定度量判据。沿新主结论实际依赖图检查不到旧 `positiveJacobiSolutions`。仍然使用 `indexCriterion` 证明共轭方向集的开性和流不变性，未由此声明完全消除了指标型。
- `fixedMetric_on_patch_wr` 中的标记只要求存在一个正时间且该次返回横向没有特征值 1。双盖上用两分支取局部不变芽，调用的是底面的返回刚性，不需要把第二次返回也断言为非退化。支撑包含只排除开集空隙，不能单凭此步推断密度逐点严格正。
- [relative14.py](scripts/relative14.py) 从基线提取需要保留的 14 段模块，逐处把“全度量开”缩至“沿相应共形类开”，同时追踪选出的度量确在原共形类中。`Core N` 表示每个充分接近 $g$ 且与 $g$ 共形的度量均在 $N$。`O_S` 映入 `Core N`，不主张一般反向包含。[差异文件](logs/relative14.diff) 可直接审阅，生成源码位于 `.work/generated/Optimization/Rel14`。
- [Selection.lean](proofs/Optimization/Selection.lean) 对泛型全偶使用**不变概率随度量延拓**再做反向比较。它与纸笔报告里直接对周期闭包取连续点的正向选择是不同实现。Lean 版本先在固定参考球丛上对所有不变概率的闭图取可数命中条件，再固定一个好度量，才让目标遍历其不变概率。不存在逐测度不可数次求交。
- [Frozen.lean](proofs/Optimization/Frozen.lean) 直接用图册中全部阶数的度量系数导数相等定义冻结族。未在 Lean 证明与所有阶对数因子平坦的定义等价。`ArcNull` 对任意全实线定义的光滑浸入检验 $[0,1]$ 上原像零测，足以处理每条测地线。冻结条件下没有应用会破坏零阶导数的常数缩放。
- [Count.lean](proofs/Optimization/Count.lean) 数参数圆上的有序横截参数对，重走按标记周期计。普通双点贡献 2。`Windows.rate_iff` 可用于平均概率的双抽样，含不同曲线间的互交项。本轮机器证明限于固定度量，未覆盖变化度量下的窗口极限。

## 复跑与检查记录

本次复核的 [计时](logs/timing.json) 来自日志创建和写完的文件时间。基线 632 模块 115443 行约 18 分 33 秒。新增 76 模块 8670 行中，59 个源码模块 6672 行由本目录直接维护，14 个是基线相对化生成代码，3 个来自锁定的 TauCeti。分两批冷编译，先编译 [72 个模块](logs/first72.log)，约 3 分 50 秒。最后四个模块使用前批核对哈希后未改变的依赖，在各自目标对象不存在的情况下编译，约 28 秒，见 [记录](logs/last4.log)。两批所有源码和扩展依赖键均已复核。[最终重放、证明图导出和审计](logs/final.log) 另用约 3 分 05 秒。图中 132401 个声明，扩展模块占 870 个，159 个命名目标及所有扩展声明均通过白名单检查。新增模块 0 条编译警告，0 个新增公理，0 个直接未证声明。落在历史未证声明上的两条链来自保留作对照的 Bonahon 与 Li–Staffa 路线。`Common.common_frozen` 的 95134 个可达声明中，扩展占 331 个，未证声明数为 0。

在本目录运行以下两行。需要本机原项目锁定的 Lean 工具链及 `formalization/.lake/packages` 下已编译的外部包。若 Lean 安装目录不同，可改 `scripts/rebuild.py` 的 `lean` 路径。只有通过原库检查后才可运行第二步。

```sh
python3 -B scripts/rebuild.py --jobs 2
python3 -B scripts/check.py --jobs 2
```

两步默认对本次对象重新编译。`--resume` 仅续跑或供新增模块使用，复用部分不能据此再计一次冷编译。默认不带该选项即可一次重建全部 76 个扩展模块。Python 使用标准库。`LEAN_PATH` 只含本目录的独立对象和依赖包，不加载正式项目的 Grassmannian 二进制。

1. [rebuild.py](scripts/rebuild.py) 检查归档 SHA-256、逐文件快照哈希、Lean 版本及每个包的 Git HEAD。原项目 632 个模块、115443 行均由基线源码重新编译。借用包的已编译对象，未另编译整套 mathlib/TauCeti，也未比对包的所有本地未提交改动。
2. [check.py](scripts/check.py) 从基线生成相对 1.4，以及从已锁定 TauCeti 的源码读取三个未预编译的第二可数性模块，保持原作者许可，仅改本地模块名和直接依赖。重新编译本轮扩展。运行原 `tools/Statements.lean`、扩展版 `tools/Graph.lean` 和基线 `tools/verify.py` 中的图检查函数。
3. 通过 `#check`、`#print axioms` 和证明项依赖图双重检查。对列入的目标，命题类型依赖闭包不得到达 `sorryAx`。证明项可达的未证输入须逐项与白名单相同。新模块禁止直接声明公理或引入 `sorry`、`admit`、`native_decide`。不能把所有新模块已被检查理解为每一条数学前提均已被构造。
4. 核查产物写入 [logs](logs)。`.work` 只保留可重建的解包目录、编译缓存和调试图，不属于交付源码。

| 核查证据 | 读取重点 |
|---|---|
| [build-info.json](logs/build-info.json)、[modules.tsv](logs/modules.tsv)、[build.log](logs/build.log) | 工具链、精确依赖版本、逐源哈希和原项目编译记录 |
| [statements.log](logs/statements.log)、[original-audit.json](logs/original-audit.json) | 原四个命题重放及历史证明图的有效未证输入 |
| [extensions.json](logs/extensions.json)、[extensions.log](logs/extensions.log) | 每个新模块的相对路径、行数、SHA-256、直接扩展依赖和编译记录 |
| [axioms.log](logs/axioms.log)、[proof-audit.json](logs/proof-audit.json) | 实际类型、标准公理、可达的每个未证声明 |
| [proof-links.tsv](logs/proof-links.tsv) | 在一组选定声明间的传递可达性，并非全部直接边 |
| [check-summary.json](logs/check-summary.json) | 最终核查统计 |

全部核查是对指定源码和依赖版本的结果，不是对排版后论文措辞或每项外部定理适用范围的自动认证。原有实解析、同宿及三时刻构造均留在基线中。

