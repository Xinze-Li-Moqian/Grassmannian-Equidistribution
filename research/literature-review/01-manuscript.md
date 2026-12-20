# 论文阅读记录与问题清单

**阅读基准**　Xinze Li 和 Yangyang Li，*A $C^\infty$-closing lemma and equidistribution of closed geodesics on surfaces*。2026-12-19 UTC 开始调研时的[工作树主文件](../../overleaf/main.tex)，Git 基点为 `40da05f988ccd1039558c91a0aecd14435335520`。实际稿已拆分，基点不能代表本次稿件。下文是从稿件提炼的命题与待查问题，文献结论另见研究报告。

逐项比对过 60 个 TeX 文件与当时已存在的 46 页[阅读本](../../output/manuscript-workflow/currents/base/main.pdf)所附 source。正文、宏、书目及插图源一致。阅读本 SHA-256 为 `67fd72669f525d990c3c6a64055a9487eebf47006eddb0f107f95b6782e3b8b6`。共 7 节，书目在第 45–46 页，无附录输入。页码只作这份快照的定位，以定理标签为准。未用较早的 overleaf/main.pdf 或归档稿代替工作树，未在论文目录构建。版本复核与符号迁移见[验收记录](verification.md)。

**并行修订后的基准**　再次比对工作树与[47 页阅读本](../../output/manuscript-workflow/currents/final/main.pdf)的源文件，重读 12 个变更文件的差异及新版图 16。下文采用后者的页码与编号，书目移至第 46–47 页。§5 新增 Definition 5.3 的计数流 $\eta_c$ 与 Definition 5.4 的 Liouville 流 $\mathcal L_g$，旧 5.3 与 5.4 分别改作 5.5 与 5.6。二者均指 geodesic currents，下文保留英文以区别于测地流本身。并行工作已补 Bonahon 1988。

## 1　精确的比较对象

$M$ 闭、连通、光滑、二维，允许不可定向。度量空间取光滑黎曼度量和 $C^\infty$ 拓扑。generic 指相应开集中的 Baire 剩余性。$\mathcal K_g$ 由整条测地线上**某处**有共轭对的初向量组成，零时刻不一定在共轭对中。$\mathcal C=\{g:\mathcal K_g\ne\varnothing\}$，$\mathcal N=\{g:\mathcal K_g=\varnothing\}$，$\mathcal O=\operatorname{Int}_{C^\infty}\mathcal N$。$\mathcal C,\mathcal O$ 开且不交，并集开稠密，允许 $\mathcal O=\varnothing$。边界度量没有被两个相对剩余性结论逐一覆盖。

