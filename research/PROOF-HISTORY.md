# Theorem 1.3 的证明探索记录

2026-12-19 工作快照 · [整包存档](../archive/exports/rigidity-exploration-2026-12-19.zip)

正文计划只呈现一条完整证明。这个索引保留其他论证各自回答的问题、数学假设和验证范围。定稿路线仍待作者决定。正文编号以这一版的 [47 页阅读本](../output/manuscript-workflow/currents/final/main.pdf) 为准。后续若编号变化，可按定理陈述和 TeX 标签定位。

## 从一个问题读起

设正 Fourier 部分为 $u$。怎样从流不变性得到某个非空开集上的 $u=c$？

| 路线 | 最值得保留的推理 | 复读入口 |
|---|---|---|
| 一条双曲轨道与横截同宿 | 在实解析情形，同宿回返在稳定曲线上产生无穷多个聚集的零点。一元恒等定理把曲线上的常值性推广到截面开集。 | [原 Proposition 4.4](../overleaf/sections/04-rigidity/30-local-rigidity.tex) |
| 稠密非退化周期点 | 在回归不动点，$df_p(D_pP-I)=0$。非退化给出 $df_p=0$，稠密性和连续性再给出局部常值。 | [光滑证明笔记](literature-review/shortcut-rigidity.md) · [局部 Lean 证明](lean/PeriodicRigidity.lean) |
| 从曲面宽度出发 | 改变获得底面分布信息的方式。用宽度的变分、闭测地线长度实现和 Weyl 渐近替代直接引用底面等分布定理。局部刚性仍可采用上一行的机制。 | [宽度假设的精确陈述](alternative-rigidity/verification/WidthSourceTranslation.lean) · [条件定理记录](alternative-rigidity/verification/staged/Additional.log) |

第一条还给出针对固定解析度量的判据。一条横截同宿轨道与开集内稠密的非退化周期点是不同的输入。即使正文最终采用第二条，也应保留第一条的命题及证明。

### 回头读 Kupka–Smale 条件时

1. [寻找双曲轨道](../overleaf/sections/04-rigidity/40-finding-orbit.tex)区分了乘子非共振与额外的非零 Birkhoff 系数。后者控制椭圆点附近的扭转。
2. [同宿与双覆盖](../overleaf/sections/04-rigidity/50-density.tex)区分了交点存在和交点横截。提升后周期可能加倍。若一次回归的导数为 $-I$，一次非退化，二次却退化。原稿对全部迭代的要求已排除此例。

## 怎样读 Lean 验证结果

下表记录当时的[依赖审计](alternative-rigidity/verification/staged/audit.log)和[类型与公理检查](alternative-rigidity/verification/staged/CheckAlternative.log)。外部输入数只统计项目登记的未证结果。写进定理参数的假设另计。

| 声明 | 已登记的未证输入 | 结论边界 |
|---|---:|---|
| `theorem13` | 8 | 原证明，目标为 `Target13` |
| `theorem13_alternative` | 1 | 与原证明同型，仍依赖 `externalLiStaffa` |
| `theorem13_of_liStaffa` | 0 | 假设底面等分布，再推出 `Target13` |
| `theorem13_of_surface_widths` | 0 | 假设相应的极小极大性质、长度实现和 Weyl 定律，再推出 `Target13` |

存档中 `formalization/` 是当时的替代证明工作副本，包含原有证明及[新增模块清单](alternative-rigidity/verification/staged/new-files.json)中的 70 个模块。主仓库的 Lean 入口保存在包内 `baseline/Grassmannian.lean`。包内以 `SHA256SUMS` 核对文件，未打包工具链、依赖缓存或编译产物。工作区中的相对链接可能随其他任务更新，回看这一版时请使用包内文件。

## 分开复核的延伸问题

- [有向单条逼近](literature-review/shortcut-orbits.md)需要另选轨道。给原有对称序列逐条任选方向并不够。
- [固定共形类](literature-review/shortcut-conformal.md)需要在类内重新证明泛型性。逼近指定向量与保持它完全不动是两个结论。
- [实际自交判据](literature-review/shortcut-intersections.md)区分实际横截计数与同伦类交数。
- [椭圆轨道障碍](literature-review/elliptic-obstruction.md)讨论为什么平均和反向对称条件可能不可省。

上述推导均按研究笔记保留。核实适用假设、外部引文和独立证明前，不计入正式结论。更多背景见[文献复核总览](literature-review/README.md)。
