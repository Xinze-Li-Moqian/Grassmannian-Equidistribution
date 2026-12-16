# Overleaf 重排与核验记录

2026-12-13 · 作者审阅稿。以重排前的 Overleaf 为准。正文和上传包均不含本报告。原版见 [before-restructuring.zip](../backups/before-dynamics-revision.zip)，在空目录解压即可恢复。当前[源码包](../../../overleaf/overleaf-source.zip)以 main.tex 为入口。

## 阅读顺序和逻辑依赖

| 旧稿 | 去向与作用 |
| --- | --- |
| §1 Introduction | §1 保持四个结果的次序。先讲累积长度与方向，在主定理后用圆盘与角区间解释归一化。区域与 admissibility 用独立 Definition 计数。动机和讨论各留一处。 |
| §2 Preliminaries | §2 集中处理 q、轨道概率、弱极限和两项归约。双覆盖与 Jacobi 场去 A，分解及 Fourier 计算去 B，微局部输入去 C，返回映射及逼近去 D。 |
| §3 Metrics with conjugate points | §3 留支撑和负变分。§4 留解析正则、横截同宿、局部周期点、稠密和范畴论证。 |
| §4 Geodesic currents without conjugate points | §5 保留关联流、长度和角刚性。边界模型、交数约定、双覆盖、横测度和 Crofton 常数去 E。 |
| §5 The interior … | §6 处理极小性、所有迭代、延拓、一阶变分、选取和固定度量。 |
| §6 Special cases | 1.1 的证明位移到 §2。1.4 的非负 Euler 示性数分支留在 §6。§7 只留球面、实射影平面、平坦环面和无焦点情形。 |

