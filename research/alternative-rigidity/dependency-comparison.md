# Theorem 1.3 的依赖比较

## 比较口径

四个入口给出原始 [Target13](../../formalization/Grassmannian/Paper/Definitions/Theorem_1_3.lean) 的同一陈述。显式蕴含另带底面序列前提。表中统计类型、证明体及归纳结构的依赖，含私有声明及生成的辅助定义。局部首积分定理有不同的结论。

| 入口 | 项目声明 | 其中定理 | 实用项目模块 | 源码导入模块 | 常量含上游 | 实用登记项 |
|---|---:|---:|---:|---:|---:|---:|
| 历史 `theorem13` | 2,734 | 2,367 | 354 | 366 | 97,012 | 8 |
| 短证 `theorem13_via_liStaffa` | 1,583 | 1,376 | 208 | 270 | 81,208 | 1 |
| 双轨道 `theorem13_alternative` | 2,016 | 1,691 | 240 | 305 | 81,770 | 0 |
| 分布推论 `theorem13_via_distributions` | 2,022 | 1,695 | 238 | 306 | 81,776 | 0 |
| 显式蕴含 `theorem13_of_liStaffa` | 1,581 | 1,374 | 207 | 270 | 81,205 | 0，前提明列 |
| 局部定理 `NoWidth.genericLocalIntegralRigidity` | 1,607 | 1,325 | 177 | 302 | 75,127 | 0 |

短证与历史入口共用 1,337 项声明，历史分支独用 1,397 项，短证独用 246 项。相对历史入口，短证所需项目声明减少 42.1%。双轨道证明与历史入口共用 1,264 项声明，历史分支独用 1,470 项，双轨道证明独用 752 项。相对历史入口，双轨道证明所需项目声明减少 26.3%。分布推论与双轨道证明共用动力学工具。计数仅用于比较锁定环境内的依赖规模。

[逐项闭包](verification/final/closures.json)、[成对交并](verification/final/overlaps.json)、[模块计数](verification/final/modules.tsv)、[逐声明归属](verification/final/declarations.tsv.gz)和[最短依赖路径](verification/final/paths.json)可从[新图](verification/final/deps.tsv.gz)与[基线图](verification/baseline/deps.tsv.gz)复算。[回归记录](verification/final/regression.json)给出四个旧证明的依赖指纹。原验证器仍将原入口报告为八项输入。

独立构建只保留主入口的 305 个项目模块，见[实际公理输出](verification/pure/NoWidth.log)。

## 正式论文、历史项目和候选正文

| 数学作用 | 现有论文语义标签或编号 | 历史 Lean 分支 | 候选正文 |
|---|---|---|---|
| 主定理 | `thm:rigidity`，Theorem 1.3 | `Paper/Definitions/Theorem_1_3.lean` | 目标不变，§4.6 结束 |
| 支撑包含 | `prop:support`，Proposition 3.1 | `Lemma_3_1` | 沿用正文 §3，Lean 另证 `Alternative.supportInclusion` |
| 找到周期轨道 | `cor:negative`，Corollary 3.2 | `Corollary_3_2` | Lemma 4.1 对每个开片成立 |
| 正模分解 | `lem:positive-modes`，Lemma 3.8 | `Paper/Preliminaries/PositiveModes` | 式 (4.1)，正频部分的零模为零 |
| 局部正则性 | 原 Lemma 4.1 | `Lemma_4_1` | Lemma 4.2 只需光滑性 |
| 解析度量及横截同宿判据 | `prop:analytic`，原 Proposition 4.4 | `Proposition_4_2` | Proposition 4.7 换用非退化返回稠密开片 |
| 椭圆点附近的双曲周期 | 原 Lemma 4.7 | `Lemma_4_3` | 无此步 |
| 稠密性及解析逼近 | 原 Proposition 4.11 | `Proposition_4_4` | Lemmas 4.8、4.9 直接取得剩余性质 |

## 底面序列分支的依赖图

箭头从已知事实指向使用处。图中“见证”与“任意”是两个独立量词。

```mermaid
flowchart TD
  T["Jacobi 方程与余切输运"] --> S["在共轭方向上的光滑性"]
  F["任意可容许概率的正模与弱不变性"] --> S
  S --> P["支撑包含的 Lean 证明"]
  F --> P
  LS["Li–Staffa 的底面光滑测试定理"] --> W["见证序列的对称提升与弱聚点 ρ"]
  W --> D["共轭方向由周期向量逼近"]
  P --> D
  J["保留指定周期的共形扰动"] --> B["开命中集与 Baire 论证"]
  B --> N["周期向量由非退化向量逼近"]
  D --> C["在开片上微分为零"]
  N --> C
  S --> C
  L["不可定向时提升测度和选取局部分支"] --> C
  C --> G["一个常值胚"]
  G --> U["单侧频谱与流传播，任意可容许概率唯一"]
  U --> E["同一度量上任意底面等分布序列的全序列收敛"]
```

正式稿 §3 使用分布测试及三个时刻直接给支撑包含，独立于 §4。新 Lean 的支撑证明先对 \(F\) 用光滑正则性，再在支撑空隙使用严格符号与 Jacobi 障碍。该光滑性只用低模、弱方程、单边锥和共轭性。它没有使用周期密度。两种排序都不形成回路。没有调用本文 Theorems 1.1、1.2、1.3 或 1.4 的已证版本。

## 不经过底面序列的分支