采用 $\pi(x,v)=x$，$R(x,v)=(x,-v)$，$\mu_g=d\mathrm A_g\,d\theta$，$\bar\mu_g=\mu_g/(2\pi\mathrm A_g)$。记 $m^+_\gamma$ 为有向周期轨道的单位概率，$\nu_\gamma=\mathrm L_g(\gamma)(m^+_\gamma+R_\#m^+_\gamma)/2$。当前稿以 $\nu_\gamma$ 表示**有质量的对称测度**。自交、重复绕行按参数计。比较时需指定按轨道、按长度、按拓扑类还是按长度窗取样。

| 问题 | 需要检验的量词与测试 | 不能自动得到什么 |
|---|---|---|
| 底面稠密 | 每个非空开盘遇到某闭测地线 | 盘内指定方向、频率 |
| 相空间稠密 | 每个非空相空间开集含周期向量 | 时间比例、任意给定向量本身周期 |
| 底面等分布 | $\pi_\#\mu_N\to d\mathrm A_g/\mathrm A_g$ | 各纤维上的角分布 |
| 有向等分布 | 对任意 $F(x,v)$ 测试有向测度 | 只知道偶测试时仍缺所有奇模信息 |
| 对称等分布 | $\mu_N=\sum_{j\le N}\nu_{\gamma_j}/\sum_{j\le N}\mathrm L_g(\gamma_j)\to\bar\mu_g$ | 任意给定定向下的有向收敛 |
| 平均与单条 | 前缀的加权平均，或 $\nu_{\gamma_j}/\mathrm L_g(\gamma_j)\to\bar\mu_g$ | 一般不能从前者挑出后者，凸包与闭包不同 |
| 投影刚性 | 所有流不变、反向不变、投影为归一面积的概率组成的 $\mathcal P_g$ 是否单点 | 不能据此产生闭轨道。也不等同于熵最大测度唯一 |
| 固定、泛型和扰动 | 对每个 $g$，或开集中的剩余 $g$，或给定 $g,z$ 后另选 $g_j\to g$ | 剩余性不自动限制到子空间。扰动闭合不保证原系统闭合 |

检验例为图 1 与 Remark 7.2。平坦方环面上一族等高分布的水平线投影正确，但对 $I=[\pi/8,3\pi/8]$ 的条件概率为 0，均匀分布给 $1/8$。即使平均的方向可以逐渐均匀，每一条单独的对称角分布始终支撑于一对反足点。这类分布构成闭集，故不能单条趋向圆周均匀分布。

## 2　四条主定理与证明入口

均在[§1 主结果](../../overleaf/sections/01-introduction/00-main-results.tex)第 2–3 页。

| 稿件 | 断言 | 解决的数学问题 | 检索起点，核验结果见定理表 |
|---|---|---|---|
| 1.1，`thm:main` | 全空间泛型 $g$ 存在非平凡闭测地线序列使上述 $\mu_N\to\bar\mu_g$ | 能否在一个度量下同时采样位置与无向切线 | Li–Staffa、Liu–Liu 的底面结论，Irie 的 Reeb 范畴，经典负曲率计数 |
| 1.2，`cor:closing-lemma` | 每个 $g$、每个 $z=(x,v)\in S^gM$，有 $g_j\to g$ 光滑且 $(g_j)_x(v,v)=1,\ \varphi^{g_j}_{T_j}(z)=z,\ T_j>0$ | 能否经黎曼扰动准确指定初向量 | Rifford 的正则性、Chen 的扰动空间、Burns–Matveev 与 Cristofaro-Gardiner 的问题。无局部支集或时长控制承诺 |
| 1.3，`thm:rigidity` | $\mathcal C$ 中泛型 $g$ 有 $\mathcal P_g=\{\bar\mu_g\}$，因而**每个**底面等分布序列都有对称提升等分布 | 已知位置何时能恢复方向 | KKW、Flaminio、BLP、Han。区分是否要求遍历性、反向对称、正性及解析性 |
| 1.4，`thm:individual` | $\mathcal O$ 中泛型 $g$ 有几何互异闭测地线，单条对称概率收敛到 $\bar\mu_g$ | 何时可去掉跨曲线平均 | 无共轭点、无焦点商流，周期测度稠密，Liouville current 的单曲线逼近。证明最后还可取本原代表 |

1.1 在 $\mathcal C$ 由底面存在性加 1.3 得到，在 $\mathcal O$ 由 1.4 加长度下界得到。1.1 的全支撑极限给泛型周期向量稠密，配合近恒等微分同胚的一阶数据得到 1.2。1.2 自身不声称残余结论。1.3 也不声称无约束的有向唯一性。

## 3　逐节任务与输入

* [§2](../../overleaf/sections/02-preliminaries/00-preliminaries.tex)，第 5–8 页。Jacobi 解零点变号说明有共轭点是开条件。利用径向同一、常微分方程连续依赖与概率紧性建立闭图。Remark 2.3 引入底面结果。闭图只控制极限，最终用 $1/n$ 距离阈值把坏度量集写为可数闭集之并。
* [§3](../../overleaf/sections/03-conjugate-points/index.tex)，第 8–16 页。Proposition 3.1 对**每个**光滑度量给 $\mathcal K_g\subset\operatorname{supp}\mu$。Corollary 3.2 用开集弱极限不等式选出有共轭点的闭轨。Lemmas 3.3–3.4 以共轭时刻两侧的固定时间取得 Jacobi 评价泛函正相关系式，移到 $Y_t=(\varphi_t^g)^*V$。Lemmas 3.5–3.8 处理双盖、分解与 $F=1+2\sum_{k>0}\mu_k$，其中 $XF=0,\ \Re F=\mu$。开支撑缺口中旋转非负测试，除以 $\sin^2t$ 再作二阶差分，得 $-V\Im F\ge1$ 的分布不等式。带系数试函数的散度恒等式给矛盾。技术线索为 Chang–Pollard、BLP、Han，末两步要查是否有完全相同的论证。
* [§4](../../overleaf/sections/04-rigidity/index.tex)，第 16–33 页。Lemma 4.1 利用正频率、统一有界系数及三时刻负配对作解析非驻相估计。Lemma 4.3 采用 Abbondandolo–Majer 式序列空间证明局部曲线的解析性与依赖性。Proposition 4.4 在闭连通定向解析曲面上要求**位于 $\mathcal K_g$ 的双曲周期轨道且有横截同宿**。解析性只在 $\mathcal K_g$ 用。截面归零因子 $y^m B(x,y)$ 给局部常值，单侧 Fourier 级数给全局传播。Theorem 4.6 的输入为 Contreras 的所有迭代非退化、横截性和非零扭转，Lemma 4.7 重标度后以零有符号面积与迹判据选双曲周期。Lemma 4.8 将 Kupka–Smale 提升，Contreras–Oliveira 提供同宿点。Lemma 4.9 保存一条具体轨道与交点，Lemma 4.10 用 Whitney 与 Gaussian 平滑在底面解析逼近。Proposition 4.11 先证稠密，闭图再得 1.3。没有假设解析度量本身剩余。
* [§5](../../overleaf/sections/05-currents/index.tex)，第 33–39 页。Lemma 5.1 在 $\mathcal N$ 给最短代表性质。其后取 $\chi(M)<0$。Bonahon 给加权单曲线稠密和双线性交数连续性，双盖处理非定向。辅助双曲圆周、射线端点、Crofton 与 Lemma 5.5 跨度量长度上界。Proposition 5.6 对 $h_n\to g$ 于 $\mathcal O$ 及正权 $w_n$，要求流测度有极限、投影为未归一面积且加权类趋向相应 Liouville current。以短段相交的闭条件得下界，Lebesgue 微分和局部平行四边形面积得上界。$|\sin|$ 的所有非恒定偶 Fourier 系数为负，反向对称消去奇模。结论为 $\mu_g/(2\pi)$。
* [§6](../../overleaf/sections/06-selection/index.tex)，第 39–44 页。Lemma 6.1 以开性支持小共形缩短，给各类唯一代表及弱连续性。中心甲板变换排除环面与 Klein 瓶，Hopf 作对照。双侧竞争曲线给标记长度导数。Proposition 6.2 对多个试函数在同一内点极大化带 $-|t|^2$ 的差，取得**附近度量**上的单曲线矩条件。先用 5.6 后除质量，再以 Baire 把度量固定得 1.4。§6.3 拼接两开集并按 Rifford 的局部一阶调整闭合指定向量。
* [§7](../../overleaf/sections/07-consequences/index.tex)，第 44–46 页。Corollary 7.1 用 BLP 的球面核消失及覆盖，Remark 7.2 给平坦反例，非正曲率高亏格处引用 Rodriguez Hertz–Rodriguez Hertz–Wu 与 Han。§7.2 对每个 $\chi<0$ 无焦点度量，使用 Gelfert–Ruggiero 和 Mamani 的商流、几乎处处单点纤维与周期拼接，得**有向**单轨道逼近。须核对周期提升、不变测度唯一提升和 specification 的时间误差。

**图示核查**　图 1–4 依次区分位置和方向、反向、两开集和径向同一。图 5–8 分别对应三时刻、余切传输、频率移动和测试函数缺口。图 9–15 分别展示乘子、截面、同宿累积、横截性、扭转、迹和持续性。图 16–17 为端点交织与有序相交，图 18–20 为缩短、共同选参及指定初向量，图 21 为商纤维。另有双盖、对偶、接触形式和稠密性四个行间图。图 1(b) 是有限示意样本，不用图中八个离散方向直接计算连续极限。

## 4　检索前的十项问题

1. Rifford 的正式 conjecture 对初始度量的正则性、是否固定初向量、是否限共形扰动各怎么说？检索与 1.1、1.2 同期或更强的定理。
2. 哪个底面定理明确覆盖不可定向曲面、允许的重复及面积归一？哪项 ECH 论证实际上可测任意偶方向？
3. 一阶全度量变化测 $h(v,v)/2$，只能见 $0,\pm2$ 模。是否有结果用同一固定黎曼度量测试所有偶函数？
4. 负曲率或更弱几何下，按长度截断全体计数的极限何时等于 Liouville？能否不靠该计数而逼近指定概率？
5. 哪些已发表结果足以替代 4.6、4.7 的部分推导？横截同宿的解析不变函数定理要求局部、全局或仅同宿集邻域解析？
6. Han 的精确假设和正性条件如何？BLP 已证明哪种局部正则性或唯一延拓？是否已有投影唯一性或支撑结论包含 3.1、4.4、1.3？
7. 在 $\mathcal N$ 的不同拓扑内点，是否已知 Anosov 性？不能把 $C^2$ 内点结论直接施于 $C^\infty$ 内点。
8. 是否已知 $\chi<0$ 无共轭点的非单点纤维对 Liouville 零测度、或当前假设下周期测度稠密？这可能将 1.4 提升为固定度量结论。
9. 是否可直接从单曲线 current 逼近推出轨道测度逼近？同端点多条线时，需核对失去的信息。哪些交数或积分几何定理已含 5.5–5.6？
10. 给定拓扑型、固定自交数、全体本原和自由选择的曲线分别怎样加权？在单条轨道与混合族之间，自交约束能否传递？

现有书目在闭合、变分和 §4 技术来源上较强。§1.1 目前仅有闭合和 Weyl 两个小节，缺少固定度量的动力学基准、熵与体积之别、拓扑约束及投影刚性的问题史。§1.2 已解释内部机制，背景段可以少重复证明。两处 *Fully AI-generated* 标记和绿色分组均在本次只读范围内。
