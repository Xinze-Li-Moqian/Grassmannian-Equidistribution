# 4　从泛型回归映射到同宿刚性

[报告](../README.md) · [主题索引](../bibliography.md) · [投影刚性](06-projection.md)

§4 的先后关系很重要。非退化排除抛物型，扭转给椭圆点附近的双曲周期，横截性规定交点的性质，同宿存在性另需定理。证明最后只保留**一条**合适的周期轨道和一个横截交点，故可转到实解析度量。不能把对光滑度量的剩余性直接限制到解析子空间。

## 与正文联系最紧的文献

<a id="Contreras"></a>

### Contreras · A · 三阶 jet、所有迭代及椭圆点附近

G. Contreras, *Geodesic flows with positive topological entropy, twist maps and hyperbolicity*, Ann. of Math. (2) **172** (2010), no. 2, 761–808. [DOI](https://doi.org/10.4007/annals.2010.172.761) · [刊本，Theorem C，pp. 763–764](https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n2-p01-p.pdf#page=5) · [§§2–3，pp. 767–770](https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n2-p01-p.pdf#page=8)。

闭流形，无可定向要求。p. 764 明确 $4\le k\le\infty$。Theorem 2.1 加 jet 截断及 pp. 769–770 的 $\mathcal G_0$ 给所有闭轨和迭代的 jet 条件、双曲闭轨间的横截性。p. 763 包含自同宿。二维截面上，迭代的乘子单性排除单位根，(3) 排除低阶共振，(4) 的扭转矩阵可逆在此即唯一系数非零。若旋向和复坐标固定，原式用圈数 $2\pi(a+\beta_{11}|z|^2)$，稿件用弧度及 $I=|z|^2/2$，故对应 $b=4\pi\beta_{11}$。反转角坐标可改符号，不影响非零性。

**对 4.7 的影响。** p. 770 Theorem C(ii) 的结论只保证存在非平凡双曲集。其证明首段另明确追求**任意靠近给定非双曲周期点**的双曲轨道与横截同宿。对一对椭圆乘子，借 Le Calvez 的环带结果。此为直接先例。稿件已引 pp. 769–770 的尺度变换。建议将局部结论的来历也标明。4.7 自己说明整周期留在给定邻域，并且不要求同宿横截才得到双曲周期，逻辑上可保留。§1.1 只须提扭转与同宿两步，细引留在 §4。

<a id="CO"></a>

### CO · A · 指定双曲轨道的同宿存在

G. Contreras, F. Oliveira, *Birkhoff program for geodesic flows of surfaces and applications: Homoclinics*, J. Dynam. Differential Equations **37** (2025), no. 3, 2111–2155. [DOI](https://doi.org/10.1007/s10884-024-10349-8) · [v2 原题 *Homoclinic orbits for geodesic flows of surfaces*，Theorem A，p. 2](https://arxiv.org/pdf/2205.14848v2#page=2) · [扭转说明，p. 4](https://arxiv.org/pdf/2205.14848v2#page=4)。

闭曲面上的 Kupka–Smale 黎曼度量，每条双曲闭轨的稳定与不稳定流形去掉轨道后的每个连通分支均有同宿轨，二者的闭包相同。此处 Kupka–Smale 指所有乘子非单位根，以及双曲闭轨的稳定、不稳定流形遇到时横截。由截面、保面积映射、素端和分支闭包论证得到存在性。pp. 6–7 说明双盖和 CKMS Theorem E 的作用。

p. 4 还明说非零扭转及 Kupka–Smale 条件下，双曲极小周期累积到椭圆点。与 4.7 在泛型集上的用途相同。§4.5 的双盖处理仍重要，直接提升底下一条同宿轨，可能得到两个不同提升之间的异宿轨。稿件先提升 Kupka–Smale 条件，再在双盖上应用 Theorem A，避免该问题。1.3 的投影结论未出现在此文。

<a id="CKMS"></a>

### CKMS · B · 两个问题均有明确的文献落点

G. Contreras, G. Knieper, M. Mazzucchelli, B. H. Schulz, *Surfaces of section for geodesic flows of closed surfaces*, Ergodic Theory Dynam. Systems **45** (2025), no. 6, 1698–1733. [DOI](https://doi.org/10.1017/etds.2024.86) · [刊本，pp. 1699–1700](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/8FB6715CA5CD10032A1EE3E7E883C9E8/S0143385724000865a.pdf/surfaces-of-section-for-geodesic-flows-of-closed-surfaces.pdf#page=2) · [v2，Theorems A, E，pp. 3, 5](https://arxiv.org/pdf/2204.11977v2#page=3)。

定向闭连通曲面、亏格 $G\ge1$，若无可缩且无共轭点的简单闭测地线，Theorem A 给亏格一、有 $8G-4$ 个边界分支的 Birkhoff 截面。Theorem E 只要求这样的可缩简单闭测地线都非退化，构造完整的截面系统并说明逃逸集。方法为几何构造和 Birkhoff 环带。该 E 是 CO 的上游输入。

**建议恢复已注释的 CKMS 项。** 原刊横跨 pp. 1699–1700，明确并列提到黎曼泛型度量下闭轨能否逼近接触体积，乃至提升能否稠密。§1.1 引这处问题陈述，比只引用截面定理更直接，正好承接 Irie 与 1.1。

<a id="CDHR"></a>

### CDHR · B · 闭轨凸组合的直接用途

V. Colin, P. Dehornoy, U. Hryniewicz, A. Rechtman, *Generic properties of 3-dimensional Reeb flows: Birkhoff sections and entropy*, Comment. Math. Helv. **99** (2024), no. 3, 557–611. [DOI](https://doi.org/10.4171/CMH/573) · [刊方 Theorem 1.1](https://ems.press/content/serial-article-files/48131#page=2) · [v2，p. 2，定义及定理](https://arxiv.org/pdf/2202.01506v2#page=2)。

闭三流形，非退化接触形式。若归一接触体积是周期轨道概率的**有限凸组合的弱极限**，存在 $\partial$-strong Birkhoff 截面。通过 broken book 分解和周期轨道对偶条件构造。取本稿单位切丛的 Liouville 接触形式，1.1 的第 $N$ 个平均本身就是 $2N$ 个有向周期概率的凸组合，每一方向系数为 $\mathrm L_g(\gamma_j)/(2\sum_{i\le N}\mathrm L_g(\gamma_i))$。与 bumpy 剩余集相交即可满足此定理。此为已有截面结论的另一条推导，切勿倒用。§1.1 若只写一句接触动机，可与 CKMS 二择一。

<a id="CHR"></a>

### CHR · B · 与指定初向量、同宿的交会

V. Colin, U. Hryniewicz, A. Rechtman, *Homoclinic orbits, Reeb chords and nice Birkhoff sections for Reeb flows in 3D*, [arXiv:2501.11725v1，§1，pp. 2–5](https://arxiv.org/pdf/2501.11725v1#page=3), 20 Jan 2025. [§4，pp. 22–23](https://arxiv.org/pdf/2501.11725v1#page=22)。未确认正式刊本。

Theorem 1.4 设三维闭 Reeb 流满足强非退化 (G1)、有限加权轨道逼近 Liouville 概率 (G2)、椭圆轨道附近的 Zehnder 条件 (G3)，则每条双曲周期轨的各分支有横截同宿。Theorem 1.7 可指定有限条闭轨进入截面边界及经小 Legendrian 同位的链环进入内部。p. 4 明列当时未确认 (G2) 对测地流泛型成立。§4 以底面稠密绕过它重证定向曲面的泛型同宿结果，并讨论小不变环带。

1.1 直接给 (G2)，不需单条逼近，也不需规定所有方向的任意选择。**不可用 Theorem 1.4 证明本稿 1.3**，否则若 (G2) 仅来自 1.1 会循环。本稿用 CO Theorem A 更干净。(G3) 的带边界小盘比 4.7 仅找双曲周期更强。§1.1 值得与 CKMS 并列为动机。

## 泛型与稳定流形的技术层次

<a id="Kupka"></a>

### Kupka · C · 历史源头

I. Kupka, *Contribution à la théorie des champs génériques*, Contributions to Differential Equations **2** (1963), 457–484. [Le Calvez，书目 [Ku] 及 p. 33](https://www.numdam.org/issue/AST_1991__204__1_0.pdf#page=36)。

一般向量场的典型临界元、周期轨道及不变流形横截性问题。与 Smale 下条构成历史源头。只核到原刊书目及后作回顾，未取得正文，原题名在后作中有加 *de vecteurs* 的写法，未独立核定刊首页和勘误，未确认 DOI。Theorem 4.6 所需黎曼版本应直接引 Contreras。正文不必新增。

<a id="SmaleKS"></a>

### SmaleKS · C · 一般流的横截性

S. Smale, *Stable manifolds for differential equations and diffeomorphisms*, Ann. Scuola Norm. Sup. Pisa Cl. Sci. (3) **17** (1963), nos. 1–2, 97–116. [刊本 §§8–9，Theorems 9.2–9.3](https://www.numdam.org/item/ASNSP_1963_3_17_1-2_97_0.pdf#page=19)。未确认 DOI。

在文中紧流形微分方程类内，基本闭轨有稳定流形，满足 normal intersection 的系统由可数个开稠密条件给出。方法包含局部稳定流形和横截扰动。一般流的双曲性要求不能照套保面积截面的椭圆闭轨。§4 的术语交代应服从 CO 定义。

<a id="Abraham"></a>

### Abraham · C · Bumpy 公告

R. Abraham, *Bumpy metrics*, in *Global Analysis*, Proc. Sympos. Pure Math. **14**, Amer. Math. Soc., 1970, 1–3. [DOI](https://doi.org/10.1090/pspum/014/0271994)。

宣布黎曼泛型非退化。可靠的所有迭代版本及证明见下条。卷页和公告性质由 Anosov 原文导论复核，未取得公告全文。§4 如要交代历史，应用“announced by Abraham”并连引 Anosov，勿将全部 Kupka–Smale 性归给该公告。

<a id="AnosovB"></a>

### AnosovB · B · 所有迭代的非退化

D. V. Anosov, *On generic properties of closed geodesics*, Math. USSR-Izv. **21** (1983), no. 1, 1–29. [DOI](https://doi.org/10.1070/IM1983v021n01ABEH001637) · [英译稿 §2，Theorem 1，p. 4](https://www.mathnet.ru/links/eb85272f764b85b8c3731a497c721c31/im1639_eng.pdf#page=4)。

紧流形，$2\le r\le\infty$，$C^r$ 黎曼度量中 bumpy 度量为稠密 $G_\delta$。原文特意区分最小周期与其倍数，去掉流方向后的乘子不能是任何单位根。依周期范围分层并作横截扰动。它允许无理椭圆点，没有提供非零扭转，也没有断言同宿存在。Theorem 4.6 的上游来源。

<a id="KT"></a>

### KT · B · 局部高阶扰动

W. Klingenberg, F. Takens, *Generic properties of geodesic flows*, Math. Ann. **197** (1972), no. 4, 323–334. [DOI](https://doi.org/10.1007/BF01428204) · [原刊 Theorems 1–2，p. 325](https://gdz.p.sub.uni-goettingen.de/download/pdf/PPN235181684_0197/LOG_0059.pdf#page=4)。

$k$ 阶辛 jet 空间中的开稠密、共轭不变条件，在 $C^{k+1}$ 度量中为所有闭测地线的泛型回归性质。Theorem 2 沿一小段保持该轨段而改变回归 jet。p. 325 末段将稳定与不稳定流形横截性作为另一个问题提出，故不能只引此文代替 Contreras 的完整输入。Theorem 4.6 适合技术溯源。

<a id="CP"></a>

### CP · B · 测地流版本的横截性

G. Contreras-Barandiarán, G. P. Paternain, *Genericity of geodesic flows with positive topological entropy on $S^2$*, J. Differential Geom. **61** (2002), no. 1, 1–49. [DOI](https://doi.org/10.4310/JDG/1090351319) · [作者本 §2，Theorems 2.1–2.5，pp. 8–10，§3，pp. 13–14](https://www.dpmms.cam.ac.uk/~gpp24/gpe_jdg.pdf#page=9)。

主结论在 $S^2,\mathbb{RP}^2$ 是光滑度量中正拓扑熵的 $C^2$ 开稠密性。§2 的一般维数输入结合 bumpy、局部 jet 和稳定、非稳定流形的局部扰动给泛型横截。§3.3 允许改变度量，证明附近有非平凡双曲基本集。4.7 需要把双曲点定位于原先的开不变集合，不能仅由正熵定位。正文以 2010 年论文为主即可。

<a id="Ol"></a>

### Ol · C · 从环面映射获得的启示

F. Oliveira, *On the generic existence of homoclinic points*, Ergodic Theory Dynam. Systems **7** (1987), no. 4, 567–595. [DOI](https://doi.org/10.1017/S0143385700004211) · [刊本 Theorem 3，p. 580](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/0D829530E88C8A1174DAC73AEB203E42/S0143385700004211a.pdf/div-class-title-on-the-generic-existence-of-homoclinic-points-div.pdf#page=14)。

球面和环面保面积微分同胚的泛型横截同宿结果，含每个双曲周期点。证明跟踪分支及其在覆盖上的平移。只需保守地引用有限整数 $r\ge2$ 的子情形。§4 的回归映射是几何产生的，不能对独立的映射空间取泛型后直接限制到测地流。

<a id="XZ"></a>

### XZ · B · 凸球面先例

Z. Xia, P. Zhang, *Homoclinic intersections for geodesic flows on convex spheres*, in *Dynamical Systems, Ergodic Theory, and Probability: In Memory of Kolya Chernov*, Contemp. Math. **698**, Amer. Math. Soc., 2017, 221–238. [DOI](https://doi.org/10.1090/conm/698/13980) · [v2，Theorem 1.3，p. 2](https://arxiv.org/pdf/1601.07079v2#page=2) · [Pengfei Zhang 的书目](https://www.pengfeizhang.com/pub.html)。

正曲率 $S^2$ 度量空间，$2\le r\le\infty$，剩余集上各双曲闭测地线有横截同宿交。定理所说两个双曲轨道的不变流形相遇时有**某些**横截交，勿强化为每个交点都横截。借 Birkhoff 环带、回归映射与保面积曲面动力学。CO 的直接假设与结论更合 §4，需要梳理历史时可加 XZ。作者为 Zhihong Xia 与 Pengfei Zhang。

<a id="OC"></a>

### OC · C · 素端方法

F. Oliveira, G. Contreras, *No elliptic points from fixed prime ends*, [arXiv:2205.14768v2，Theorem 1.2，pp. 3–4](https://arxiv.org/pdf/2205.14768v2#page=3), 6 Jan 2023。未确认正式刊本。

紧连通定向曲面，保定向并保持一个对开集正的有限测度的同胚。对边界固定点非退化、只有有限个理想边界点的不变域，固定正则素端的主点不能是椭圆点。(4) 对鞍点各分支不变、无连接且相关闭包内固定点非退化时给相同闭包。技术为素端紧化。CO p. 4 明引此改进，避免把椭圆点 Moser 稳定性当成其 Theorem A 的额外输入。正文无须重复上游整条引文。

<a id="CMZ"></a>

### CMZ · B · 不能移换的拓扑

G. Contreras, M. Mazzucchelli, *Proof of the $C^2$-stability conjecture for geodesic flows of closed surfaces*, Duke Math. J. **173** (2024), no. 2, 347–390. [DOI](https://doi.org/10.1215/00127094-2023-0010) · [v4，Theorems A–B，pp. 2–3](https://arxiv.org/pdf/2109.10704v4#page=2)。

在闭曲面光滑度量中有 $C^2$ 开稠密集合，度量有椭圆闭轨或测地流 Anosov。$C^2$ 结构稳定的测地流为 Anosov。证明通过双曲闭轨的控制与曲面截面。§§4、6 的拓扑核查必读。光滑度量上的 $C^2$ 开集也是 $C^\infty$ 开集，稠密性却不沿此方向传递。不能据此说 $\mathcal O=\{\text{Anosov}\}$。

<a id="AZ"></a>

### AZ · D · 退化 Hamiltonian 的非退化定理

S. Aslani, K. Zhang, *Bumpy metric theorem for co-rank 1 sub-Riemannian and reversible sub-Finsler metrics*, J. Mod. Dyn. **22** (2026), 239–286. [DOI](https://doi.org/10.3934/jmd.2026005) · [v2，Definition 1.2，Theorems A–B，pp. 3–5](https://arxiv.org/pdf/2405.05450v2#page=5)。

固定余秩一分布 $D$，在作者的次黎曼及可逆次 Finsler 动能空间中，稠密 $G_\delta$ 上每条 $D$-正则的正常闭轨非退化。用局部 Mañé 型扰动、线性化 Poincaré 映射的可控性及 Maupertuis 原理。未给所有奇异闭轨、扭转或同宿结论。Theorem 4.6 的光滑黎曼问题已有更直接来源。本条为 Ke Zhang，与上一条球面论文的 Pengfei Zhang 不同，建议仅留报告。

<a id="AbbondandoloMajer"></a>

### AbbondandoloMajer · A · 实解析稳定曲线

A. Abbondandolo, P. Majer, *On the global stable manifold*, Studia Math. **177** (2006), no. 2, 113–131. [DOI](https://doi.org/10.4064/sm177-2-2) · [v2，Theorem A，p. 2，§2，Theorem 3.1，p. 10](https://arxiv.org/pdf/math/0506292v2#page=10)。

Banach 流形上的局部 $C^k$ 微分同胚在双曲不动点的局部稳定集为同正则度图，含 $k=\omega$。用趋零序列空间与隐函数定理。Lemma 4.3 还把具体回归映射的参数依赖写出，Lemma 4.9 用有限段回归和横截交的隐函数论证。不能把全套持续性归为原文同一条定理。§4 保留技术归属即可。

<a id="Whitney"></a>

### Whitney · A · 光滑底面获得解析结构

H. Whitney, *Differentiable manifolds*, Ann. of Math. (2) **37** (1936), no. 3, 645–680. [DOI](https://doi.org/10.2307/1968482) · [扫描 §8，Theorem 1，p. 654](https://people.math.osu.edu/davis.12/courses/6701/whitney36.pdf#page=11)。

$C^r$ 流形，$1\le r\le\infty$，与欧氏 $2m+1$ 空间中实解析流形 $C^r$ 等价。嵌入及解析逼近。Lemma 4.10 据此把 $M$ 放入解析模型，后面的张量延拓、Gaussian 平滑和正定性由稿件处理。该定理没有断言解析度量在光滑拓扑剩余。

## 扭转、同宿与额外第一积分

<a id="Birk"></a>

### Birk · C · 可积截断与非线性返回

G. D. Birkhoff, *Surface transformations and their dynamical applications*, Acta Math. **43** (1922), 1–119. [DOI](https://doi.org/10.1007/BF02401754) · [原文 Ch. III，§50](https://projecteuclid.org/journals/acta-mathematica/volume-43/issue-none/Surface-transformations-and-their-dynamical-applications/10.1007/BF02401754.pdf#page=92)。

在可积椭圆情形，具有有理旋转数的解析不变曲线族成员被相应迭代逐点固定。这说明为何稿件图中的整条共振圆不能直接提供双曲点。用局部解析变换和旋转数。部分后作引 1920，按刊方卷年列，历史背景不必进正文。§4 所用有限阶光滑正规形直接见 Contreras (3)–(4)。

<a id="LC"></a>

### LC · B · 整环带上的双曲周期

P. Le Calvez, *Propriétés dynamiques des difféomorphismes de l’anneau et du tore*, Astérisque **204** (1991), 1–131. [Numdam 记录](https://www.numdam.org/item/AST_1991__204__1_0/) · [原文 pp. 33–34，(G) 与 Remarques](https://www.numdam.org/issue/AST_1991__204__1_0.pdf#page=36)。[SMF 出版目录](https://smf.emath.fr/publications/proprietes-dynamiques-des-diffeomorphismes-de-lanneau-et-du-tore) 列 10.24033/ast.127，DOI 解析与 Crossref 检索均未取得记录。

在文中圆柱 $\mathbb T^1\times\mathbb R$ 的正扭转、保面积、$F^*(y\,dx)-y\,dx$ 恰当且满足 (G) 的条件下，有理旋转数对应良序周期轨，极小型轨道由 Hessian 与迹的关系给正双曲性，p. 34 还讨论同宿交。Lemma 4.7 的局部回归映射定义在小盘上。套用整环带结论需额外构造不变边界或延拓，并证明所得轨道留在原图域。当前短程重标度、面积与迹证明直接控制这些条件。建议保留，不用本条孤立替代。

<a id="Zeh"></a>

### Zeh · C · 椭圆点周围的同宿几何

E. Zehnder, *Homoclinic points near elliptic fixed points*, Comm. Pure Appl. Math. **26** (1973), no. 2, 131–182. [DOI](https://doi.org/10.1002/cpa.3160260204)。

涉及泛型保面积曲面动力学中椭圆点的任意小邻域内，利用双曲周期轨道的稳定、不稳定弧围出小盘。此处仅据 [CHR，p. 3 的条件说明与 §4](https://arxiv.org/pdf/2501.11725v1#page=3) 和 CO p. 4 核验该用法。原文的精确函数空间与局部版本未核，勿直接用作 Lemma 4.7 的证明。正文可省。

<a id="Poin"></a>

### Poin · C · 两条历史线索

H. Poincaré, *Les méthodes nouvelles de la mécanique céleste*, Gauthier-Villars, Paris, t. I (1892), [ch. V，§81 起，pp. 233 ff.](https://fr.wikisource.org/wiki/Les_m%C3%A9thodes_nouvelles_de_la_m%C3%A9canique_c%C3%A9leste/Chap.05), t. III (1899), [§397，原页影印及转写](https://fr.wikisource.org/wiki/Page%3AHenri_Poincar%C3%A9_-_Les_m%C3%A9thodes_nouvelles_de_la_m%C3%A9canique_c%C3%A9leste%2C_Tome_3%2C_1899.djvu/401)。另见 CO p. 2 对 §§395, 397 的回指。

卷一讨论近可积 Hamiltonian 的单值解析额外积分。初始部分对作用量 Hessian 作非退化条件，通过对扰动参数展开、共振与 Fourier 系数排除独立积分，并分开讨论例外。卷三描述双渐近解造成的无限交织。卷一的参数解析假设与固定实解析度量下 Proposition 4.4 的截面论证不同。§1.1 如引入“经典同宿障碍”，宜配下条的二维准确陈述，勿把整条 4.4 归给 Poincaré。

<a id="Moser"></a>

### Moser · B · 二维解析不变函数的同宿障碍

J. Moser, *Stable and Random Motions in Dynamical Systems: With Special Emphasis on Celestial Mechanics*, Ann. of Math. Stud. **77**, Princeton Univ. Press, 1973, 2001 reissue. [电子再版 DOI](https://doi.org/10.1515/9781400882694) · [书目与目录，III.6，pp. 99 ff.](https://api.pageplace.de/preview/DT0400.9781400882694_A27762145/preview-9781400882694_A27762145.pdf#page=10)。

依 [Cresson 2004，Theorem 2.1，p. 290](https://jcresson.perso.univ-pau.fr/jde2.pdf#page=2) 对 Moser 定理的明确复述，二维解析微分同胚有双曲不动点的横截同宿结构则无非常数解析第一积分。经典方法用同宿附近的双曲集与解析唯一性。未取得专著完整正文，目录中的 Theorem 3.7 不直接当作该不可积陈述的定理编号。Proposition 4.4 的局部机制有明确先例，本文的主要工作还包括不变分布的解析正则和传播。

<a id="Cush"></a>

### Cush · B · 有限阶接触

R. Cushman, *Examples of nonintegrable analytic Hamiltonian vector fields with no small divisors*, Trans. Amer. Math. Soc. **238** (1978), 45–55. [DOI](https://doi.org/10.1090/S0002-9947-1978-0478223-8)。

平面辛映射在有限阶接触的同宿点也有解析不可积障碍。仅据 [Cresson 2005，p. 7 对 [8] 的说明](https://arxiv.org/pdf/math/0509547v1#page=7) 核到此用法，原文未取得，未按原文核定全部假设。可供 §4 局部除因子论证追溯，正文以已取得的下一条为宜。

<a id="Cress"></a>

### Cress · B · 原文可定位的二维比较

J. Cresson, *Hyperbolicity, transversality and analytic first integrals*, J. Differential Equations **196** (2004), no. 2, 289–300. [DOI](https://doi.org/10.1016/j.jde.2003.10.002) · [作者刊本，Theorems 2.1–2.2，pp. 290–291](https://jcresson.perso.univ-pau.fr/jde2.pdf#page=2)。

二维陈述见上条 Moser。高维扩展要求可容许同宿点、谱的非共振等附加条件，研究解析函数在特定收敛点集上的唯一性。p. 291 指出二维时相应条件简化。本文只需要截面二维。结合自己证明的局部版本，§1.1 可用一短句说明几何动机，避免把可逆投影概率与全局解析第一积分直接等同。

<a id="Cress05"></a>

### Cress05 · C · 对照更弱交点假设

J. Cresson, *About analytic non integrability*, [arXiv:math/0509547v1，Theorems 2.3, 3.1，pp. 5–7](https://arxiv.org/pdf/math/0509547v1#page=5), 23 Sept 2005。未确认正式刊本。

Theorem 2.3 讨论平面解析微分同胚中孤立且非 Newhouse 型的同宿点。Theorem 3.1 另走解析线性化、单侧非共振、可容许点和图像条件的路线，不能抹掉这些假设。Proposition 4.4 中不需要引用这种较强技术框架。对照价值是分清“已有交点施加解析障碍”和“交点对扰动持续”两步。

<a id="Koz"></a>

### Koz · C · 另一种不可积定理的边界

V. V. Kozlov, *Topological obstructions to the integrability of natural mechanical systems*, Dokl. Akad. Nauk SSSR **249** (1979), no. 6, 1299–1302. [Math-Net](https://www.mathnet.ru/eng/dan43224) · [俄文 Theorems 1–2，p. 1300](https://www.mathnet.ru/links/a8910f2bdb6a54ba56f4d009b8e3750d/dan43224.pdf#page=2)。未确认 DOI。

闭定向解析曲面，亏格至少二，解析自然力学系统。在整个切丛上无独立于能量的解析积分，高于势垒的整个能量面上也无非常值解析积分。令势为零即得测地情形。拓扑约束控制全局积分。本文 $F$ 先只在 $\mathcal K_g$ 上解析，且底面可为环面或球面。故此结果不能直接代替 Proposition 4.4。只留报告即可。

## §4 使用先例的准确范围

局部回归映射的一个解析不变量芽不足为据。例如 $(x,y)\mapsto(2x,y/2)$ 在双曲点旁有解析不变量 $xy$。稿件的 $F$ 在包含整条同宿轨的开不变集上是函数，故返回支和局部稳定支取同一常值。在稳定支展平后，消掉 $y^m$，由一列异点逼近得到一变量解析函数恒零。此步其实只需每个返回交点附近都有偏离稳定轴的同值点。横截性还是 Lemma 4.9 对度量扰动保持交点的简便充分条件。将这一局部结论传到整个单位切丛，用的是单侧 Fourier 展开和逐阶方程，并无全局解析性假设。经典不可积定理触及中间这一步，不能代替前后两段。

## 另两项范围核查

<a id="LliVal"></a>

### LliVal · B · 非退化点上的一阶障碍

J. Llibre, C. Valls, *On the $C^1$ non-integrability of differential systems via periodic orbits*, European J. Appl. Math. **22** (2011), no. 4, 381–391. [DOI](https://doi.org/10.1017/S0956792511000143) · [作者库预印本，Theorem 2、Corollaries 3–4，p. 2](https://ddd.uab.cat/pub/artpub/2011/gsduab_2761/eurjouappmat_a2011v22p381preprint.pdf#page=2)。

欧氏开集上的 $C^2$ 自治系统，有 $r$ 个 $C^1$ 第一积分，梯度在周期轨道上与流场共同线性无关，则线性变分返回的乘子 1 重数至少为 $r+1$。用沿周期轨的变分方程和第一积分求导。对横截返回无乘子 1 的情形，这只排除轨道上有非零微分的第一积分。在一个周期点导数为零并不推出局部常值。[替代证明](../shortcut-rigidity.md) 所需的是整个开片中**稠密**的非退化周期点。此处是经典 Poincaré 乘子论证的现代文献，与同宿点的解析障碍有区别。

<a id="Wang26"></a>

### Wang26 · D · 非可逆 Finsler 的构造

Y. Wang, *Hyperbolic periodic orbits and homoclinic dynamics on contact and Finsler spheres*, [arXiv:2612.27827v1，Theorem A，p. 4](https://arxiv.org/pdf/2612.27827v1#page=4), 17 Dec. 2026.

对各 $n\ge2$ 构造严格凸 $C^2$ 超曲面以及 $S^n$ 上强凸非可逆 $C^2$ Finsler 度量，相关流的闭轨都双曲且有横截同宿。采用返回模型及符号动力学构造。§4 研究的是光滑黎曼度量的泛型性质，而且允许椭圆轨道。该新预印本仅为背景，不建议加入 Related Work。

## 固定共形类与固定轨道的扰动

补做这组核验是为了判断能否将 1.1 的度量空间改为任意给定的共形类。后文的[共形类论证](../shortcut-conformal.md)只用有限条指定曲线的局部扰动，不依赖下列诸定理的全部强度。

<a id="WhiteB"></a>

### WhiteB · B · 保持几何像且移走零特征值

B. White, *On the bumpy metrics theorem for minimal submanifolds*, Amer. J. Math. **139** (2017), no. 4, 1149–1155. [DOI](https://doi.org/10.1353/ajm.2017.0029) · [v1，Theorem 2.1、Lemma 2.6 的 Step 1，pp. 2–4](https://arxiv.org/pdf/1503.01803v1#page=3) · [§3，pp. 5–6](https://arxiv.org/pdf/1503.01803v1#page=5)。

主旨是在允许有限群对称或约束共形类时使闭浸入极小子流形无非零法向 Jacobi 场。用于本文的确切构造在 Lemma 2.6。取一个只有单片的开集，在其上用到子流形的距离平方乘截断作共形扰动。沿子流形度量值和一阶导不变，Jacobi 算子上增加正势。通过唯一延拓、极小极大原理可同时移开有限个覆盖的零特征值。对有限条闭测地线还可用常微分方程直接检验。与 [Li–Staffa，Proposition 4.5，v3 p. 20](https://arxiv.org/pdf/2205.13694v3#page=20) 一起，是备选证明中最直接的方法来源。

**版本警告**　v1 p. 5 Theorem 2.10(1) 把有限阶开稠密直接转到光滑拓扑，作为一般拓扑命题不能用。紧流形上取固定高阶范数有界的光滑度量球，其 $C^k$ 闭包相对紧且无内点，补集 $C^k$ 开稠密却漏掉一个非空光滑开集。这里只说明预印本这一步，未将其归给未逐页核实的刊本。下面 Bernard 的光滑定理可独立支持闭轨非退化。[共形类论证](../shortcut-conformal.md)还可以完全避免这一步。

<a id="BPgen"></a>

### BPgen · B · 光滑共形类中的非退化性

P. Bernard, *Non-degeneracy of closed orbits for generic potentials*, J. Éc. polytech. Math. **11** (2024), 363–393. [DOI](https://doi.org/10.5802/jep.255) · [刊本，Theorems 1–2，pp. 364–365](https://jep.centre-mersenne.org/item/10.5802/jep.255.pdf#page=4)。

给定光滑纤维严格凸 Hamiltonian，文中要求纤维 Hessian 正定。对光滑势 $u(x)$ 泛型，$H+u$ 零能级正则，周期轨的受限线性回归没有重特征值或单位根。处理投影往返的轨道是补全旧证明的要点。取 $H=(|p|_{g_0}^2-1)/2$，限制到开集 $u<1/2$。零能层就是 $(1-2u)g_0$ 的单位余球。两 Hamiltonian 的特征线同向，首返映射相同。这个仿射对应给到整个光滑共形类的同胚，故在每个固定共形类可用相应 bumpy 结论。它不给底面等分布或周期点稠密。若采用 1.3 的短证明，可用它代替全套 Kupka–Smale、扭转和同宿输入中所需的非退化部分。

<a id="OLG"></a>

### OLG · C · 固定能量层的历史来源

E. R. Oliveira, *Generic properties of Lagrangians on surfaces: The Kupka-Smale theorem*, Discrete Contin. Dyn. Syst. **21** (2008), no. 2, 551–569. [刊方卷页](https://www.aimsciences.org/article/doi/10.3934/dcds.2008.21.551) · [DOI](https://doi.org/10.3934/dcds.2008.21.551) · [v2，Theorem 1，p. 4](https://arxiv.org/pdf/math/0612444v2#page=4)。Crossref 返回卷 20，与刊方及 Bernard 书目 [13] 不符，从刊方取 21。

闭曲面光滑凸超线性 Lagrangian，加底面势，在指定能级讨论正则性、各阶非退化和异宿横截。Bernard p. 365 说明旧的扰动方法需要在底面投影中有一段不被其他时刻重复访问。一般能级可能有沿原路折返的轨道。这里只记其适用范围与方法来源，非退化直接用 Bernard。**E. R. Oliveira 与 CO 的 F. Oliveira 不同。**

<a id="LRR"></a>

### LRR · C · 共形变分下的线性回归控制

A. Lazrag, L. Rifford, R. O. Ruggiero, *Franks’ lemma for $C^2$-Mañé perturbations of Riemannian metrics and applications to persistence*, J. Mod. Dyn. **10** (2016), 379–411. [刊方](https://www.aimsciences.org/article/doi/10.3934/jmd.2016.10.379) · [DOI](https://doi.org/10.3934/jmd.2016.10.379) · [v1，Theorem 1.1，p. 5](https://arxiv.org/pdf/1502.01145v1#page=5)。作者顺序、连续卷从刊方和原稿。

取紧光滑黎曼流形，维数至少 2。这里仅取能局部单独扰动的嵌入测地弧。保持弧不动，在小管内作光滑共形扰动，把横截线性映射变到附近给定辛矩阵。定量估计为 $C^2$ 大小至多 $K_T\sqrt\delta$，来自二阶控制和法向 Hessian。§4 可作历史对照。这个估计不控制任意高阶半范数，亦不移动初始向量。若只需移去有限条闭轨的单位乘子，White 的正势法更直接。

## 椭圆轨道限制单条逼近

<a id="SM71"></a>

### SM71 · B · 椭圆不动点的不变圈

C. L. Siegel, J. K. Moser, *Lectures on Celestial Mechanics*, Grundlehren der mathematischen Wissenschaften **187**, Springer, Berlin, Heidelberg, 1971. [1995 年 Classics in Mathematics 重印本与电子版 DOI](https://doi.org/10.1007/978-3-642-87284-6) · [Knieper–Schulz §4，v1 p. 6](https://arxiv.org/pdf/2202.05084v1#page=6)。

以 Knieper–Schulz 明确用于曲面测地流的形式核验。扭转型椭圆回归的不动点周围有任意小的缠绕数为 1 的不变简单闭曲线，悬挂后隔出不变区域。方法为小扭转不变曲线理论。专著本次核到刊方目录，未直接核内页。有限阶非共振和光滑条件可用下条逐项检查。本文 4.7 找双曲周期时不要求这个加强，但它能解释 1.1 与 1.4 之间的必要差别。

<a id="KKPS"></a>

### KKPS · B · 可直接逐页核对的有限阶条件

B. Khesin, S. Kuksin, D. Peralta-Salas, *Global, Local and Dense Non-mixing of the 3D Euler Equation*, Arch. Ration. Mech. Anal. **238** (2020), no. 3, 1087–1112. [DOI](https://doi.org/10.1007/s00205-020-01556-w) · [原稿 Appendix C，(C.1)–(C.2)，pp. 16–18](https://arxiv.org/pdf/1911.04363v1#page=16)。

这里仅用附录的独立局部定理。二维 $C^4$ 保面积映射，椭圆不动点的乘子满足 $\lambda^j\ne1$ 对 $1\le j\le4$，且第一 Birkhoff 常数非零，则附近有积到原点的不变圈。用正规形、缩放、迭代与不变曲线定理。应用到光滑测地流，有限阶限制使这一条件对度量开，毋须声称数论意义的 Diophantine 条件在 Baire 意义泛型。原文讨论流体方程的主定理与本文无直接关系。若引言要解释单条逼近的障碍，首引更贴近测地流的 [Knieper–Schulz §4](07-strips.md#Schulz)，本条可为[技术核查](../elliptic-obstruction.md)备用。