编排参考 [Irie–Marques–Neves，§§1–3](https://annals.math.princeton.edu/wp-content/uploads/annals-v187-n3-p08-p.pdf) 的问题、结果、工具顺序，[Guillarmou–Lefeuvre，§1 及 §2 开头](https://annals.math.princeton.edu/wp-content/uploads/annals-v190-n1-p06-s.pdf) 的定理分层及证明障碍说明，以及 [Marques–Neves–Song，v2，§§1–2](https://arxiv.org/pdf/1712.06238v2) 的平均方式和引言末证明路线。这里把两条路线共用的测度语言放在 §2，专门背景留给按需查阅的附录。未引入优先权判断。

- 共同起点是定义、Liouville 不变性、2.1、2.2。2.2 只需要给定序列与固定度量下的唯一性。
- 有共轭点分支使用 A、B、C.1 得 3.1，再由 3.2 和 Li–Staffa 的底面定理取得带严格指标测试的轨道。A、B、C 和解析稳定曲线支持 4.1、4.2。D、局部引理、3.2、4.2 支持 4.3，再用 2.1、2.2 得 1.3。此处不调用 1.1、1.2 或一般的相空间周期方向稠密性。
- 负 Euler 示性数时 E 支持 §5，6.1、6.2 给出可延拓的极小代表。§5 与变分公式支持 6.3，再由延拓、Baire 和不同几何像得 1.4。E 中对最短代表计算交数只用存在性，不需要 6.1 的“每条都最短”。其余拓扑直接由 §6 的 Hopf 输入处理。§7 无回边。
- §2 前引 1.3 和 1.4，并在有共轭点区域另用 Li–Staffa，再处理加权平均和相对剩余集，才得到 1.1。1.2 仅需 1.1。按上述证明接口未见循环。这个判断不涵盖尚未写出的证明细节。

## 编号与形式化索引

编号取自两次编译的 aux。表中短名沿用 [PHASE3](https://github.com/Xinze-Li-Moqian/Grassmannian-Equidistribution/blob/82557b03d6685e1a473699982888a072f090c7a2/formalization/PHASE3.md) 及 [声明索引](https://github.com/Xinze-Li-Moqian/Grassmannian-Equidistribution/blob/82557b03d6685e1a473699982888a072f090c7a2/formalization/declarations.tsv)，必要时参考 [进度说明](https://github.com/Xinze-Li-Moqian/Grassmannian-Equidistribution/blob/82557b03d6685e1a473699982888a072f090c7a2/formalization/PROGRESS_REPORT.md) 和对应源码。保留旧 Lean 路径与名称。外部短名见 [ExternalInputs](https://github.com/Xinze-Li-Moqian/Grassmannian-Equidistribution/tree/82557b03d6685e1a473699982888a072f090c7a2/formalization/ExternalInputs)。列出声明只表示对应关系，归约、局部步骤及带外部前提的结论均不代表无条件证明。未运行 Lean 或更改索引。

| 旧 | 新 | 标签 | 性质与已有声明或缺口 |
| --- | --- | --- | --- |
| 1.1 | 1.1 | `thm:main` | 归约 surface_main_reduction, arclength_conclusion |
| 1.2 | 1.2 | `cor:closing-lemma` | 归约 corollary12_of_main |
| 1.3 | 1.3 | `thm:rigidity` | 相对外部输入 theorem13, theorem13_of_density |
| 1.4 | 1.4 | `thm:individual` | 归约 theorem14_of_selection, distinct_subsequence |
| 2.1 | 2.1 | `lem:closed-graph` | 基础 weak_limits_invariant, admissible_closed_graph |
| 新增 | 2.2 | `lem:upgrade` | 归约 admissible_of_mapClusterPt, cumulative_tendsto_of_unique_admissible |
| 2.2 | A.1 | `lem:orientation-lift` | 基础 lift_admissible, uniqueness_descends |
| 2.3 | A.2 | `lem:index-criterion` | 基础 conjugateDirection_iff_negativeIndex, normalIndex_persists |
| 2.4 | A.3 | `lem:positive-jacobi` | 基础 no_positive_jacobi |
| 2.5 | A.4 | `lem:jacobi-transport` | 基础 jacobi_of_first_integral |
| 2.6 | B.1 | `lem:positive-modes` | 基础 positive_admissible |
| 2.7 | B.2 | `lem:herglotz` | 基础 angular_abel_eq, angular_abel_limit |
| 2.8 | C.1 | `thm:singular-support` | 外部 blpSingularSupport |
| 2.9 | C.2 | `lem:analytic-wavefront` | 基础 ConjugatePoints/Analytic，仅所用推论 |
| 2.10 | C.3 | `thm:unique-continuation` | 外部 strohmaierWitten |
| 2.11 | D.1 | `thm:generic-dynamics` | 外部 contreras |
| 2.12 | D.2 | `lem:kupka-smale` | 基础 lemma212, return_dichotomy |
| 2.13 | D.3 | `lem:lifted-kupka-smale` | 提升适配 period_deck, lifted_return, lemma213 |
| 2.14 | D.4 | `thm:homoclinic` | 外部 contrerasOliveira，适配 transverse_homoclinic |
| 3.1 | 3.1 | `lem:support` | 正文 lemma31 |
| 3.2 | 3.2 | `cor:negative` | 正文 corollary32 |
| 3.3 | 4.1 | `lem:analytic` | 正文 lemma33 |
| 3.4 | 4.2 | `prop:analytic` | 正文 proposition34 |
| §3 局部引理 | §4 局部引理 | `lem:hyperbolic-cycles` | 正文 Elliptic.hyperbolic_cycles |
| 3.5 | 4.3 | `prop:density` | 正文 proposition35, isOpen_markedHomoclinic |
| 4.1 | 5.1 | `lem:current-continuity` | 正文 尚无完整对应 |
| 4.2 | 5.2 | `lem:length-bound` | 正文 尚无完整对应 |
| 4.3 | 5.3 | `prop:angular` | 正文 angularEnergy_bound, angularEnergy_admissible，仅角能部分 |
| 5.1 | 6.1 | `lem:minimizing` | 正文 lemma51 |
| 5.2 | 6.2 | `lem:nondegenerate` | 正文 exists_representative, same_period, trace_subset，部分 |
| 5.3 | 6.3 | `prop:selection` | 正文 尚无完整对应 |
| 6.1 | 7.1 | `cor:sphere` | 特例 尚无完整对应 |
| 6.2 | 7.2 | `rem:torus` | 例子 尚无完整对应 |

1.2 旧 Overleaf 已是 Theorem，保留 cor:closing-lemma。PHASE3 仍称 Corollary 1.2、cor:smooth-closing。原 §6 的 tendsto_sum_period、tendsto_weighted_averages、residual_of_compl_and_interior 对应新 §2。新增的无焦点论述来自参考稿 §6 及旧 Overleaf 的预留位，不是一般 1.4 的前提。

## 外部输入核验

下列页号以链接版本的印刷页或预印本页为准。对 arXiv 结果用指定版本核对，未把页码推到出版版。书目中的 DOI 作为出版物定位，未逐项核对所有出版版与预印本的异同。

| 来源 | 定位、适用范围和本稿所需处理 |
| --- | --- |
| [Li–Staffa v3](https://arxiv.org/pdf/2205.13694v3#page=1) | Thm 1.1，1–2 页，闭二维流形，无定向限制。光滑 Riemannian 度量的 Baire 一般性，底面光滑测试、累积长度归一。§2 用一致逼近。liStaffa。 |
| [Rifford](https://archive.ymsc.tsinghua.edu.cn/pacm_download/21/936-JDG-91-3-a1-rif.pdf#page=3) | 363 页 Thm 3 与 Cor 4 之间的坐标修正，另对照[作者稿第 3 页](https://math.univ-cotedazur.fr/u/rifford/Papiers_en_ligne/GEODESIC_revised2.pdf#page=3)。仅归功于方法，原文的有限阶估计不足以直接推出 1.2。 |
| [Paternain–Salo–Uhlmann，2022 作者版](https://users.jyu.fi/~salomi/pub/GIP2D_driver.pdf) | 86–87 页 Lemma 3.6.4 的密度不变性，99–100 页 Thm 3.7.18 的 Dirichlet 指标只计内部共轭时刻。A 中延长区间，沿参数线取平行法向，必要时局部等距下推。liouville、morseIndex。 |
| [Chang–Pollard](https://www.cs.tufts.edu/comp/150FP/archive/david-pollard/ConditioningAsDisintegration.pdf#page=7) | Thms 1、2(iii)，293–294 页。紧度量空间上的有限 Radon 测度，底空间 Borel 可数生成，以实际推前作基准，条件概率及唯一性仅几乎处处。 |
| [Bohr–Lefeuvre–Paternain v3](https://arxiv.org/pdf/2301.07391v3) | 7–9 页 (2.1)–(2.5)、Def 2.3、(2.8)，17 页 Cor 4.2，18 页 Cor 4.3 仅作光滑情形对照。闭定向曲面，F 的 0、1 模为 1、0。9 页 Lemma 2.2(i) 和 24 页 Lemma 5.2 的证明只取球面上的单射步骤，须说明分布的椭圆正则性。blpSmoothProjection、blpExpansion、blpSzego、blpSingularSupport。 |
| [Strohmaier–Witten v2](https://arxiv.org/pdf/2302.02709v2) | §2.3、33 页 Prop B.2 的有界紧支撑分布列，34–35 页 App C 的解析拉回和特征包含，对逆映射再用一次得到等式。36 页 Prop D.2 用连通解析流形、无相反协向量、非空开集上为零。strohmaierWitten 只覆盖唯一延拓。Hörmander I 的[章节定位](https://doi.org/10.1007/978-3-642-61497-2)沿用 §§8.1、8.4–8.6，未能直接通读该版收费正文核定细页码。 |
| [Contreras，Annals 172](https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n2-p01-p.pdf) | 763、764 页 Thm C(i) 及 766–770 页，直接用光滑端点。返回保持截面面积。Q 是三阶 jet 条件，770 页较高阶按 768 页截断，包含所有 multiples 及同轨道交点。二维 twist 矩阵为标量。C(ii) 不给指定点附近的局部结论。contreras、symplecticReturn。 |
| [Contreras–Oliveira v2](https://arxiv.org/pdf/2205.14848v2#page=2) | 2 页定义与 Thm A。只在给定光滑、定向、Kupka–Smale 的闭曲面使用，取指定双曲轨道外一个同宿点。横截性另由同轨道条件给出。未向有限正则性外推。contrerasOliveira。 |
| [Abbondandolo–Majer v2](https://arxiv.org/pdf/math/0506292v2#page=9) | 9–10 页 Thm 3.1，解析局部微分同胚、双曲不动点、分裂最大范数及充分小半径。逆映射给不稳定曲线。参数依赖须另证。abbondandoloMajer。 |
| [Whitney，1936](https://people.math.osu.edu/davis.12/courses/6701/whitney36.pdf#page=11) | §8，654 页 Thms 1、2(a),(d)，经原书扫描页索引核对。光滑相容解析模型，标量逼近仅逐个有限阶。D 说明对称张量重组与正定性。whitneyEmbedding、whitneyApproximation。 |
| [de Saint-Gervais，2016](https://www-fourier.univ-grenoble-alpes.fr/~py/Documents/Book-uniformization/Uniformization-2016.pdf#page=346) | 315 页 Thm X.3.2，负 Euler 示性数，目标曲率取常数 −1。用定向覆盖和最大值原理下推。 |
| [Bonahon，英译 IV–VI](https://www.math.mcgill.ca/pprzytyc/ends.pdf) | 5 页 Prop 4.4、7 页 Prop 4.5 及证明。单条曲线的正倍数稠密、连续对称双线性交数。核对的是译本，未把该编号归到法文原版。E 单独处理指标二子群。 |
| [Gouëzel–Shchur v1](https://arxiv.org/pdf/1810.04579v1) 与 [Mamani–Ruggiero 出版版](https://link.springer.com/article/10.1007/s00574-025-00463-6#FPar41) | 前者第一页 Thm 1.1 给双曲空间有限拟测地线段的 Hausdorff 界，射线与整线要穷竭。后者在线版 App A Prop A.1 给高亏格无共轭点曲面的射线发散，HTML 无稳定页码。联合连续性留在 5.1。 |
| [Hopf，1948](https://pmc.ncbi.nlm.nih.gov/articles/PMC1062913/pdf/pnas01535-0027.pdf) | 47 页无编号定理，闭曲面无共轭点时总曲率非正，等号蕴含平坦。光滑性足够。空内部仍须给出。 |
| [Gelfert–Ruggiero v2](https://arxiv.org/pdf/1703.07455v2) | 3–4 页 Thm A，9–10 页条带与商关系，19–20 页 Thm 5.1(i),(iv),(vii)，27–28 页 §6.1、Cor 6.4。高亏格无焦点。应用 specification 前需排除商流固定点。文献未直接提供本稿的单轨道逼近。 |

核验集中于实际调用的定理陈述与适用性。隐函数定理、Gauss–Bonnet、Gauss 引理、常微分方程连续依赖、紧性、Baire 和基础测度积分事实按标准背景使用，未逐一追溯原始发表页。外部定理的证明未重审。

## 作者待写与数学检查点

1. §1 补动机及讨论。§2 补 2.2、1.1、1.2。闭合要处理两个方向、正周期、全切空间的精确一阶数据及每个固定阶的收敛。不能以附近的周期方向替代指定向量。
2. §3 续写 3.1 的 Abel 边界、角导数符号、正 Jacobi 解和定向覆盖，再写 3.2。条件测度不能任意在指定轨道上取值。原稿抑制证毕符的局部命令待完成时去掉。
3. §4 写 4.1 的锥估计及严格正号、4.2 的解析截面与横截交点、局部引理、4.3 和 1.3。局部引理保留整周期及所有前缀的控制、两种 twist 符号、盘上的恰当性、迹判据和非最小闭合周期。D.3 为指定提升另留证明，含同轨道不同提升。4.3 需固定负测试与标记，处理返回时间、参数稳定图和所选交叉分支的有限输运。光滑一般性只用于初选，解析逼近仅保持标记配置。
4. §5 写 5.1–5.3，尤其端点随度量联合连续、紧支撑截断、混合度量切触零测、奇异条件测度的对角极限和等号。§6 写 6.1–6.3、1.4 的两分支。检验单侧曲线的扭转边界条件、所有幂次、固定权重与类、有限测试的对角选择和不同几何像。
5. §7 补 7.1 和无焦点情形。后者需验证投影区间纤维、周期提升、几乎处处单点、拼接时间误差和非定向下推。它不参与一般定理。以上均为待写或待复核处，未认定存在反例。

## 记号与交付核验

- 沿用 macros.tex。未新增与 μ_g、μ̄_g 并行的 m_g、L_g 测度别名，未引入额外弱拓扑距离符号。L 下标度量仍专指长度泛函。面积和角度按密度。μ_g 总质量 2πA_g，q 推前 μ̄_g 为 Λ_g，$\widetilde V_\gamma$ 两向各半且质量 $T$，$q$ 推前为 $V_\gamma$，$\widetilde V_\gamma/\|V_\gamma\|(M)$ 质量为 1。单轨道概率通常不满足面积投影。
- H=[V,X]，η±=(X∓iH)/2。旋转标架 α 后角减 α，系数乘 exp(ikα)。双线性测试取反模。Szegő 包括零模，F 的正模加倍，4.1 用 (F−1)/2。角展开按分布。协向量配对导数给 j′=−ξ_t(H)。
- 无向线、相交线的有序对。局部提升按每张全质量，与 A.1 概率平均不同。μ_g/(2π) 质量 A_g，折叠后 sinθ/π，积分为 2/π，自交为 2A_g/π，长度乘 π/2。覆盖交数乘 2，单曲线逼近权重除 2。
- 两次 latexmk -pdf 均成功。上传 ZIP 只含 15 个 .tex 文件，根目录 3、正文 7、附录 5。逐项比对解压源码，在空目录独立编译。两版 aux 及 pdftotext -layout 全文一致。最终日志无警告、未定义命令、悬空引用或 overfull/underfull box。17 个文献键均引用。78 个标签保留或新增，旧标签无丢失。
- 逐项比对 32 条原结果，环境类型、标签和陈述正文一致。1.3、1.4 增加标题。原 3.1 部分证明和原 2.6 全证明均逐字匹配。新增 2.2。共 23 个 WRITE HERE 注释，含引言、证明及证明内任务。空证明环境留在注释中，PDF 不打印空证明。
- 已渲染并逐页检查 14 页。1–2 页四个主结果各自完整，3–7 页检查归约、部分证明和长公式，7–13 页检查附录切换、跨页证明、标号和常数，14 页独立书目。未见裁切、重叠或孤立标题。补写证明后需重新排版。未提交或推送。

## 后续记号核对（本地稿）

| 原记号 | 当前记号 | 含义 |
| --- | --- | --- |
| $\nu_\gamma$ | $\widetilde V_\gamma$ | 对称提升，质量为含重数的长度 |
| $\eta_\gamma$ | $\widetilde V_\gamma/\|V_\gamma\|(M)$ | 单轨道概率 |
| $\nu_{\gamma_j}$ | $\widetilde V_{\gamma_j}$ | 累积求和后除以总长度 |

定义 2.1 统一使用宏 `\symmlift{V}`。$\widetilde\Lambda_g=\bar\mu_g$。保留一般有限测度 $\nu,\nu_j$、条件概率 $\nu_x$、Fourier 算子 $\eta_\pm$ 和万有覆盖 $\widetilde M$。附录 A 的 $\widehat\mu$ 为定向双覆盖上的提升。一般对称提升只保证反向不变，测地流不变性在闭测地线情形另行说明。未发现归一化错误。第 5 节使用未归一化提升才能保留绕行重数。

本次沿用前次公式编号，新增一个定义标签。第 14 页由附录 E 末段与书目共用。原结果陈述、证明及 23 处 WRITE HERE 均与本次修改前一致。
