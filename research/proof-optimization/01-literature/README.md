# 文献定位和本轮新增来源

正式稿原背景的[系统综述](../../literature-review/README.md)、[按主题书目](../../literature-review/bibliography.md)、[逐定理对应](../../literature-review/theorem-map.md)和[原始核验记录](../../literature-review/verification.md)保持独立。本轮优先重读影响假设、量词及证明替代的资料。以下索引把原始定理、本文推论和待解决事项分开。

| 方向 | 本轮证据与定位 | 对本文的实际约束 |
|---|---|---|
| 宽度、闭合、共形非退化 | [宽度来源逐篇表](weyl-sources.md)的 §§1–3，含原文定位、方法、版本、假设。核心为 [LMN 1.1](https://doi.org/10.4007/annals.2018.187.3.7) 与 [CM 1.2、2.4](https://www.numdam.org/item/10.1007/s10240-023-00141-7.pdf#page=2) | A。模二曲面宽度的实现与渐近。选临界配置、保留 jets 和获得公共余集均为额外论证 |
| Almgren–Pitts、Allen–Cahn、ECH、各向异性和 Finsler | [同表 §§1、2、4](weyl-sources.md)，尤其 [De Rosa–Halavati 1.2–1.4](https://arxiv.org/pdf/2610.18599v2#page=3) 及 [Li–Staffa 1.1、Remark 1.6](https://arxiv.org/pdf/2205.13694v3#page=6) | B/C。可变方向的泛函提供更丰富的测试。普通黎曼一阶矩只到二次谐波。移动临界曲线的二阶响应有独立反例 |
| Fourier、投影刚性 | [逐式审核](../04-independent-audit/fourier-review.md)，[BLP](https://doi.org/10.1112/jlms.12894) Theorem 4.1、Corollaries 4.2–4.3、Proposition 4.7；[Han 1.1](https://arxiv.org/pdf/2611.18817v1#page=3) | A 为 BLP 特例及技术，正文局部重证。B 为 Han 的遍历 Liouville、面积投影、无需翻转对称。不能直接推出本文一般偶分布的单射性 |
| 负曲率与非正曲率、熵 | [Rodriguez Hertz、Rodriguez Hertz、Wu 1.1](https://arxiv.org/pdf/2610.27697v2#page=1)，[熵与正体积分量](currents-bibliography.md)第 4 节 | B。上述预印本要求闭、负 Euler 示性数、非正曲率、$C^{3+\mathrm{Lip}}$。与 Han 合用可处理重合特例。不能越过曲率边界 |
| Current、曲线族及角律 | [有向稠密和相交公式核查](currents-bibliography.md)第 1、3 节。[EPS §3.4](https://arxiv.org/pdf/1612.05980v1#page=14) 或 [CS Prop. 2.4](https://www.numdam.org/item/10.5802/jep.14.pdf#page=7) 作用于辅助双曲面。[ES 1.1–1.2](https://doi.org/10.1017/etds.2021.166) 固定拓扑型，[Pollicott–Sharp 1–2](https://warwick.ac.uk/fac/sci/maths/people/staff/richard_sharp/p2/intersect.pdf) 给典型角律 | A 为有向逼近。B 为曲线计数和统计。方向概率、对称概率、长度和和计数平均分别处理。角律取有序参数对，常数与无序计法相差二倍 |
| 无共轭、无焦点及商流 | [边界和外部输入](currents-bibliography.md)第 2 节，[商流原文定位](../03-alternative-proofs/quotient-windows.md)。[Schröder Part II 1.3](https://arxiv.org/pdf/1409.1813v1#page=3) | A 仅用于 BA 扩展。极小射线只沿子列接近，反向同端射线估计是独立输入。周期向量稠密、商流 specification 都不独自保证所要的提升 |
| 平坦柱与极端线 | [Mella v3，定义 A 和 p. 3 的两个问题](https://arxiv.org/pdf/2509.04916v3#page=3)，[Coudène–Schapira 7–8](https://arxiv.org/pdf/1004.5272v1#page=6)，[逐项比较](../04-independent-audit/strip-review.md) | B。平坦柱横向穿越障碍已有。补篇补充实际闭包、充分性、一般周期条带的剖面。对 Mella 两问的结论限于闭非正曲率负 Euler 示性数曲面 |
| 同宿、扭转和可指定的长度 | [CO Theorem A](https://arxiv.org/abs/2205.14848v2)，[Contreras pp. 767–770](https://doi.org/10.4007/annals.2010.172.761)，[Gogolev Prop. 3.1](https://arxiv.org/abs/2610.31823)，[Petkov–Stoyanov](https://arxiv.org/abs/1008.4308)，[独立复算](../04-independent-audit/distinct-review.md) | A 只在去重复补篇使用前两项。后两项为 B/C。体积保持情形的高阶展开不直接代入局部 Reeb 返回，本文从接触原函数推导修正。规定窗口里有逼近某个目标的轨道不等于窗口中全部轨道的计数 |
| 椭圆反例 | [KKPS Appendix C](https://arxiv.org/abs/1911.04363v1)，[直接核验](../04-independent-audit/elliptic-review.md) | A 只用于详稿椭圆开集命题。需三阶 jet 的扭转与四阶非共振。可积环面反例本身无需 KAM |

## 版本与书目管理

[新增、重排条目源](candidate-bibliography-additions.txt)配合[构建脚本](../08-final-report/assemble_bibliography.py)从冻结源取既有条目，按实际引用输出[详稿书目](../07-optimized-manuscript/references.tex)。[精简稿](../07-optimized-manuscript/compact/references.tex)独立编译。正文按引用筛选，D 类文献留在前期专题和本轮专题中。新旧键差集保存在[逐稿数据](../08-final-report/checks.json)。其中 RRHW 改名 RHW，仍是同一篇 v2。原 41 条中实际替换或移出 12 篇，新增不同作品详稿 21 篇、精简稿 18 篇。三个补篇各自列出所用证据。

A 表示实际输入，B 表示紧邻结果，C 是历史或方法背景，D 是仅作边界说明的工作。对已出版文章，尽量以出版元数据结合可访问正文核查；分篇、作者版及 arXiv 版的页码或编号按对应版本标注。Han、RHW、De Rosa–Halavati、Gogolev、Mella 等所用版本按预印本处理。没有取得原页、只确认版本信息或借助后继论文的情形已在专题中列出。未把全库题录排重当作每本历史著作的逐页核验。
