# 定理、证明输入与文献对应

[报告](README.md) · [工作稿阅读记录](01-manuscript.md) · [主题书目](bibliography.md) · [原创性评价](originality.md)

以 47 页阅读本的标签为准。下文“直接”列陈述稿件实际用法。“比较”列含相似命题或可换用输入，不将它们计为现证明的逻辑前提。每个文献链接通往包含原文、页码、编号与核验边界的条目。

## 1　四个主结论

设 $S_N=\sum_{j=1}^N\mathrm L_g(\gamma_j)$，$s_\gamma=\nu_\gamma/\mathrm L_g(\gamma)$。全文的 $M$ 闭、连通、光滑、二维，允许不可定向。泛型取光滑拓扑。

| 工作稿 | 精确对象 | 直接证明链 | 最需要放在一起比较的结论 |
|---|---|---|---|
| **Theorem 1.1**，p. 2，(1.2) | 全空间泛型 $g$，存在非平凡序列，$\sum_{j\le N}\nu_{\gamma_j}/S_N\to\bar\mu_g$ | $\mathcal C$ 上取 [Li–Staffa 1.1](references/02-variational.md#LiStaffa) 或 [Liu–Liu 1.4](references/02-variational.md#LiuLiu) 与稿件 1.3 的共同剩余集。$\mathcal O$ 上用 1.4。Lemma 2.1 与 §6.3 拼接 | [Irie 1.1、1.4](references/01-closing.md#Irie) 为更大接触形式空间。[MNS](references/02-variational.md#MNS) 控制二阶矩。[DRH](references/02-variational.md#DRH) 改变被积函数。[CKMS](references/04-homoclinics.md#CKMS) 的问题和 [CHR (G2)](references/04-homoclinics.md#CHR) 可由本文回答 |
| **Theorem 1.2**，p. 2，(1.4) | 每个 $g$ 与 $z=(x,v)\in S^gM$，存在 $g_j\to g$ 光滑、$(g_j)_x(v,v)=1$，使 $z$ 在 $g_j$ 下周期 | 1.1 极限全支撑，径向同一，§6.3 采用 [Rifford Corollary 4](references/01-closing.md#Rifford) 的一阶调整 | [Pugh–Robinson §10](references/01-closing.md#PR) 的扰动限制。[Chen 1.1](references/01-closing.md#Chen) 在 Finsler 类闭合。[Irie 1.5](references/01-closing.md#IrieDensity) 给底面稠密。[CKW0](references/03-orbits.md#CKW0) 已处理无共轭点的关键部分 |
| **Theorem 1.3**，p. 3 | $\mathcal C$ 中泛型 $g$，每个流与反向不变且投影为归一面积的概率都等于 $\bar\mu_g$。故每个底面等分布序列的对称平均收敛 | §§2–4。存在一条底面序列提供周期点。3.1、4.1、4.4 为内部关键步骤。外部 [BLP](references/06-projection.md#BLP)、[Han](references/06-projection.md#Han)、[Contreras](references/04-homoclinics.md#Contreras)、[CO](references/04-homoclinics.md#CO) 分工见下 | [KKW Conjecture 3](references/06-projection.md#KKW) 要负曲率且无反向要求。[Han 1.1](references/06-projection.md#Han) 要 Liouville 遍历。球面由 [BLP Lemma 5.2](references/06-projection.md#BLP) 直接包含。一般情形有[短证明](shortcut-rigidity.md) |
| **Theorem 1.4**，p. 3，(1.5) | $\mathcal O=\operatorname{Int}_{C^\infty}\mathcal N$ 中泛型 $g$，存在几何互异 $\gamma_j$ 使单条 $s_{\gamma_j}\to\bar\mu_g$ | [Bonahon 1986](references/05-currents.md#Bonahon)、[Bonahon 1988](references/05-currents.md#BonahonCurrents)，5.5、5.6、6.1、6.2，最后相对 Baire。可取本原 | [Sigmund](references/03-orbits.md#Sig)、[CSH 3.2](references/03-orbits.md#CSH) 给双曲情形。[GR](references/07-strips.md#GR) 处理无焦点。[Ruggiero](references/07-strips.md#Rug) 的内点为 $C^2$。[ES](references/05-currents.md#ES) 固定拓扑型时极限完全不同 |

**不能倒用的箭头**　对 $\mathcal C$ 的证明，原稿在推出 1.1 **之前**就需要存在一条底面序列。不可改由 1.1 得到 (G2)，再用以 (G2) 为前提的 CHR 同宿定理去证 1.3。1.4 也未在 $\mathcal N$ 全部固定度量上断言。两开集交集为空，边界由稠密逼近处理 1.2，不能据此把 1.1、1.3、1.4 逐个延伸到边界。

## 2　依证明顺序核查

| 页、位置 | 稿件需要的输入 | 外部定理、技术来源及限度 |
|---|---|---|
| 5–8，2.1–2.5 | 零点横穿，径向比较，固定时间流连续依赖，基测度闭图 | 基础 Jacobi 方程、ODE、紧空间弱紧性。新出现的唯一专门存在输入是 Remark 2.3 引两条底面定理。平行于[无共轭点开性讨论](references/07-strips.md#Rug)，无需 Anosov |
| 8–11，3.1–3.4 | 位置投影正确的概率在共轭区域不能空缺。三时刻中两时刻取在一个共轭时刻两侧 | 正系数组合与 $Y_t=(\varphi_t^g)^*V$ 一起作用于不变分布，见[工作稿](../../overleaf/sections/03-conjugate-points/20-transport.tex)。与 [BLP 4.1–4.2](references/06-projection.md#BLP) 的特征方向几何相关，BLP 只排除奇性 |
| 11–16，3.5–3.8 及 3.1 末证 | 等分双盖，概率分解，偶模递推，单侧不变分布，支撑空缺中的符号不等式 | [Chang–Pollard 1、2(iii)](references/06-projection.md#ChangPollard) 给条件概率。[BLP §§2、4](references/06-projection.md#BLP) 和 [Han §2.3](references/06-projection.md#Han) 解释单侧方法。原文献未用本文相同的缺口二阶差分和三时刻正关系来得 3.1 |
| 16–18，4.1 | 度量解析时在 $\mathcal K_g$ 有解析代表 | 用角向非驻相、Jacobi 评价方向与解析截断估计。BLP 4.2 给的是 $C^\infty$，不能作为解析性引用。若只为 1.3 则光滑已够 |
| 18–21，4.2–4.3 | 局部 Poincaré 截面、双曲不动点曲线、参数持续性 | [Abbondandolo–Majer §§1–2](references/04-homoclinics.md#AbbondandoloMajer) 的序列空间方法。光滑度量族的连续依赖和解析度量时曲线的解析性在稿中分开建立 |
| 21–23，4.4 | 闭连通定向解析曲面，一个含共轭对的双曲周期轨道有横截同宿，推出 $\mathcal P_g$ 单点 | 局部消失机制见 [Moser](references/04-homoclinics.md#Moser)、[Cresson](references/04-homoclinics.md#Cress)。新需核对的是解析域确实覆盖累积点与相关分支，及如何把局部常值传播给全局**分布**。不能简单把 [Poincaré](references/04-homoclinics.md#Poin) 的参数不可积结论直接代入 |
| 23–29，4.5–4.7 | Kupka–Smale、非共振与扭转，椭圆点附近找双曲闭轨 | [Contreras，pp. 763–770](references/04-homoclinics.md#Contreras) 有直接局部思路。用 Theorem C(i) 和证明中的 jet 条件。Theorem C(ii) 本身仅说明存在双曲集。[CO p. 4](references/04-homoclinics.md#CO) 同样讨论局部逼近 |
| 29–33，4.8–4.11 | 双盖、指定轨道同宿、持续性、解析逼近、剩余性 | 先提升非退化和横截条件，再对提升度量应用 [CO Theorem A](references/04-homoclinics.md#CO)。隐函数定理保存这条轨道及一次横截。[Whitney §8](references/04-homoclinics.md#Whitney) 提供底面处理。最后闭图配合稠密性，不需要解析度量剩余 |
| 33–35，5.1–5.3 | 无共轭点给最短性，辅助双曲边界、单条加权计数 current 稠密、交数连续 | [Bonahon 英译 4.4、4.5](references/05-currents.md#Bonahon) 及 [1988 p. 143](references/05-currents.md#BonahonCurrents)。一般性依赖曲面分类、辅助双曲度量存在和覆盖理论。工作稿另处理不可定向和单侧迭代 |
| 35–37，5.4–5.5 | 端点参数化、局部 Crofton、跨度量比较 | 双渐近与交织对照 [Green](references/07-strips.md#Green)、[CFF §1](references/05-currents.md#CFF)。与 [Bonahon 14、15](references/05-currents.md#BonahonCurrents) 的归一化相差 $2/\pi$。[FF](references/05-currents.md#FF) 的光滑求导在负曲率假设下才可直接用 |
| 37–39，5.6，(5.6)–(5.7) | 有序交数强迫短段相交下界，投影给上界，纤维 Fourier 极值 | [Lalley 2.2](references/05-currents.md#Lal) 有短弧菱形核。[Björck 4](references/05-currents.md#Bj) 已给单纤维极值。[本次双向推导](shortcut-intersections.md)说明两者尚缺测度极限的信息。此处不用 Liouville 遍历 |
| 40–41，6.1 | 类中唯一代表、光滑拓扑下连续、标记长度导数 | 小共形缩短配合所有代表都最短。双侧竞争曲线给一阶导。[Hopf](references/07-strips.md#Hopf) 对环面可直接给平坦性，但稿中用中心元自证无内点 |
| 41–43，6.2 及 1.4 | 在同一附近度量上选一条曲线，同时匹配多个底面矩，再固定度量 | 单条 current 逼近，(5.5) 上界，内点极大和 Baire。与 [MNS](references/02-variational.md#MNS) 的有限矩选择相通，但此处有可微的单一标记长度，故不用多个临界对象的凸组合 |
| 43–44，6.3 | 两开集拼接和一阶调整 | 轨长有统一正下界，长度加权平均收敛。[Rifford](references/01-closing.md#Rifford) 的方法保证准确初值，后一步本身不提供新周期向量 |
| 44，7.1 | 球面、射影平面、平坦反例、非正曲率高亏格 | [BLP Lemma 5.2](references/06-projection.md#BLP) 和双盖给前两者。[Flaminio](references/06-projection.md#Flaminio) 为正曲率史料。[RRHW](references/06-projection.md#RRHW) 与 [Han](references/06-projection.md#Han) 合用给最后者 |
| 44–46，7.2 | 无焦点，$\chi<0$，固定 $g$ 的**有向**单条逼近 | [GR 3.7、3.8、5.1、6.4](references/07-strips.md#GR) 与 [Mamani 6.1、p. 19](references/07-strips.md#Mamani)。可只用 GR 及紧区间不动点。时间误差和零测度已[逐项核对](references/07-strips.md)。另有[端点证明](shortcut-orbits.md) |

## 3　九个常见混淆的检验

| 命题 | 成立的推论 | 边界或反例 |
|---|---|---|
| 底面稠密 | 每个非空盘被某闭轨访问 | 固定方向的平行闭线就能做到。由指定族的底面信息不能恢复该族的相空间性质 |
| 周期向量稠密 | 底面稠密，也可用度量拉回调整指定初值 | 开片的访问时间比例没有下界。不能据此断言某个全支撑概率在周期概率凸包里 |
| 底面等分布 | 任意对称切向极限在 $\mathcal P_g$ 中 | 平坦环面的水平线族即使投影正确仍可漏掉开角窗 |
| 流不变且反向对称 | 方向测试可约化为偶函数 | 不保证纤维均匀。仅二阶方向矩也不够，等权两条正交直线给二阶矩各向同性、第四模非零 |
| 平均对称等分布 | 可重新排成有向平均。另给 [CDHR](references/04-homoclinics.md#CDHR) 的凸组合输入 | 原序列逐条任意取向未必可行。平坦环面可以平均但没有单条等分布 |
| 单条有向等分布 | 同一列对称后仍等分布，故其前缀长度平均等分布 | 反推需要额外输入。遍历极端性或周期端点唯一性是两种不同的输入 |
| $\mathcal P_g$ 单点 | 每个已满足底面条件的同权重序列方向正确 | 不能由此产生序列。标准球面大圆不可能逐条趋向 Liouville，虽然偶测度唯一 |
| 最大熵测度唯一 | 若已证明某极限熵最大，则该极限唯一 | 非常曲率的闭无共轭点高亏格曲面上，它连面积投影都没有。见 [Katok 与 Freire–Mañé](references/03-orbits.md#FM) |
| 光滑泛型与开条件 | 剩余集可限制到任意非空开集。持续性可将一个严格误差界延展到邻域 | 不会自动限制到给定共形类、可逆 Finsler 子类或无共轭点的闭边界。每个误差界可开，不表示极限性质开 |

## 4　可直接使用的推论与证明

### A　1.1 中的方向平均可改为一列有向轨道

令 $m_\gamma^+$ 表示沿一条定向闭轨的单位时间概率。设 (1.2) 已成立。前 $n$ 条各取正、反两个方向，作为完整块 $B_n$，总长 $b_n=2S_n$。该块的有向长度平均就是第 $n$ 个对称前缀平均。因此，以下三项分别有确切的解释。

1. 每个原前缀平均已是有向周期概率的有限凸组合，两定向的系数各 $\mathrm L_g(\gamma_j)/(2S_n)$。由接触形式 $\lambda_{(x,v)}(w)=g_x(v,d\pi(w))$ 的测地流识别，接触体积按概率归一等于 $\bar\mu_g$。所以 [CHR (G2)](references/04-homoclinics.md#CHR) 不需重排。需要非退化等别的假设时，必须额外说明。
2. 要让**全部**有向前缀收敛，在阶段 $n$ 重复 $B_n$ 足够多次，使累计长度 $W_n\ge n b_{n+1}$。截至任意完整块的平均由收敛块平均作长度加权得到。处于阶段 $n\ge2$ 中间的不完整块贡献至多 $2\|F\|_\infty b_n/W_{n-1}\le2\|F\|_\infty/(n-1)$。可将幂拆成相同本原轨重复。只把原序列逐项插入反向，在 $L_n/S_n$ 不小时会缺中间前缀估计。
3. 若目标 $\bar\mu_g$ **另有遍历性**，甚至不必重排即可找到有向单条子列。把第一项的凸组合视为不变概率空间上的离散概率，每个弱极限的重心都是 $\bar\mu_g$。遍历概率是极端点，重心表示只能是其点质量。具体而言，一旦某个连续测试积分非常值，就可按该积分的一个阈值分割，写成两个不同重心的非平凡凸组合。因此任何反向对称邻域以外的轨长份额趋零。取逐渐收缩的此类邻域，避开有限条既有轨道，可选两向都趋向体积的几何互异子列。1.1 的一般假设没有给遍历性。

### B　1.2 的无共轭点子情形可以从已有定理推出

若 $\chi<0$，[CKW0](https://arxiv.org/pdf/1903.09831v2#page=2) 或 [Mamani–Ruggiero 7.2](https://arxiv.org/pdf/2409.15768v1#page=16) 已给每个无共轭点曲面的周期向量稠密，不可定向时提升到方向双盖再投影。若 $\chi=0$，[Hopf](references/07-strips.md#Hopf) 和有限覆盖化为平坦环面的有理方向。正 Euler 示性数由万有盖为平面排除。因此可在**原度量**找周期 $z_j=(x_j,v_j)\to z=(x,v)$。取 $\psi_j\to\operatorname{id}$ 光滑使 $\psi_j(x)=x_j,\ d\psi_j(v)=v_j$。坐标中取趋于恒等的线性映射，用固定截断粘合平移及线性项即可。则 $\psi_j^*g$ 已有指定单位周期向量，甚至与 $g$ 等距。此项不需 1.1 的频率结论。对一般有共轭点度量，没有从这些文献获得同样的稠密性。

### C　平均和单条在 $\mathcal O$ 内更为接近

对每个 $g\in\mathcal O$，周期端点唯一。由[有向 current 判据](shortcut-orbits.md)，有限个周期概率的凸组合均属于单周期概率的闭包。于是只要这个**固定度量**已有 1.1 的序列，即得到有向的单条逼近。这个说明不能反过来以 1.1 代替 §6 的核心步骤，因为目前 1.1 在该支正是用 1.4 证明的。