```mermaid
flowchart TD
  A["光滑正模、局部分支和单侧延拓"] --> D["若唯一性失败，存在无常值胚的光滑首积分"]
  B["非退化周期逼近及固定度量判据"] --> U["若唯一性失败，存在无周期的共轭开片"]
  D --> S["正则复现点与横截盘"]
  U --> S
  S --> K["规范接触坐标、两次回归、无理斜率"]
  K --> T["共同频率的环面带，接触形式随层仿射变化"]
  P["同时观测两条轨道的泛型极限性质"] --> M["小扰动的两项位移之差收敛到零"]
  T --> M
  T --> V["保角变分的单步接触配对与一致误差"]
  M --> H["Haar 平均与底面测试均值的仿射性"]
  V --> H
  H --> L["中心环面的投影密度有界"]
  T --> J["共轭点迫使中心投影降秩"]
  J --> X["局部面积估计给出矛盾"]
  L --> X
  X --> Y["唯一性与任意底面等分布序列的提升"]
```

本分支不经过 `periodicDensity`、`supportInclusion`、`theorem13_of_liStaffa` 或谱量输入。它仍需区分周期向量和具有非退化标记的向量。在两类向量的闭包之外，另用复现、接触坐标和同时观测排除正则首积分。[推导](no-width-rigidity.md)给出证明及反例检查。[独立动力学结论](sources/LocalIntegral.md)还允许先取泛型度量，再任取共轭开片与满足端点不变性的光滑函数。

## 逐项核对被移除的工具

| 工具 | 旧证明中的位置 | 新证明如何处理 |
|---|---|---|
| Birkhoff 正规形、非零扭转、椭圆附近双曲周期 | 从椭圆轨道出发取得双曲轨道 | 任何一次无乘子 1 的返回都使微分为零。无需按椭圆和双曲分类 |
| 稳定流形定理 | 不变函数沿稳定与不稳定叶片恒定 | 横截面链式法则与连续微分 |
| 横截同宿交点及持续性 | 将叶片上的常值性扩大到开集，再保持到解析度量 | 短证用非退化返回稠密性。双轨道法另排除无周期开片上的正则首积分。隐函数定理只延续周期点 |
| 实解析逼近、解析嵌入 | 将光滑动力学结构转移到解析度量 | 共形局部扰动保持原参数曲线，Baire 论证仍在光滑空间 |
| 解析微局部正则性 | 解析度量上获得局部实解析首积分 | 光滑正则性。候选正文用角向分部积分，Lean 用普通光滑波前的传输 |
| 实解析恒等定理 | 在横截同宿的累积处传播 | 短证用稠密临界点，双轨道法兼用降秩矛盾。全局传播只用单边频谱、旋转及流 |
| 一般奇异支撑结论 | 旧 Lean 的 §3 支撑证明 | 按实际 \(u,F\) 独立证明普通光滑性 |
| 全阶非退化或更强的泛型 jet 结论 | 分支分类及一般位置 | 单个标记的共形扰动、可数例外参数及开命中集 |

原证明的解析正则性本身有大量已正式证明的内容。不能把它和旧证明的八项登记输入逐一对应。详见[旧解析模块核查](sources/old-analytic.md)与[实际公理记录](verification/final/OldAnalytic.log)。

### 静态导入为何仍命中旧文件

双轨道主入口的[源文件导入图](verification/pure/imports.json)没有任何 External 模块。它用新证的 [representsOn_of_local](../../formalization/Grassmannian/Analysis/Distribution/Locality.lean) 对测试函数的支撑作有限覆盖，在每次分割中取一个局部等于 1 的角向截断。支撑包含和等分布输入留在单独的短证分支。

短证源文件经 `SupportBridge → Lemma_3_1.JacobiObstruction → Lemma_3_1.Regularity` 间接导入 `External.SingularSupport`。取用的是角坐标与旧的局部构造。证明体闭包中没有 `externalSingularSupport`。这一点同时由[图路径](verification/final/paths.json)和[空内核重放](verification/final/Replay.log)检查。

`StableManifold.Change`、`SelectJetsFlowBox`、`Proposition_4_4.Persistence` 等目录中有可直接复用的坐标变化、光滑截面、度量插值、径向识别和隐函数工具。名称不能作为使用稳定流形存在定理、Birkhoff 定理或同宿交点定理的证据。[逐条复用表](verification/final/reuse.tsv)可供反查。保留这些导入使旧文件无需拆分。

## 显式前提的不同选择

| 证明形式 | 项目声明 | 外部数学内容 |
|---|---:|---|
| `theorem13_via_genericJets` | 1,499 | 旧 Li–Staffa 与泛型 jet 两项。仅作对照 |
| `Alternative.target_of_smooth_positive_sums` | 1,425 | 泛型非退化闭轨有限正和，需另给前提 |
| `theorem13_of_projected_sequence` | 1,576 | 泛型底面弱收敛序列 |
| `theorem13_of_single_test` | 1,592 | 泛型度量的逐测试上逼近 |
| `theorem13_of_dense_tests` | 1,615 | 每个光滑测试和误差的好度量稠密 |
| `theorem13_of_continuous_spectrum` | 1,712 | 同一谱值族的共形连续性、整数重数实现及共同渐近 |
| `theorem13_of_surface_widths` | 1,718 | 共同扫掠族的极小极大公式、闭轨实现及 Weyl 律 |

登记项为零的显式条件定理仅验证了从前提到原目标的推理。没有把存在某个谱列的命题当作定义。具体前提见[未决义务](external-obligations.md)。[双轨路线](no-width-rigidity.md)另作审计，主表单列该证明的实际闭包。
