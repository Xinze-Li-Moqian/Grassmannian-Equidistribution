# Literature Review · 闭测地线的光滑闭合与等分布

**研究对象**　Xinze Li 与 Yangyang Li，*A $C^\infty$-closing lemma and equidistribution of closed geodesics on surfaces*，2026 年 12 月 19 日工作区版本。按[已有的 47 页阅读本](../../output/manuscript-workflow/currents/final/main.pdf)和逐字节核对过的 TeX 源定位。

**截至本阶段的判断**　排除[两位作者公开的同题草稿](https://yangyanglisite.com/math_papers/CLGE.pdf#page=2)后，没有查到一条已核定理在同样的几何类别、拓扑和取样方式下完整包含工作稿 1.1–1.4 中的任一条。已有理论覆盖了几个重要特例。最需要作者先看的发现是 **Theorem 1.3 可以在稿件 3.1 之后用光滑正则性和非退化性直接推出**。这个推导依赖稿件自己的支撑结论。原 §4 中以一条横截同宿轨道为条件的解析度量判据仍有独立内容。[短证明](shortcut-rigidity.md)与[原创性评价](originality.md)分开陈述了已有定理和本次推导。

本报告覆盖 Phase 1–3。正文和书目处于只读范围。下列建议尚未写入稿件。涉及优先性的否定判断只限下述核验范围。

## 阅读入口

| 需要回答的问题 | 材料 |
|---|---|
| 论文各节具体证明什么，哪些问题决定检索范围 | [全文阅读记录、图示、九项区分与十个检索问题](01-manuscript.md) |
| 哪项结果直接用于哪一步，哪些只是比较对象 | [四条主结论及 §§2–7 逐项对应表](theorem-map.md) |
| 哪些作者、文章和结果值得保留 | [七类主题书目，共 160 组](bibliography.md)，点击代号可见假设、结论、方法、建议引文位置、页码和链接 |
| 现有书目是否匹配，Introduction 缺什么 | [41 个有效文献键及 68 处逐键使用、建议补引和篇幅分配](bibliography-audit.md) |
| 已有成果覆盖到什么程度，哪些说法有风险 | [原创性和优先复核次序](originality.md) |
| 查过哪些版本，哪些只能间接核验 | [检索方法、文件清单、版本和验收记录](verification.md) |

七个专题分别是[闭合与接触动力学](references/01-closing.md)、[变分与方向矩](references/02-variational.md)、[固定流上的周期轨道和熵](references/03-orbits.md)、[Hamiltonian 扰动、同宿与解析性](references/04-homoclinics.md)、[currents、计数与相交](references/05-currents.md)、[投影与不变分布](references/06-projection.md)、[无焦点、无共轭点与商流](references/07-strips.md)。A 类 15 组为现稿直接输入，B 类 81 组为紧密比较，C 类 54 组为历史与方法，D 类 10 组留作外围记录。129 组读到相关的原页、刊本、作者稿、译本或重印，另有 29 组回引、1 组摘要与 1 组节选。下文的出处链接与分篇核查相互补充。

## 1　先固定量词、权重和目标概率

设 $M$ 为闭连通光滑曲面，允许不可定向。固定光滑黎曼度量 $g$，以 $X$ 表示单位速测地流的生成元，$\pi$ 为底面投影，$R(x,v)=(x,-v)$。以 $\mathrm A_g$ 表示总面积，$\mathrm L_g(c)$ 表示对应的长度。采用工作稿的约定

$$
 d\mu_g=d\mathrm A_g(x)\,d\theta,\qquad
 \bar\mu_g=\frac{\mu_g}{2\pi\mathrm A_g},\qquad
 \pi_\#\bar\mu_g=\frac{d\mathrm A_g}{\mathrm A_g}.
$$

记 $m_\gamma^+$ 为选定定向的周期轨道概率，$s_\gamma=(m_\gamma^++R_\#m_\gamma^+)/2$，则 $\nu_\gamma=\mathrm L_g(\gamma)s_\gamma$ 的质量是长度。工作稿的平均为

$$
 \sigma_N=\frac{\sum_{j=1}^N\nu_{\gamma_j}}
                 {\sum_{j=1}^N\mathrm L_g(\gamma_j)} .
$$

它允许选曲线和重复，要求所有前缀收敛。它既没有按 $T$ 截断全体本原轨道，也没有先把每条曲线化成概率再等权平均。序列上的度量始终固定。证明中出现的附近度量最后由 Baire 论证消去。

| 结果 | 度量的量词 | 实际结论 | 最接近的已有范围 |
|---|---|---|---|
| 1.1 | 所有光滑黎曼度量中的剩余集 | 存在序列使 $\sigma_N\to\bar\mu_g$ | 泛型底面定理、泛型接触形式、固定双曲流各自处理不同限制 |
| 1.2 | 每个初始 $g$ 与每个 $z=(x,v)\in S^gM$ | 有光滑 $g_j\to g$ 使同一个 $z$ 保持单位且周期 | 低阶黎曼扰动、光滑 Finsler 扰动、无共轭点固定流的稠密性 |
| 1.3 | 含共轭对的度量开集 $\mathcal C$ 内剩余 | 流不变、反向不变、投影为归一面积的概率集合 $\mathcal P_g=\{\bar\mu_g\}$。每条底面等分布序列均得方向极限 | 球面偶分布唯一性、Liouville 遍历下的概率唯一性 |
| 1.4 | 无共轭点度量集 $\mathcal N$ 的光滑内点 $\mathcal O$ 内剩余 | 存在几何互异的曲线使 $s_{\gamma_j}\to\bar\mu_g$ | 固定负曲率、无焦点等情况下可得有向单轨道逼近 |

相空间全支撑极限给周期向量稠密，因为每个开片都要获得正质量，反向也是周期向量。底面全支撑只保证遇见每个开盘。平坦方环面上取均匀排列的水平闭线，位置完全正确，角分布只见一对反足点。即使两条互相垂直的方向等权并各自对称，二阶矩也已各向同性，第四模仍能识别其与圆周均匀概率的差异。这个例子同时说明为什么要比较能够测试的函数空间。

## 2　光滑闭合的困难来自允许的扰动

一条非平凡闭测地线的存在性只给出一次回返。要指定开盘、指定方向，再指定某个初值，每一步都要增加控制。对一般向量场，[Pugh 的 $C^1$ 闭合](references/01-closing.md#Pugh)允许在给定回复点的指定坐标邻域内直接修正向量场。测地流的 Hamiltonian 是纤维二次型。即使在辛范畴可用的方向局部扰动，也可能无法由度量实现。[Pugh–Robinson §10](references/01-closing.md#PR) 已提出这个障碍。度量的正则性阶数、向量场的正则性阶数和可动的函数空间必须分别交代。

[Rifford Theorem 3 与 Corollary 4](https://arxiv.org/pdf/1305.6058v1#page=3) 先用 $C^1$ 小的共形扰动获得附近周期初值，再用近恒等微分同胚的一阶数据移回指定初值。后一步通常改变共形类，也是 §6.3 的直接来源。对光滑曲面，1.2 蕴含文后猜想的二维光滑情形。它没有承诺扰动的支集、轨段跟踪或新周期的大小。[Chen](references/01-closing.md#Chen) 保持可逆性时仍允许一般 Finsler 范数。[Asaoka–Irie](references/01-closing.md#AI) 处理 Hamiltonian 微分同胚。[Irie 2015](references/01-closing.md#IrieDensity) 的接触形式版本给三维相空间稠密，限制到底面共形因子得到的是曲面上的底面稠密。

问题归属应同时照顾动力学与接触几何。[Burns–Matveev 8.3.3](references/01-closing.md#BM) 和 [Cristofaro-Gardiner 8.5(1)](references/01-closing.md#CG) 关心周期向量。更直接的动机在 [Contreras–Knieper–Mazzucchelli–Schulz，pp. 1699–1700](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/8FB6715CA5CD10032A1EE3E7E883C9E8/S0143385724000865a.pdf/surfaces-of-section-for-geodesic-flows-of-closed-surfaces.pdf#page=2)，这里并列提出体积逼近和提升稠密。现有书目已将该条注释，建议下一阶段恢复。[Colin–Hryniewicz–Rechtman，(G2)](https://arxiv.org/pdf/2501.11725v1#page=3) 所需的有限凸组合由每个 $\sigma_N$ 拆成正反两向立即得到。不能再用只从 1.1 得到的 (G2) 反过来证明 1.3。

## 3　极小极大方法能够读出哪些角信息

Almgren–Pitts 给出周链的变分框架，Gromov 和 Guth 的谱增长问题通向 [Liokumovich–Marques–Neves 的 Weyl 律](references/02-variational.md#LMN)。曲面上 [Chodosh–Mantoulidis](references/02-variational.md#CM) 给宽度的闭测地线实现及首项常数

$$
 \omega_p(g)\sim\sqrt{\pi p\,\mathrm A_g}.
$$

实现可以有多个成分和重数。首项渐近本身不能逐项求导。共形变化 $g_t=e^{2tf}g$ 在一条临界曲线上读出 $\int_\gamma f\,ds_g$。有限参数族、几乎处处可微性、有限凸组合和 Baire 选择，使这类一阶数据能够同时匹配多个测试。[Li–Staffa 1.1](https://arxiv.org/pdf/2205.13694v3#page=1) 由宽度、[Liu–Liu 1.4](https://arxiv.org/pdf/2206.15152v3#page=3) 由 ECH 各自给出稿件所需的底面序列。两篇均应保留。后者关乎任意偶方向函数的讨论在对称 Finsler 范畴。

一般度量变化 $h$ 给长度的一阶项 $\tfrac12\int_\gamma h(v,v)\,ds_g$。在二维这只含角频率 $0,\pm2$。[Marques–Neves–Song 的主定理 (2)](https://arxiv.org/pdf/1712.06238v2#page=2) 在环境维数 3–7 已控制对称二张量在切面上的迹，因而现有引言仅把它列作位置等分布会遗漏一层信息。该文还明确提出完整 Grassmann 丛问题。[De Rosa–Halavati 1.3](https://arxiv.org/pdf/2610.18599v2#page=3) 在环境维数 3–6 允许各向异性被积函数逐项趋于 1，从而直接测试任意无向切面函数。环境度量固定，驻值泛函随项改变。[Irie 的有向 Reeb 平均](references/01-closing.md#Irie) 则在更大的接触形式空间内泛型成立。一个大空间中的剩余集在指定子空间中甚至可能为空。这两条路径都不能靠取限制直接得到 1.1。

从底面定理继续前进，有两个不同选择。若能唯一刻画所有投影正确的极限，任意一条底面序列都够用。若唯一性不可用，就需要特意挑出额外几何信息正确的曲线。前者对应 §§3–4，后者对应 §§5–6。

## 4　同一个双曲流上也有不同的极限

考虑固定的闭负曲率曲面。全体本原闭轨的数目、这些闭轨合起来的方向分布、能否挑选一条长闭轨逼近指定概率，是三个独立的问题。Margulis 的流盒方法和符号动力学的素轨道定理给 $N(T)\sim e^{hT}/(hT)$，$h=h_{\rm top}$。进入概率极限时，要明确每条轨道贡献一个单位还是其全部弧长。

| 取样或构造 | 极限与证据 |
|---|---|
| 长度至多 $T$ 的全体本原有向轨道，先各自归一再等权，或累计时间后除总长 | 两者都趋向唯一最大熵概率 $\mu_{\mathrm{MME}}$。见 [Parry–Pollicott，9.4.1](https://numdam.org/item/AST_1990__187-188__1_0.pdf#page=151)。[Bowen 两篇原刊的核实范围](references/03-orbits.md#Bow)分开记录 |
| 固定长度窗，每条周期概率按不稳定 Jacobian 的倒数加权 | 趋向 SRB 概率，在这里就是 $\bar\mu_g$。见 [同书 Theorem 11.7](https://numdam.org/item/AST_1990__187-188__1_0.pdf#page=192)。变负曲率也适用 |
| 自选单条有向周期概率 | 通过回复闭合和局部乘积拼接可逼近任意不变概率。见 [Sigmund 与 Coudène–Schapira 3.2](references/03-orbits.md#CSH) |
| 改为闭定向高亏格无共轭点曲面，在每个可用的自由同伦类取一条代表 | [Climenhaga–Knieper–War 2021，1.1](https://arxiv.org/pdf/1903.09831v2#page=2) 给全支撑的最大熵极限和周期向量稠密。[2022，1.1–1.3](https://arxiv.org/pdf/2008.02249v2#page=2) 给类数渐近和长度窗分布。可能有多个几何代表 |

前两种截断权重在指数计数下渐近等价，因为 $\mathrm L_g\le aT$ 的比例对任意 $a<1$ 趋零。这个理由不能挪给多项式增长的固定型族。对 Liouville 目标，双曲论另有按几何势加权或主动挑选的办法。不能笼统写成经典理论只产生最大熵极限。

**比较投影即可严格区分两种概率。** 设 $\chi(M)<0$，无共轭点，曲率非常数。若 $\rho$ 对流不变且投影恰为归一面积，则由 [Freire–Mañé，Corollary II.1](https://gdz.p.sub.uni-goettingen.de/download/pdf/PPN356556735_0069/LOG_0041.pdf#page=6)、Gauss–Bonnet 和 [Katok，Theorem B](https://akatok.s3.amazonaws.com/pub/AKETDS1982.pdf#page=3) 得

$$
 h_\rho^2
 \le -\int_{S^gM} K_g\circ\pi\,d\rho
 =-\frac{2\pi\chi(M)}{\mathrm A_g}
 < h_{\rm top}^2.
$$

因此 $\mu_{\mathrm{MME}}$ 连底面投影都不符合 1.1。这里不需要候选概率反向不变。常负曲率时，Liouville 概率达到拓扑熵，唯一性给出两者相等。在上述闭曲面、负 Euler 特征、无共轭点的范围内，这恰好刻画相等情形。没有将它扩展到任意正曲率、零熵或高维流。

全支撑另有独立用处。在整个 $\mathcal N$ 上，负 Euler 特征时用上述周期稠密，环面和 Klein 瓶用 Hopf 与平坦覆盖，可直接对原度量作趋于恒等的拉回以实现指定向量。[这个 1.2 的已有覆盖](theorem-map.md)甚至不需改变度量的等距类。剩下的一般有共轭点情形没有这种固定流前提。

[Oh–Pan](references/03-orbits.md#OP) 在 Abel 覆盖上研究局部混合、horospherical 子群不变测度和局部轨道计数。[Li–Pan](references/03-orbits.md#LP) 在带尖点的几何有限实双曲情形给 BMS 概率的相关衰减。二者分别改变空间和研究速率，均未提供本文固定投影的唯一性判据。对这些文献和 [De Simoi 等的三维熵刚性](references/03-orbits.md#DLVY)，建议保留专题比较，避免把混合速率、熵相等和轨道选择混写。

## 5　曲线的拓扑型、自交和相空间极限

在负 Euler 特征曲面上，用一个辅助双曲度量将提升的无向直线记成理想圆上的端点对。闭曲线类给计数 current $\eta_c$。[Bonahon 1986，英译 Propositions 4.4–4.5](https://www.math.mcgill.ca/pprzytyc/ends.pdf#page=5) 使交数成为连续的双线性配对，并允许用**正权乘单条**闭曲线逼近 current。[Bonahon 1988，Propositions 14–15](references/05-currents.md#BonahonCurrents) 以 Liouville current 联结长度和交数。工作稿对无共轭点度量按横截密度重建所需公式。若 $B_g$ 表示交数直接给长度的文献口径，换算为

$$
 B_g=\frac\pi2\mathcal L_g,\qquad
 i(\eta_c,\mathcal L_g)=\frac2\pi\,\mathrm L_g(c),\qquad
 i(\mathcal L_g,\mathcal L_g)=\frac2\pi\,\mathrm A_g.
$$

$\mathcal L_g$ 来自 $\mu_g/(2\pi)$ 的横截测度，质量归一的轨道目标对应 $\mathcal L_g/\mathrm A_g$。工作稿的计数 current 忘掉方向，交数却保留两线的顺序。一个普通双点贡献 2。若 $w_j\eta_{c_j}\to\mathcal L_g$，则

$$
 \frac{i(\eta_{c_j},\eta_{c_j})}{\mathrm L_g(c_j)^2}
 \longrightarrow\frac{2}{\pi\mathrm A_g}.
$$

因此长度趋于无穷的本原曲线若有一致有界的自交数，不能逐条达到该目标。换成曲线族平均会出现互交项，不能逐项套用这一反证。

**与 Erlandsson–Souto 的直接比较**　[原刊 Theorems 1.1、1.2](https://www.cambridge.org/core/journals/ergodic-theory-and-dynamical-systems/article/distribution-in-the-unit-tangent-bundle-of-the-geodesics-of-given-type/96CE9248B431B3F5C0AB8330A5B079E2) 在闭连通定向负曲率曲面上，取一条本原曲线在自同胚下的无向拓扑型，汇集该型所有长度至多 $T$ 的本原闭轨。两方向各计全长，最后除总长。合并方向后和工作稿 $\sigma_N$ 有同一个有限和公式。其极限与所选类型无关，却非遍历、零熵、支撑 Hausdorff 维数为 1。投影为 Lipschitz，故底面也支撑在面积零集上。即使曲率恒负，固定型取样与全体本原轨道取样也不相同。

这个差别可以沿 [Mirzakhani 的两类计数](references/05-currents.md#MirSim)、[Rafi–Souto](references/05-currents.md#RS) 与 [Erlandsson–Parlier–Souto](references/05-currents.md#EPS) 的工作理解。固定型的放缩极限落在零自交的 measured laminations 上。曲线数和总长相差一个齐次次数。标记长度谱刚性关注一整套类长能否决定度量，本文则在给定度量附近选一条曲线同时满足多项矩约束。[Duchin–Leininger–Rafi](references/05-currents.md#DLR)、[Otal](references/05-currents.md#Otal) 与 [Croke](references/05-currents.md#Croke) 可用于解释 current 的几何意义，无需当成 1.4 的证明输入。

## 6　为什么证明要分两支

### 有共轭点时，已知位置如何控制方向

令 $\mathcal K_g$ 由整条测地线上某处有共轭对的向量组成。$g\in\mathcal C$ 只要求它非空。它是流不变开集，不必覆盖整个单位切丛。[Katok–Knieper–Weiss，Conjecture 3，p. 21](https://akatok.s3.amazonaws.com/pub/AKCMP1991.pdf#page=3) 对负曲率任意维提出无反向条件的投影问题，和 $\mathcal C$ 的几何范围不重合。[Han，Theorem 1.1](https://arxiv.org/pdf/2611.18817v1#page=3) 在定向、完备、有限面积且 Liouville 遍历时给出一般不变概率的唯一性。候选概率本身不要求遍历。工作稿 1.3 不假定 Liouville 遍历，但要求反向不变。球面及其射影商上的偶分布结论已可从 [Bohr–Lefeuvre–Paternain，Lemma 5.2](references/06-projection.md#BLP) 与双盖推出。

输运方程把方向 Fourier 模相邻耦合。零模由投影确定，奇模由反向不变消失，于是正频率部分 $u=\sum_{k>0}\mu_k$ 单独流不变。全纯微分描述递推的核，Pestov 型恒等式和张量射线变换则在各自几何前提下控制可解性。对一般符号分布，有非零的高阶模且低阶消失并不矛盾。把分布加到常密度上也未必保持正性。[不变分布专题](references/06-projection.md)逐项标明这些结果可用到哪一步。

原稿 3.1 对每个 $\mu\in\mathcal P_g$ 给 $\mathcal K_g\subseteq\operatorname{supp}\mu$。原 §4 的固定度量判据进一步要求实解析、共轭区内的一条双曲周期轨道和一次横截同宿。这里至少应区分三个前例。

* [Contreras，p. 770](https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n2-p01-p.pdf#page=10) 的证明已利用扭转与非退化在椭圆点附近找双曲周期。工作稿 4.7 还控制整个周期留在所需小邻域。建议注明局部方法的先例。
* [Contreras–Oliveira，Theorem A](references/04-homoclinics.md#CO) 给合适的 Kupka–Smale 测地流的同宿点。已有一条横截同宿的持续性和在所有轨道上制造横截性是不同命题。不可定向曲面还要核对迭代和提升。
* [Poincaré 两卷中的两个问题](references/04-homoclinics.md#Poin)要分开。Proposition 4.4 的局部机制接近 [Moser 的二维同宿障碍及 Cresson 的陈述](references/04-homoclinics.md#Cress)。本文的函数起初只是分布，解析性只在 $\mathcal K_g$ 内。局部常值以后仍需沿流和角旋转传播，经典不可积结果没有直接给出 $\mathcal P_g$ 单点。

**足以改变主证明组织的一步**　在一条底面等分布序列的对称极限上用 3.1，每个非空开片 $W\subset\mathcal K_g$ 都有正质量，故每个开片都遇到周期向量。现在换成任意待判断的 $\mu$。[BLP，Corollary 4.2，刊本 pp. 18–19](https://api.repository.cam.ac.uk/server/api/core/bitstreams/31b16d40-bdbf-4103-b8aa-21e3a35b67a3/content#page=19) 保证它的单侧分布 $u$ 在该开集光滑。在非退化周期点，横截限制 $a=u|_\Sigma$ 满足

$$
 a\circ P=a,\qquad da_z(DP_z-I)=0,\qquad da_z=0 .
$$

再用 $Xu=0$ 得 $du_z=0$。非退化性和周期向量稠密性给开集上 $du=0$。从一个小连通片出发，保留 4.4 最后的单侧传播即可。[完整论证](shortcut-rigidity.md)检查了双盖、Baire 集合、依赖关系和一个可加强的正密度命题。它不需要假设所有闭轨双曲。

### 无共轭点时，端点数据遗漏了什么

在这一支 $\mathcal K_g$ 为空，前面的正则性没有起点。无共轭点保证楼上直线最短，因而可用端点和交数。相同端点仍可能对应不同直线。计数 current 的稠密性只逼近端点数据，不能自动选择在这些直线上如何分配质量。

无焦点时，双渐近线围出平坦条带。[Gelfert–Ruggiero](references/07-strips.md#GR) 给条带的可数性和保时商流的周期拼接。纵向向量集对体积为零。商上的周期点用区间不动点提升，目标概率的提升由几乎处处单点性决定。三者合用已足够给工作稿 §7.2 每个固定无焦点、负 Euler 特征度量的**有向**单轨道逼近。[Coudène–Schapira](references/07-strips.md#CS) 说明平坦柱存在时整个不变概率空间的逼近却可能失效。两者相容。

一般无共轭点时，[Mamani](references/07-strips.md#Mamani) 的商流可拼接且有周期提升，[Mamani–Ruggiero](references/07-strips.md#MR) 给单点纤维稠密。稠密、对最大熵测度几乎处处、对 Liouville 概率几乎处处是三个不同层次。检到的文献尚不足以将最后一层用于所有这些度量。另一个可能的简化是 [Ruggiero，Theorems A–B](https://gdz.p.sub.uni-goettingen.de/download/pdf/PPN266833020_0208/LOG_0014.pdf#page=2)，但它给的是 $C^2$ 内点为 Anosov。这里已知的包含方向为

$$
 \operatorname{Int}_{C^2}\mathcal N
 \subseteq \operatorname{Int}_{C^\infty}\mathcal N=\mathcal O.
$$

既没有据此识别整个光滑内点，也未找到证明该包含严格的例子。

工作稿 §6 只用光滑内点允许的共形缩短，推出每类代表唯一。取加权单曲线 current 趋向 $\mathcal L_g$，结合跨度量长度上界和标记长度的导数，在**同一附近度量**选到多个正确的底面矩。Proposition 5.6 把先前的交数极限用作短段相交的下界。位置投影和局部放大给出角能量上界，其核心不等式为

$$
 \iint |\sin(\theta-\phi)|\,d\lambda(\theta)d\lambda(\phi)
 \le \frac2\pi.
$$

等号消去非恒定偶模，反向对称再消去奇模。单纤维极值有 [Björck](references/05-currents.md#Bj) 的前例，短弧几何有 [Lalley §2](references/05-currents.md#Lal) 的前例。变化度量、可测角条件概率、相切与重数以及共同选参仍然是本稿要处理的部分。最终在 $\mathcal O$ 内用 Baire 固定度量，所得单条对称极限再给平均极限。两支开集的并稠密，足以得 1.1。它们没有给出边界上每个度量的等分布。

## 7　可供作者复核的五份数学推导

下表均为本次从文献和工作稿推导的结果。分篇注明了依赖和未涵盖的情形。它们不属于已经发表的引文结论，也没有作为论文改动实施。

| 推导 | 能得到什么 | 保留的限制 |
|---|---|---|
| [光滑短证明及支撑加强](shortcut-rigidity.md) | 3.1 后由稠密非退化周期点推出 1.3。另用 Poisson 核和 Jacobi 三时刻关系，得 $\mathcal K_g$ 上光滑严格正的密度 | 短证仍需支撑输入。不从一个同宿点得到开集内的周期稠密 |
| [椭圆闭轨造成的障碍](elliptic-obstruction.md) | 每个闭曲面上有一片非空光滑开集，任何固定条数的周期概率混合都不能逼近体积。存在有同一投影的非对称不变概率。借 3.1 还能排除有界条数的底面逼近 | 使用非共振带扭转的椭圆闭轨，未断言所有有共轭点度量都有这种轨道 |
| [有向端点与单轨道逼近](shortcut-orbits.md) | 给 §7.2 一个不用 specification 的证明。在 1.4 已成立的同一度量，可以另选单条有向周期概率收敛 | 在 $\mathcal O$ 只要求周期端点唯一。没有把该性质推广到全部非周期端点 |
| [固定共形类的加强](shortcut-conformal.md) | 固定 $p$ 后用 Li–Staffa 的族命题返回给定共形类，做有限条曲线的非退化扰动，重建该类的剩余集和 1.1 | 只得到附近周期初值。移回指定向量的一阶拉回未必保共形 |
| [实际横截自交的判据](shortcut-intersections.md) | 已知底面等分布时，单条对称等分布等价于有序横截交数除长度平方趋于 $2/(\pi\mathrm A_g)$。有角 Fourier 系数的精确差额式 | 这里数实际交叉。含共轭点时不可替换为自由同伦类的最小交数。族平均须计互交项 |

## 8　下一阶段可采用的取舍

建议保留现有引言中对黎曼扰动、宽度渐近和一阶变分的准确叙述，把新增篇幅给三个疑问。其一，给定流按长度数全体时为什么可能连位置都不符合目标。其二，即使权重完全相同，固定拓扑型为什么改变极限。其三，底面投影何时足以确定反向对称的极限。最后由共轭区域的局部正则性与无共轭点下的相交约束过渡到现有 Outline。逐项拟保留、恢复、补入或省略的引文见[书目核对单](bibliography-audit.md)。

优先请作者复核 1.3 的光滑短证和椭圆障碍。这会影响如何介绍同宿论证在全文中的作用。若保留原证明，仍可准确交代该判据的固定度量意义、经典方法渊源及适用条件。其余可选加强都可以与引言编辑分开决定。

**工作边界**　本次只产出独立 Markdown 调研材料。尚未修改 Introduction、references.tex、任何定理、证明或图示，未编译、提交、推送或同步。Phase 4–5 等待另行通知。
