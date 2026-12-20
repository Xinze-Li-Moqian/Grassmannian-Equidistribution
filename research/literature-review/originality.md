# 原创性与已有结果覆盖范围的独立评价

[报告](README.md) · [定理对应表](theorem-map.md) · [核实程度分列的书目](bibliography.md) · [现有引文核对](bibliography-audit.md)

## 核心判断

截至 2026 年 12 月 19 日 UTC，排除[作者本人公开的同题草稿](https://yangyanglisite.com/math_papers/CLGE.pdf#page=2)后，本次核查的公开文献中，**没有找到假设与结论同时覆盖工作稿四条主定理中任一条全部范围的单篇定理**。这是有范围的检索判断。若干重要特例已有直接证明，§4 有能大幅缩短推理的既有工具。引言中对贡献最稳妥的描述是明确给出所选的度量类别、目标测度、轨道方向和权重，避免使用优先权形容词。下述评价分别针对现有文献、本稿现有论证和本次提出的推论。

| 结论 | 已有覆盖程度 | 原创性最有根据的落点 | 最需防止的夸大 |
|---|---|---|---|
| 1.1 | 全体黎曼度量中的泛型**底面**结果已知。接触形式中的泛型**相空间**结果已知。负曲率等固定情形已知更强单条结果 | 对任意闭曲面，在同一个光滑泛型黎曼度量下，对称提升按总长趋向归一 Liouville 体积 | 首个闭测地线等分布定理，或每条轨道独立等分布 |
| 1.2 | 低阶度量、一般向量场和更宽 Finsler 类各有结果。无共轭点曲面的指定初值结论可由旧文献导出 | 允许任意初始光滑黎曼曲面与指定单位向量，扰动仍为黎曼且在所有光滑半范数下趋零 | 任意维、支集可控、跟踪整段、固定原向量且仅用共形因子 |
| 1.3 | 球面上已有更强偶分布结论。遍历度量上 Han 给更强概率结论。BLP 给共轭区域的光滑性 | 无需 Liouville 遍历性，在有共轭点度量的剩余集上取得反向对称的唯一性。支撑定理对每个度量有效 | 解决负曲率所有维的 KKW 猜想、所有测度唯一、局部同宿不可积现象本身为新 |
| 1.4 | 负曲率、Anosov、无焦点或几乎处处唯一提升情形已有途径。单条计数 current 稠密本身已知 | 在无共轭点的**光滑内点**中，将端点数据与同一个附近度量的投影矩、角分布约束结合，最后固定泛型度量 | 已知非 Anosov 新例，或所有无共轭点度量均已解决 |

## 1　Theorem 1.1 落在哪两个已提出的问题上

[Burns–Matveev 8.3.3](references/01-closing.md#BM) 与 [Cristofaro-Gardiner 8.5(1)](references/01-closing.md#CG) 问相空间周期向量稠密。更贴近本文的是 [Contreras–Knieper–Mazzucchelli–Schulz，pp. 1699–1700](references/04-homoclinics.md#CKMS) 并列讨论接触体积能否由闭轨逼近及提升是否稠密。[Colin–Hryniewicz–Rechtman，p. 4](references/04-homoclinics.md#CHR) 将前者写作具体的 (G2) 障碍。四者用语不完全相同，1.1 同时提供以下内容。

* 每个非空开片的目标质量为正。反向仍是周期轨，故周期向量稠密。
* 第 $N$ 个平均就是正反两向周期概率的有限凸组合，符合 [CDHR](references/04-homoclinics.md#CDHR) 及 (G2) 的逼近语义。若要写成一列有向前缀平均，可按[整块控制](theorem-map.md)安排重复和顺序。
* 轨道对称化后的目标和加权口径明确，能直接与 [ES](references/05-currents.md#ES) 的固定型结果比较。两者的差别主要来自允许的曲线族。

[Li–Staffa](references/02-variational.md#LiStaffa) 和 [Liu–Liu](references/02-variational.md#LiuLiu) 各自足以给底面存在性。后一文对偶余球函数的讨论放在对称 Finsler 类。泛型接触形式的 [Irie](references/01-closing.md#Irie) 与 [De Rosa–Halavati](references/02-variational.md#DRH) 的各向异性超曲面结果分别放宽了接触形式空间或驻值泛函，无法通过限制泛型集或者将一列逼近的泛函替换成其极限来得到 1.1。

**必要限制有开放的例子**　[椭圆闭轨构造](elliptic-obstruction.md)在每个闭曲面的一片开集上同时排除单条和任意固定条数的逼近。配合本稿 3.1 甚至可排除固定条数的底面逼近。这个观察比平坦环面上的一个特例更能解释一般结果为何是序列平均。它是本次推论，尚未写入稿件。

## 2　Theorem 1.2 的精确历史定位

[Rifford Theorem 3](references/01-closing.md#Rifford) 同时给共形限制和邻近周期初值。其 Corollary 4 用近恒等微分同胚改成原初值，代价是失去共形限制。其后猜想要 $C^2$ 小的光滑度量扰动。工作稿 1.2 对光滑闭曲面给出 $C^\infty$ 逼近，因而包括该猜想的**二维光滑输入**版本。现有引言中这个限定可以保留。不应把它读作在以 $C^2$ 为初始正则性的完整空间中保存额外结构，或读作任意初值可由小的局部正共形变形精确闭合。

[Chen](references/01-closing.md#Chen) 的可逆 Finsler 结果同样允许准确指定方向，但扰动可以有高次偶方向依赖。[Pugh–Robinson §10](references/01-closing.md#PR) 已解释动向量场或 Hamiltonian 与动度量之间的落差。指明二次型限制比笼统说适用范围不同更清楚。

**实质的已有覆盖**　对无共轭点且 $\chi<0$ 的每个固定度量，[CKW0](references/03-orbits.md#CKW0) 已证明原流周期向量稠密，[Mamani–Ruggiero](references/07-strips.md#MR) 也给此推论。环面及 Klein 瓶由 Hopf 和有限覆盖处理。配合 Rifford 的一阶调整，1.2 在整个无共轭点分支已有短证，详见[定理表 §4B](theorem-map.md)。球面和射影平面的底面定理结合 BLP 也直接给泛型方向等分布，再得指定初值闭合。最需突出的是**不预设原度量的动力学**，尤其一般有共轭点时。

## 3　Theorem 1.3 和 §4 的优先性核查

### 已有结果能直接处理的部分

| 来自 | 可得什么 | 尚差什么 |
|---|---|---|
| [KKW Conjecture 3](references/06-projection.md#KKW) | 负曲率任意维的投影问题 | 是问题。负曲率与 $\mathcal C$ 不交 |
| [Flaminio](references/06-projection.md#Flaminio)、[BLP 2.2、5.2](references/06-projection.md#BLP) | 前者正曲率球面。后者论证给任意光滑球面，偶不变分布的投影决定性，双盖给射影平面 | 高亏格有全纯微分，逐阶核消失不能照搬 |
| [Han 1.1](references/06-projection.md#Han) | 完备定向有限面积、Liouville 遍历，投影均匀的一般不变概率唯一 | 稿件未给遍历性。[椭圆障碍](elliptic-obstruction.md) 排除从全体 $\mathcal C$ 的泛型遍历性出发的路线 |
| [RRHW 1.1](references/06-projection.md#RRHW) 加 Han | 闭定向高亏格、非正曲率。此类 §7 结论可直接引用 | 不能将非正曲率条件改为无焦点。无焦点时可检查 [Wu–Liu–Wang 的附加条件](references/07-strips.md#WuLiu) |
| [BLP 4.1、4.2](references/06-projection.md#BLP) | 不变分布低两模光滑，则整条含共轭对的轨道附近光滑 | 支撑、严格正性、解析正则性和全局常值均非其直接陈述 |
| [Contreras p. 770](references/04-homoclinics.md#Contreras)、[CO Theorem A、p. 4](references/04-homoclinics.md#CO) | 泛型椭圆点附近的双曲周期机制，以及给定双曲轨的同宿存在有直接前例 | 4.7 具有局部全周期控制，且不以同宿横截为其自身假设。投影唯一性还需处理分布 |
| [Moser 经 Cresson 2.1](references/04-homoclinics.md#Cress) | 二维截面上横截同宿妨碍非常值解析第一积分 | 4.4 只在 $\mathcal K_g$ 解析。要把局部结论传出该开集，还需单侧频率论证 |

Poincaré 对近可积系统的参数解析积分障碍和对同宿缠结的描述有不同原始出处。[卷 I §81 和卷 III §397](references/04-homoclinics.md#Poin) 不可互换。直接与 4.4 接轨的是二维局部解析零集的论证。保留现有局部除因子证明，明确标注其经典渊源即可。若论文侧重保留固定解析度量判据，不应仅因另一条路线短就删去它。

### 主证明可以大幅简化的地方

结合稿件 3.1 与一条底面序列，周期向量在 $\mathcal K_g$ 的每个开片内稠密。BLP 4.2 使所有待判定的单侧不变分布在那里光滑。对非退化回归 $P$，有 $da(DP-I)=0$，于是微分在稠密周期点集上为零，继而局部常值。稿件 4.4 末段的单侧传播即可收尾。此路线只需 bumpy 性和 3.1。无须构造双曲轨、同宿、解析逼近或以闭图将稠密再提升为泛型。[逐步证明](shortcut-rigidity.md)还核对了不可定向的二次回归。

这项发现**改变建议的证明组织，不构成已有定理优先覆盖**。如果删去 3.1，仍没有理由知道底面等分布会看见共轭区的每个开片。Björck 型角能量也不能从底面条件单独给出相交下界。另一方面，[Poisson 核的单侧导数与三时刻关系](shortcut-rigidity.md)可在 BLP 基础上独立得到 3.1 的严格正密度加强。

## 4　Theorem 1.4 及 §§5–7

**先把“已有方法可得”的范围写准。** 负曲率固定流对任意不变概率有单周期逼近。秩一非正曲率有平坦柱时，整个概率空间的普遍逼近会失败，但这不妨碍体积成为可逼近目标。无焦点且负 Euler 特征时，[GR 的商流定理](references/07-strips.md#GR)的保时性、条带可数、周期拼接，加区间不动点和几乎处处唯一提升，已足够给出 §7.2。此处应写为既有结构定理的推论。若只为这一目的，Mamani 可用于说明进一步推广的界限。[有向端点证明](shortcut-orbits.md)给不需商上时间估计的另一条途径。

**三个不能略去的缺口。**

1. [Ruggiero Theorem A–B](references/07-strips.md#Rug) 识别的是 $C^2$ 内点。已知 $C^2$ 内点包含于 $\mathcal O$。没有由此得到反包含，也没有核实到一个严格属于差集的具体例子。建议避免把 1.4 描述成已经建立了某类非 Anosov 例子的结论。
2. [Mamani](references/07-strips.md#Mamani) 的商流可拼接并能提升周期点。[CKW0](references/03-orbits.md#CKW0) 的全支撑和几乎处处扩张针对最大熵测度。两者都不保证给定 $\bar\mu_g$ 的商投影在原流上只有一个概率提升。稠密性、剩余性、满测度在此必须分开。
3. [Bonahon](references/05-currents.md#Bonahon) 给单条 current 的射线稠密。多条楼上直线可以有相同端点，因此这个稠密性在一般无共轭点时不能直接转回轨道概率。[Fathi–Flaminio](references/05-currents.md#FF) 给负曲率下的导数连续性，直接移用会越过几何假设。工作稿 6.2 的共同选参和 5.6 的角极值解决了这两个不同的缺口。

**不宜单列为新发现的成分**　[Bonahon](references/05-currents.md#BonahonCurrents) 已把长度与交数相连。[Lalley](references/05-currents.md#Lal) 有短弧相交菱形核，[Björck](references/05-currents.md#Bj) 给双角映射后单纤维的最大能量唯一性。§5 的具体组合需要处理变化的度量、可测的纤维概率、重数和相切，已有各局部结果未单独给出这一步。

### 两项可检验的加强

* 在 $\mathcal O$ 中，[每对周期端点的唯一性](shortcut-orbits.md)使单条有向轨道能任意逼近任意有限个周期概率的凸组合。故若 1.4 已成立，可在**同一度量**另外取有向单轨道趋向 Liouville 概率。这并未使用“所有端点几乎处处唯一”的猜测。
* 对已知底面投影的序列，观察实际横截自交次数，无需无共轭点。在本文的有序口径下，$D_n/\mathrm L_{h_n}(\gamma_n)^2\to2/(\pi\mathrm A_g)$ 与单条对称方向等分布等价，见[证明及限制](shortcut-intersections.md)。它没有把存在交叉下界的责任从 §5–6 移走。

## 5　建议作者优先复核的次序

| 优先级 | 事项 | 如果成立，对稿件的影响 |
|---|---|---|
| 最高 | [3.1 之后的光滑短证明](shortcut-rigidity.md) | 主定理 1.3 可与解析度量单轨判据分开，避免把长的同宿机制写成不可替代前提 |
| 最高 | [扭转型椭圆闭轨障碍](elliptic-obstruction.md) | 同时说明平均和反向假设的必要性，给两支分工一个直观的动力学理由 |
| 高 | [有向单轨加强](shortcut-orbits.md) | 明确 1.4 是否保留对称形式，§7.2 是否与它共用同一个提升判据 |
| 高 | [固定共形类的重做](shortcut-conformal.md) | 对每个预定共形类重建底面剩余集，连接两支可加强相空间平均及稠密性。仍未给一般指定向量的共形闭合 |
| 次高 | [§3 的严格正性](shortcut-rigidity.md)、[实际交数判据](shortcut-intersections.md) | 若保留原证明，可将二者视为独立后果。若只改引言，均无需添加 |
| 开放核查 | 无共轭点时非单纤维的 Liouville 质量，光滑内点是否等于 $C^2$ 内点 | 若其一有直接结果，可能明显缩短 §§5–7。现有检索不足以声称两问题已有肯定答案或已知反例 |

以上均为研究判断，不是修改指令。**未改定理、证明、Introduction 或书目源文件。**
