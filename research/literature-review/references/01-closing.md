# 1　从闭合问题到测地流

[报告](../README.md) · [主题索引](../bibliography.md) · [变分与等分布](02-variational.md)

这里分清三个自由度。能否动整个向量场或 Hamiltonian，能否在同一底点独立地动不同方向，扰动后能否要求**原向量**周期？后一项对黎曼度量可以用一个近恒等微分同胚补足，前两项没有这种形式上的归约。A–D 表示与稿件的数学关系，末段另记核验强度。下列页数标明使用的版本。

<a id="LF"></a>

### LF · C · 存在性起点

L. A. Lyusternik, A. I. Fet, *Вариационные задачи на замкнутых многообразиях* [Variational problems on closed manifolds], Dokl. Akad. Nauk SSSR **81** (1951), no. 1, 17–18. [俄文书目](https://www.mathnet.ru/links/a33a3bcc9a0aa21403b5f6b591ba24f7/sm_9212_refs_rus.htm)。

正维闭黎曼流形至少有一条非常值闭测地线。环路空间的拓扑给出变分障碍。这个量词连穿过给定小盘也不保证，适合 §1.1 开头一句。未取得该短报原文，定理据 [Rifford，p. 4](https://arxiv.org/pdf/1305.6058v1#page=4) 复核。未确认 DOI。

<a id="Pugh"></a>

### Pugh · C · 向量场的闭合

C. C. Pugh, *The closing lemma*, Amer. J. Math. **89** (1967), no. 4, 956–1009. [DOI](https://doi.org/10.2307/2373413) · [A. I. Kushnirenko 俄译，Matematika **12** (1968), no. 6, 80–135](https://www.mathnet.ru/eng/mat490) · [§1，p. 80](https://www.mathnet.ru/php/getFT.phtml?jrnid=mat&option_lang=eng&paperid=490&what=fullt#page=1) · [Theorem 6.1，pp. 93–94](https://www.mathnet.ru/php/getFT.phtml?jrnid=mat&option_lang=eng&paperid=490&what=fullt#page=14) · [Theorem 14.1，p. 126](https://www.mathnet.ru/php/getFT.phtml?jrnid=mat&option_lang=eng&paperid=490&what=fullt#page=47)。

只需引下述版本。紧流形上向量场的一条非平凡回复轨道经过 $x$，可作 $C^1$ 小扰动使 $x$ 成为周期点。俄译本 6.1 处理二维，14.1 处理更高维。两处的 (6.1)–(6.3) 和 (14.1)–(14.3) 都允许指定包含回复点的坐标邻域，在其外保持原向量场，并使原回复点 $x$ 周期化。局部扰动需控制多次回返之间的干扰。§1.1 用它引出可允许的扰动，勿将 $C^1$ 直接放到度量上，也勿给工作稿 1.2 添上相同的支集限制。俄译 p. 80 脚注明确底本为预印本，未取得 1967 英文刊本正文，故定理号只用于俄译本。另核 [Rifford，Theorem 1，p. 1](https://arxiv.org/pdf/1305.6058v1#page=1)。

<a id="PR"></a>

### PR · B · 对黎曼约束的直接解释

C. C. Pugh, C. Robinson, *The $C^1$ closing lemma, including Hamiltonians*, Ergodic Theory Dynam. Systems **3** (1983), no. 2, 261–313. [DOI](https://doi.org/10.1017/S0143385700001978) · [刊本 §10，p. 309](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/F79CD3C897D5527DAC09D1CC9E8BE805/S0143385700001978a.pdf/the-c1-closing-lemma-including-hamiltonians.pdf#page=49)。

§5，pp. 279 ff. 的局部移动条件和 §9，pp. 306–309 将闭合用于 Hamiltonian 向量场。对 proper $C^2$ Hamiltonian，可在 $C^2$ 拓扑中扰动，在给定的非奇异回复点实现闭合。Corollary (11.4)，p. 311 给 $C^1$ 泛型 Hamiltonian 向量场在紧能面之并上周期轨道稠密。另见 Irie ICM Theorem 2.1 的 proper 版本。

**建议加于 §1.1 的过渡句。** §10 正面讨论测地流。$H_g(x,p)=g_x^{-1}(p,p)/2$ 在每根纤维上是二次型。在同一点只对一个小角窗作非零局部修正，这个差就不可能仍是二次型。即便 $C^2$ 度量对应 $C^1$ 流场，允许的扰动类仍然不同。此处原文比笼统的 Hamiltonian 类比更有解释力。

<a id="Mane"></a>

### Mane · C · 遍历闭合

R. Mañé, *An ergodic closing lemma*, Ann. of Math. (2) **116** (1982), no. 3, 503–540. [刊方](https://annals.math.princeton.edu/1982/116-3/p03) · [DOI](https://doi.org/10.2307/2007021)。

紧流形上 $C^1$ 微分同胚的每个不变概率几乎处处具有可扰动闭合性质，可用邻近微分同胚的周期轨道跟踪相应轨段。结合遍历定理，可针对遍历测度选取代表性长段。该步骤允许换系统。与 §6 的 Baire 选取有逻辑相似处，但不足以在固定黎曼度量下给出 1.4。原刊目录已核，版本据 [ICTP 讲义 §5.1](https://indico.ictp.it/event/a0354/session/72/contribution/39/material/0/0.pdf#page=22) 交叉核对，未据原刊核定编号。正文可省。

<a id="SmaleProblems"></a>

### SmaleProblems · C · 正则性问题

S. Smale, *Mathematical problems for the next century*, Math. Intelligencer **20** (1998), no. 2, 7–15. [DOI](https://doi.org/10.1007/BF03025291) · [第二版手稿，Problem 10，p. 12](https://www.fim.uni-passau.de/fileadmin/dokumente/fakultaeten/fim/lehrstuhl/muller/SmaleProblems1998.pdf#page=12)。

问题要求给定紧流形微分同胚的非游荡点，对各 $r$ 作 $C^r$ 逼近，使该点周期。适合 §1.1 的历史背景。没有测地流限定，也没有定理可直接引用为证明输入。1.2 不回答这个一般问题。

<a id="Rifford"></a>

### Rifford · A · 指定初向量

L. Rifford, *Closing geodesics in $C^1$ topology*, J. Differential Geom. **91** (2012), no. 3, 361–381. [DOI](https://doi.org/10.4310/JDG/1349292669) · [v1，Theorem 3，Corollary 4，pp. 3–4](https://arxiv.org/pdf/1305.6058v1#page=3)。

紧无边界流形，维数至少二，$C^k$ 度量，$k\ge3$，包括光滑情形。给定单位向量，可作 $C^1$ 任意小的共形扰动 $e^f g$，使**附近**向量周期，$f$ 为 $C^{k-1}$，光滑输入可光滑输出。通过近恒等微分同胚的值和微分移回原初值，Corollary 4 得**指定**向量，失去共形限制。前段证明用受控连接，后段是 §6.3 实际沿用的思想。

p. 4 Conjecture 要光滑度量的 $C^2$ 逼近，明确固定初值。1.2 在二维给 $C^\infty$ 逼近，因而蕴含其曲面情形。没有支集限制、附近轨段跟踪、周期上界或所有维数的推论。§1.1 和 §6.3 均宜保留，分开引 Theorem 3 与 Corollary 4。

<a id="BM"></a>

### BM · B · 度量空间中的稠密性问题

K. Burns, V. S. Matveev, *Open problems and questions about geodesics*, Ergodic Theory Dynam. Systems **41** (2021), no. 3, 641–684. [DOI](https://doi.org/10.1017/etds.2019.73) · [v3，Questions 8.3.3, 8.4.1，p. 20](https://arxiv.org/pdf/1308.5417v3#page=20)。

8.3.3 问闭流形上是否有稠密的度量集，其闭测地线的切向量在单位切丛稠密。1.1 配合极限的全支撑给曲面上的剩余集，偶测试已足够，因每条黎曼闭轨有反向轨。8.4.1 另问**每个**度量的底面稠密。两个问题放在 §1.1 时要保留量词。问题汇编，无证明输入。

<a id="CG"></a>

### CG · B · 曲面问题的精确版本

D. Cristofaro-Gardiner, *Low-dimensional topology and symplectic dynamics*, [arXiv:2510.07680v1，Question 8.5(1)，p. 56](https://arxiv.org/pdf/2510.07680v1#page=56), 9 Oct 2025。

在辛拓扑的周期轨道问题背景下明确问 $C^\infty$ 泛型黎曼曲面的单位切丛稠密性。与 1.1 的直接推论精确对应。§1.1 可将此问题与 BM 连写。只涉及 (1)，(2) 是保面积映射的连接问题。未确认期刊版。

<a id="IrieDensity"></a>

### IrieDensity · B · 同一篇文章中的两种稠密性

K. Irie, *Dense existence of periodic Reeb orbits and ECH spectral invariants*, J. Mod. Dyn. **9** (2015), 357–363. [DOI](https://doi.org/10.3934/jmd.2015.9.357) · [v2，Theorems 1.1, 1.5，Remark 1.6，pp. 1–2](https://arxiv.org/pdf/1508.07542v2#page=2)。

三维闭接触流形上，$f\lambda$ 的光滑正因子取泛型，周期 Reeb 轨道在三维空间稠密。固定闭黎曼曲面 $(M,g)$ 后，只在 $M$ 上取泛型正因子 $f$，所得 $fg$ 的闭测地线在**底面**稠密。Remark 1.6 也给全部光滑黎曼度量中的版本。用局部变体积与 ECH 作用量谱不变的矛盾，随后作非退化扰动。§1.1 应保留这个对照，§3 的支撑论证并不从它推出。

<a id="IrieICM"></a>

### IrieICM · B · 强闭合的量词

K. Irie, *Strong closing lemmas in Hamiltonian dynamics*, in *Proceedings of the International Congress of Mathematicians 2026*, vol. 4, SIAM, 2026, 179–198. [刊本](https://doi.org/10.1137/25M1805400) · [v1，§3.3，pp. 4–5](https://arxiv.org/pdf/2512.05523v1#page=4)。

Corollary 3.7 对每个 $0\ne h\ge0$ 找到 $t\in[0,1]$，使 $e^{th}g$ 有闭测地线遇到 $\operatorname{supp}h$。Corollary 3.8 给底面稠密。其后明确指出方向控制的缺口。方法为三维接触强闭合加余球丛识别。§1.1 可用来说明限定扰动路径与指定方向是两种不同要求。引用当时的开放问题时应标明综述年代。

<a id="AI"></a>

### AI · C · 曲面 Hamiltonian 映射

M. Asaoka, K. Irie, *A $C^\infty$ closing lemma for Hamiltonian diffeomorphisms of closed surfaces*, Geom. Funct. Anal. **26** (2016), no. 5, 1245–1254. [DOI](https://doi.org/10.1007/s00039-016-0386-3) · [v3，Theorem 1.1，Corollary 1.2，p. 2](https://arxiv.org/pdf/1512.06336v3#page=2)。

闭定向曲面带面积形式，Hamiltonian 微分同胚可在 $C^\infty$ 下逼近，使任意给定非空开集内出现周期点。推得该群内泛型稠密。通过接触悬挂和 Reeb 强闭合处理回归映射。与 Chen 的思路紧邻，和 §4 的截面局部回归映射没有可直接套用的全局同一。§1.1 篇幅允许时可提。

<a id="Chen"></a>

### Chen · B · Finsler 扰动

D. Chen, *On the $C^\infty$ closing lemma for Hamiltonian flows on symplectic $4$-manifolds*, [arXiv:1904.09900v1，Theorems 1.1–1.3，p. 2](https://arxiv.org/pdf/1904.09900v1#page=2), 22 Apr 2019。

闭曲面上一般或可逆光滑 Finsler 度量，分别在相应类内作任意小光滑扰动，可使指定单位向量出发的测地线闭合。还给 $C^r$，$r\ge2$ 的泛型周期向量稠密。关键为回归映射扰动与对偶透镜映射的实现。可逆性只要求对跖对称，不保证平方为纤维二次型。§1.1 紧接 Rifford 对照 1.2，勿把预印本标题扩大到一切四维 Hamiltonian。未确认正式刊本。

<a id="Xue"></a>

### Xue · D · 近可积方向

J. Xue, *Closing lemma and KAM normal form*, Acta Math. Sin. (Engl. Ser.) **42** (2026), no. 3, 541–567. [DOI](https://doi.org/10.1007/s10114-026-4598-7) · [v2，Definition 1.1，Theorem 1.2，p. 2](https://arxiv.org/pdf/2207.06208v2#page=2)。

平坦 $N$ 维环面的特定小黎曼扰动，充分大的 $r$，在文中渐近剩余的扰动方向集合上，对每个 $\delta$ 选相应指标与振幅阈值，得到周期轨道遇到每个半径 $\delta$ 的球。用 KAM 正规形。指标依赖分辨率，不能将其改写成任意固定小振幅处的泛型稠密或 1.4。仅供报告。

<a id="CGHR"></a>

### CGHR · B · ECH 谱的体积律

D. Cristofaro-Gardiner, M. Hutchings, V. G. B. Ramos, *The asymptotics of ECH capacities*, Invent. Math. **199** (2015), no. 1, 187–214. [DOI](https://doi.org/10.1007/s00222-014-0510-7) · [v4，Theorem 1.3，p. 6，(9)](https://arxiv.org/pdf/1210.2167v4#page=6)。

闭连通三维接触流形上，$c_1(\xi)+2\operatorname{PD}(\Gamma)$ 挠，非零齐次类的绝对次数 $I\to\infty$ 时，$c_\sigma^2/I\to\int\lambda\wedge d\lambda$。证明结合 Seiberg–Witten 估计与辛嵌入的比较。它是 Irie 与 Liu–Liu 的外部输入。若 §1.1 直接陈述 ECH 体积律宜引此条，勿用四维容量公式的因子 4 归一三维测度。

<a id="Irie"></a>

### Irie · B · 有向 Reeb 轨道平均

K. Irie, *Equidistributed periodic orbits of $C^\infty$-generic three-dimensional Reeb flows*, J. Symplectic Geom. **19** (2021), no. 3, 531–566. [DOI](https://doi.org/10.4310/JSG.2021.v19.n3.a2) · [v2，Theorem 1.1 (2)，Corollary 1.4，pp. 2–3](https://arxiv.org/pdf/1812.01869v2#page=2)。

固定余定向的闭接触三流形，取泛型定义接触形式。正 Reeb 一维流可弱逼近 $d\lambda$。推论给嵌入轨道序列的有向积分之和除以周期总和，极限为 $\alpha\mapsto\int\alpha\wedge d\lambda/\int\lambda\wedge d\lambda$。取 $\alpha=f\lambda$ 正好测试任意相空间函数。方法为 ECH 谱渐近、有限参数微分、凸组合与重排。§1.1 的等分布过渡应区分这里的一维流与 §5 无向测地流形上的 geodesic current。泛型接触形式的剩余集限制到黎曼余球丛族时没有自动剩余性。
