# 数学核对底稿

原句、编号、页码和命题标签逐项见 [基线表](stage0/statements.csv)。下列索引给出论证依赖和使用范围，按证明顺序读。下文用 μ⁰、μ̄、νγ 分别简记原 Liouville 测度、概率和对称轨道测度，仅供核对。闭连通光滑曲面可非定向，除明言外均为光滑度量，泛性相对于所述开集的 C∞ 拓扑。

|基线锚点|条件、依赖与不可改的输出|调用|
|---|---|---|
|eq:liouville, eq:orbital, def:equidistribution|μ⁰=dA dθ 的质量 2πA，μ̄=μ⁰/(2πA)。νγ 给两向各 1/2，质量为全长，重走按重数。先合计后除以总长，底空间看 π 推前。|全文|
|lem:conjugate-open|完整轨道任意两时刻。非平凡法向 Jacobi 解简单零，固定时刻两侧符号在 C² 下持久。K 对流和反演不变。C 与 O=int N 的并开稠密，边界不作结论。|§3、§4、§6|
|def:admissible, lem:closed-graph|流全时不变、反演不变、投影为归一面积。径向 ρ 从固定束到变动束，弱收敛用逆映射推前。固定 t 一致流收敛，质量有界。P 紧且图闭，单点时全部子列极限一致。|两条 Baire 论证及 §7|
|lem:three-times, lem:jacobi-transport|s<t−<t+，Wronskian 为 1，B−>0>B+，A±<0。邻域中同三时刻，系数随向量光滑。Y 是切向拉回，ξ_t 是逆微分转置，w′ 负号。非零 ξ 消去 X 才保证非平凡。|支撑与解析性|
|lem:orientation-lift|双层等权而非任选一层，面积倍增，Π 推前还原。楼上唯一推出楼下唯一。|§3、§4、§7|
|def:fourier-modes, lem:fourier|定向。相对 μ̄ 的标量分布，双线性测试用 −k，C∞ 快降，η±=(X∓iH)/2。输运第 k 项来自 k∓1。|正频率及球面递推|
|lem:positive-modes|实 f，Xf=0、f₀=1、f₁=0；复 F=1+2∑正频。常值和一阶分别排除 −1 与 0，XF 与共轭导数频谱分离。条件概率给系数界 1，反演消奇数。|§3.4、§4|
|prop:support, cor:negative|所有 g 和 μ∈P。A≥0 且 π 周期，A(0)=0 可除以 sin²，二阶差分给 −V Im F≥1。流 −t 搬函数，+t 搬支撑，散度消去系数导数。非定向上提。C 中底均匀序列至少一条有共轭点，开集用 liminf。|§4.5 取得周期向量|
|lem:analytic|解析定向，正模局部一致 L∞ 有界，Xu=0。流盒降至二维，全单位余方向有限选时，同一 t 对全部 k 起效。相位导数 ≥min(1,c)，截断到 L 阶，求和丢一次衰减，L=n+4。|prop:analytic|
|def:weak-manifolds, lem:local-curves|截面保面积，乘子互逆。流的弱流形二维，截面局部曲线一维。c₀ 正向稳定、逆向不稳定；解析性与 C¹ 持久性分别使用。|局部刚性、延拓、提升|
|prop:analytic|闭连通定向解析，K 内双曲周期轨道且有横截同宿。u=(F−1)/2。先用返回交点与解析因子得局部常值，再用非负频率平移乘积及流和纤维旋转遍历全束，最后取零模。|prop:density|
|def:kupka-smale, thm:generic-dynamics|任意迭代排除 1，允许同轨道横截；非零扭转是额外结论，需核 Contreras 定理 C(i) 的光滑阶、射流及非定向范围。|§4.4、§4.5|
|lem:hyperbolic-cycles|椭圆无理、非零 b、图内周期点迭代非退化。s=q r²/2；一步 C¹ O(q^−3/2)，q 步 O(q^−1/2)。角度闭合，原始形式在圆盘正合，位移零均值。选 Θ_s δ′>0，迹>2，整周期留在小邻域。|prop:density|
|lem:cover-ks, lem:persistence, lem:analytic-approx|首返芽为一次或二次，横截上提，存在性在楼上用 CO。C² 度量给 C¹ 返回，有限时间稳定侧逆行、不稳定侧正行。底面解析逼近，再提升，毋须保留全局 KS。|prop:density|
|prop:density, thm:rigidity|外部底均匀分布与一般动力学先取交，再稠密逼近。固定距离坏集相对闭推出剩余。仅 C 内泛型，P 为单点，任意合格序列。|thm:main|
|lem:minimizing, sec:current|无共轭点时覆盖上唯一极短段；迭代排除较短竞争者。后续 χ<0。无向端点、相交线对有序，自交两次，幂有重数。非定向提升交数翻倍，投影权重减半。|§5、§6|
|eq:crofton-density, eq:crofton, lem:length-bound|同度量共端点的不同线不可相交，交替必交；异度量可多交故仅上界。μ⁰/(2π) 合两向，横密度 sinθ/π。i(c,Cg)=2L/π，i(Cg,Cg)=2A/π。Lh(Cg)≤∫ e^f dA 对 h=e^{2f}g。|短段下界和极大点|
|prop:angular|h_n→g 在 O，带权类→Cg、带权 ν→ν、投影 dA。先固定 s 令 n→∞，闭集上界保留下界。再在几乎处处 x 缩放，用闭邻域与反 Fatou。正偶模平方和消失，奇模靠反演。结论 μ⁰/(2π)，质量 A。|prop:selection|
|lem:unique-minimizer, eq:length-variation|O 开允许局部缩短竞争者；同像定重数。固定类弱连续；中心元位移排除 χ=0，覆盖排除 χ>0。双竞争不对曲线微分，s<0 换向。|§6.2|
|prop:selection, thm:individual|先任意固定 g∈O，类与权不随 t，−∣t∣² 迫使同一内点 t_n→0，导数右项 +2t_n。先有限测试再对角，常数控质量。除质量，再以开稠密交固定泛型度量。奇异性排除同像无限重复。|thm:main|
|thm:main, cor:closing-lemma|C 取交，O 用长度加权，固定前缀权重消失。泛型存在序列。任意 g、任意单位 z 用周期向量稠密与 F_j 一阶数据，g_j=F_j* h_j，周期正且不重标。|摘要和引言|
|cor:sphere, rem:torus|球面 η− 正模椭圆单射及实共轭，RP² 下降。平坦环面平行反向二点给反例。非正曲率高亏格另用 RRHW、Han。|§7.1 仅固定度量|
|§7.2|χ<0 且无焦点，有向单轨概率逼近。周期纤维存在不动点；目标概率几乎处处单点才给测度提升唯一。先小 δ 再大 L，误差对 k 一致；非定向投影保时间。|固定度量补充|
