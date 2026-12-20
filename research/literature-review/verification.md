# 核验记录及交付清单

[主报告](README.md) · [主题书目](bibliography.md) · [原稿问题清单](01-manuscript.md) · [逐条引文核查](bibliography-audit.md)

**截止日**　2026 年 12 月 19 日，UTC。执行范围为 Phase 1–3。这里只报告阅读、文献及 Markdown 的验证。工作稿编译、改写和改动后排版检查属于后续阶段。

## 1　版本与阅读

工作区 Git 基点为 40da05f988ccd1039558c91a0aecd14435335520。实际阅读对象包括尚未提交的拆分章节、插图和符号。选择阅读本时先比对随附源码，不按文件名或修改日期断定最新版。

| 项目 | 开始调研时 | 完成调研复核时 |
|---|---|---|
| 现成 PDF | [46 页](../../output/manuscript-workflow/currents/base/main.pdf) | [47 页](../../output/manuscript-workflow/currents/final/main.pdf) |
| 附带源码目录 | [base/source](../../output/manuscript-workflow/currents/base/source) | [final/source](../../output/manuscript-workflow/currents/final/source) |
| TeX 文件与合计字节 | 60 个，320,467 | 60 个，326,331 |
| PDF SHA-256 | 67fd72669f525d990c3c6a64055a9487eebf47006eddb0f107f95b6782e3b8b6 | d151d0878dfe07bc2acee4ca0298ac7465f518346f6aa7984c18a6edfcab5977 |
| TeX 清单 SHA-256 | 02e9541eb06aed37646489627f20d5ebbe7cfcb06913abab406bc467f8757e72 | daa34d1e960cf788a0427126214dee684c75ddbeb3feb81836cc0b6dae03f58b |

清单按相对路径的各级名称依次排序，每行由小写十六进制 SHA-256、两个空格、相对路径和换行组成，最后对整个 UTF-8 清单再作 SHA-256。复核时[当前论文源](../../overleaf/main.tex)所在目录的 60 个 TeX 文件与 final/source 同名、逐字节相同。表中 PDF 是工作区原有构建产物，未重新编译。若将来清理 output，仍可按正文标签和上述摘要定位本次版本。

* 完整阅读摘要、§§1–7、书目、宏和插图源，对照 PDF 图示。共 25 个插图源，含 21 幅编号图及 4 幅行间图。[阅读记录](01-manuscript.md)逐组列了作用。主文件中没有附录输入，未将历史草稿或其他研究目录当作附录。
* 两套 TeX 清单共有 12 个文件发生变化。逐项重读宏、书目、Outline、图 16、§5 四个文件、§6 三个文件、§7 商流文件的差异和相关上下文。新书目已有 Bonahon 1988，Definition 5.3 和 Definition 5.4 之后的估计分别为 Lemma 5.5 和 Proposition 5.6。图、节、命题位置以 final 阅读本和已有辅助标签核对。
* 另核对了[作者主页的 2026 年 12 月预印本条目](https://yangyanglisite.com/research.html)和其[公开 PDF，pp. 2–3](https://yangyanglisite.com/math_papers/CLGE.pdf#page=2)。本次读取的在线稿为 27 页，题名、作者及四条主定理对应本稿。它是同项工作的另一版本，不计入 160 组外部文献，也不作为独立的优先性竞争结果。书目、图和内文编号均以 47 页工作区版为准。该公开网址可能更新。
* 采用工作区的总面积、长度、计数 current、Liouville current、带质量的对称轨道测度、Liouville 体积及其单位概率。特别核实了 [macros.tex](../../overleaf/macros.tex)、[公式 (1.1)–(1.5)](../../overleaf/sections/01-introduction/00-main-results.tex)、[§5.2](../../overleaf/sections/05-currents/20-liouville-current.tex) 和 [§5.3](../../overleaf/sections/05-currents/30-angular-rigidity.tex)。相关换算在[专题 5](references/05-currents.md)开头。
* 保留 Related work 和 Outline 标题的 Fully AI-generated 标记、绿色分组、章节文件组织及其他工作区内容。没有回退、覆盖或同步并行会话的任何改动。

## 2　检索与筛选方式

先由正文依赖、用户指定作者及重点题名建立问题清单，再按数学假设扩展检索。利用题名、定理中的核心词、作者组合、后续论文中的指名引用和原文书目双向追索。对直接决定优先性的事项，另按结论搜索，避免只找到稿件已经知道的作者。下面列出可复查的检索式示例和具体收录标准。它们用于复现检索方向，不代表查询的完整逐字日志。

| 方向 | 英文检索词组合举例 | 判别条件 |
|---|---|---|
| 闭合 | “closing geodesics” Rifford conjecture · “periodic vectors” generic Riemannian surfaces · “equidistributed periodic orbits” contact volume | 哪个变量能扰动，邻近初值还是原初值，正则性及支集 |
| 变分 | “equidistribution” “closed geodesics” metric variation · “Grassmannian equidistribution” anisotropic · “p-widths” surfaces | 给一族还是单条，变分测试是位置、二张量还是任意方向，泛函是否逐项改变 |
| 固定流 | “equidistribution of closed geodesics” Bowen · “periodic orbit measures” specification · “entropy” “without conjugate points” uniform projection | 指标为基本轨道或同伦类，窗口和分母，势加权，极限的投影 |
| Hamiltonian | “homoclinic intersections” geodesic flows surfaces · elliptic twist hyperbolic periodic points · “analytic first integrals” transverse homoclinic · multipliers | 同宿是否针对指定轨道，椭圆附近是否整周期可控，局部解析的精确作用域 |
| currents | “geodesics of given type” unit tangent bundle · “oriented currents” density · “self-intersection counts” short segments · “energy integral” sphere | 正和还是单条，型与长度截止，实交与类交，有序性和角核常数 |
| 投影 | “invariant measures with uniform projection” · “invariant distributions” “conjugate points” Fourier · “transport twistor” · geodesic ray transform | 正概率与一般分布，奇模，光滑或解析，遍历性、支撑和核 |
| 条带 | “expansive factors” “without conjugate points” Liouville · “without focal points” periodic specification · “creation of conjugate points” interior | 纤维可数、稠密或零测度，针对哪一测度，是否保时，度量拓扑 |

优先采用期刊全文、作者保存的刊本、学术机构库、Numdam、Math-Net、GDZ、Project Euclid 和 arXiv 原稿。书目信息另与出版页、Crossref、DataCite 和作者出版表核对。题录或摘要只支持其可见范围。对旧著和版本差异，正文首次提到的号数只对应实际读到的那个版本。对可得 PDF，使用文本定位，遇到角度常数、上下标、原页页码或 OCR 有疑义时回看相应页图。没有把搜索摘要中的归属写成亲见定理。

收录单元是一项工作及直接相关的版本、译本、勘误。每组只计一次，只归入一个主要主题。A 按当前证明中的实际依赖确定，包括直接采用的方法和两个可替代的底面存在性来源。B 是假设或结论可作精确比较者。C 说明历史、术语或方法，D 用于排除题名相近但问题不同的文献。未以作者名气或是否已有引文作为分类标准。检索以数学相关性为界，没有付费库全量导出，也没有穷尽所有语种与所有尚未公开稿件。

## 3　哪些材料看到了原文

七个专题共 160 组，A、B、C、D 分别为 15、81、54、10 组。逐条状态见[书目“依据”栏](bibliography.md)。

| 依据 | 组数 | 采用的证据 |
|---|---:|---|
| 刊本 | 47 | 含刊方网页全文、原刊影印、作者或机构保存的正式版本 |
| 原稿 | 78 | 作者稿、预印本及讲义。部分工作另有正式题录，编号仍标原稿版本 |
| 译本 | 2 | Pugh 的俄译本和 Bonahon 1986 的英译章节，均注明与原刊编号之间的限制 |
| 原页、重印 | 2 | Poincaré 的原书相应页、Otal 的重印 |
| 回引 | 29 | 后作有明确的假设、结论或具体方法可核。没有据此补猜原刊定理号 |
| 摘要 | 1 | Knieper 1998 的作者机构摘要和后作 |
| 节选 | 1 | Pitts 的正式预览，含导论所引的主要定理 |

上四行合计 **129 组**。只表示实际读到了相关定理、问题或技术的文本，不能理解为逐页通读了 129 篇专著论文。A 类的 15 组均读到相关文本，包括 5 组刊本、9 组原稿、1 组译本。其余条目即便属于 B，也在引用前保留来源层级。

**原文覆盖不足的条目**　以下代号可在[总书目](bibliography.md)按主题直接查阅。各专题逐条指明实际读到的来源。

| 专题 | 回引 | 其他有限核验 |
|---|---|---|
| [1](references/01-closing.md) | LF、Mane | Pugh 有俄译原文，英文原刊内部编号未套用 |
| [2](references/02-variational.md) | Yau、SS | Pitts 节选 |
| [3](references/03-orbits.md) | Anosov、Bow、Bowp、PP、Sig、ParS | Kni 摘要 |
| [4](references/04-homoclinics.md) | Kupka、Abraham、Zeh、Moser、Cush、SM71 | Moser 的局部版本可直接核 Cresson |
| [5](references/05-currents.md) | Croke、Fathi、CroF、Bon91 | Bon91 的有向版本可直接核 EPS §3.4 |
| [6](references/06-projection.md) | Flaminio、GKa、GKb | 对 Flaminio 保留 BLP 和 Han 明确给出的范围 |
| [7](references/07-strips.md) | GThomas、Hopf、Green、Morse、BBB、Burn92 | Hopf 的馆藏扫描件未读到，采用 Burns–Matveev 的明确叙述 |

**特别要求阅读的 Bowen 1972**　两篇同年原刊均检到正式题录，本次未取得全文。对 [The equidistribution of closed geodesics](references/03-orbits.md#Bow) 保留 Sharp 的归属，并用 CKW 交叉核验其中 Theorem 4.1 是计数双边界的引述。对 [Periodic orbits for hyperbolic flows](references/03-orbits.md#Bowp) 保留 ES 与 Parry–Pollicott 的回指。若下一阶段写两种精确归一的概率极限，建议直接用[已读的 9.4.1](https://numdam.org/item/AST_1990__187-188__1_0.pdf#page=151)。对历史归属可列 Bowen，勿加未经亲核的概率定理号。

## 4　元数据与数学记号复核

* 129 组著作列有可核的 DOI 链接。计入 MT 的勘误及 Croke 的 ETH 归档号，共 131 个互异 DOI。其中 130 个在 Crossref 取得记录，另一个由 [DataCite 的馆藏记录](https://api.datacite.org/dois/10.5169/seals-49718)核对。归档 DOI 和论文 DOI 含义不同。对作者、题名、年份、卷期、页码或文章号，先作规范化比对，再对不一致项核原刊及馆藏。缺 DOI 的条目用作者、出版目录或版本链接，未猜填。
* 附有明确版号的 arXiv 标识去重后共 74 个。逐个比对摘要页的版本记录，截至本次查询均与所见最高版号一致。其中论文现有的 18 个带版号标识均已核对。这个结果不保证将来不再修订，也不能替代刊本内容的核验。
* 现有 41 条有效文献中，33 条列 DOI，18 条列 arXiv 版本，两组有重合。读到相关刊本、原稿、译本的分别为 11、22、2 条，另 5 条回引、1 条节选。解析正文的有效引用、去除注释、拆分多键后得到 68 次逐键使用，41 个不同键，和有效书目集合相等。已注释 CKMS 不计。每一处源码位置列于[核对单](bibliography-audit.md)。
* 目前的外部链接用以指向具体题录、原页或回引。验证 DOI 和版本不等于保证每个站点、每个扫描件都可在任意网络下打开。Math-Net 的 PDF 链接和个别库的下载链接可能变化，故尽可能同时保留具体期刊、永久标识、节页或作者版位置。

### 决定取舍的差异

| 项目 | 处理 |
|---|---|
| [Rifford](references/01-closing.md#Rifford) | 核到原稿 Theorem 3、Corollary 4 和猜想。[Project Euclid 链接](https://projecteuclid.org/journals/journal-of-differential-geometry/volume-91/issue-3/Closing-Geodesics-in-C1-Topology/10.4310/jdg/1349292669.pdf)返回的文本也标有 arXiv:1305.6058v1。工作稿的刊本 pp. 363–364 未逐页直接核实。宜优先按定理号和版本定位 |
| [Bonahon 1986](references/05-currents.md#Bonahon)、[Pugh](references/01-closing.md#Pugh) | 前者译者注明改动，后者译本注明预印本底本。保留译本号，不直接移回原刊 |
| [Parry–Pollicott](references/03-orbits.md#PPP)、[Le Calvez](references/04-homoclinics.md#LC) | 出版目录另列 10.24033/ast.28 和 10.24033/ast.127，本次未在 DOI 服务取得相应记录。用 SMF 和 Numdam，未计入前述 131 个标识 |
| [Katok](references/03-orbits.md#Kat)、[Oliveira](references/04-homoclinics.md#OLG)、[Lazrag 等](references/04-homoclinics.md#LRR) | Katok 采用原题和 339–365。Oliveira 的卷为刊方 21，Crossref 登记 20。Lazrag 等的作者顺序与卷页按原稿、刊方 |
| [CO](references/04-homoclinics.md#CO)、[ES](references/05-currents.md#ES)、[GR](references/07-strips.md#GR) | 出版标题或定理编号有变化，分别列版本。GR 期刊标题用 Modelled，预印本用 Modeled |
| [Oh–Pan](references/03-orbits.md#OP)、[Martínez-Granado–Thurston](references/05-currents.md#MT) | 前者检查含修订的 v6，后者把勘误和原刊并列 |
| [Lalley](references/05-currents.md#Lal)、[Bonahon](references/05-currents.md#BonahonCurrents) | 短段相交核可用。Lalley 刊本导论与核积分的常数需区分，未代入论文。本文按有序交数及自己的 Liouville 归一独立核算 |
| [Pesin](references/07-strips.md#PesNF)、[RRHW](references/06-projection.md#RRHW)、[Han](references/06-projection.md#Han) | 旧文有比后作更强的表述。没有将无焦点遍历性当作 §7.2 前提。RRHW、Han 依所见预印本列明范围，未当作正式刊本 |

## 5　几个容易按姓名误判的比较

| 研究者 | 具体结果 | 取舍理由 |
|---|---|---|
| Kasra Rafi | [RS](references/05-currents.md#RS) 属 B，[DLR](references/05-currents.md#DLR) 属 C | 前者在 current 空间对填充对象作映射类群计数，后者研究平坦结构的谱。§5 的直接依赖仍是 Bonahon，单位切丛比较以 ES 最合适 |
| Wenyu Pan | [OP](references/03-orbits.md#OP)、[LP](references/03-orbits.md#LP) 属 D | 局部混合、带尖点流的指数混合与局部轨道统计各有几何前提。本文没有需要这两类速率的步骤 |
| Pengfei Zhang 与 Ke Zhang | [XZ](references/04-homoclinics.md#XZ) 属 B，[AZ](references/04-homoclinics.md#AZ) 属 D | 前者正曲率球面的同宿现象接近 §4，后者次黎曼与次 Finsler 的非退化定理有特定正则轨道限制。二者作者和扰动类别均不同 |
| Jacopo De Simoi | [DLVY](references/03-orbits.md#DLVY) 属 C | 三维保体积 Anosov 流的熵刚性与 §1 的两种测度有关。台球双曲正规形条件不能替代 §4 的椭圆扭转 |
| Álvarez | [Álvarez Paiva–Berck](references/05-currents.md#Alv) 属 C，[S. Alvarez](references/05-currents.md#Alb) 属 D | 名单没有唯一指定作者，分别按积分几何和曲面选择问题核查。没有将不同作者、不同 current 合为一个结论 |

## 6　文件清单与验收

本阶段产物全部在 research/literature-review/。以下是 19 个 Markdown 文件，逐一可从本目录独立访问。

| 分组 | 文件 |
|---|---|
| 总览与验收 | [README.md](README.md)、本文件 verification.md |
| 全文与定位 | [01-manuscript.md](01-manuscript.md)、[theorem-map.md](theorem-map.md)、[originality.md](originality.md) |
| 书目 | [bibliography.md](bibliography.md)、[bibliography-audit.md](bibliography-audit.md) |
| 7 个专题 | [01-closing](references/01-closing.md)、[02-variational](references/02-variational.md)、[03-orbits](references/03-orbits.md)、[04-homoclinics](references/04-homoclinics.md)、[05-currents](references/05-currents.md)、[06-projection](references/06-projection.md)、[07-strips](references/07-strips.md) |
| 5 份独立推导 | [shortcut-rigidity](shortcut-rigidity.md)、[elliptic-obstruction](elliptic-obstruction.md)、[shortcut-orbits](shortcut-orbits.md)、[shortcut-conformal](shortcut-conformal.md)、[shortcut-intersections](shortcut-intersections.md) |

**验收结果**　19 个文件，34 张表。1,119 个行内公式与 64 个行间公式均解析成功。658 个本地链接中含 456 个带锚点或行号的定位，未发现缺失目标。另有 400 个互异的外部网址，含同一 PDF 的不同页定位。以上统计只涉及本目录的 Markdown。

**已执行的检查**

1. 以当前工作树重建带行号的有效引用表，对照现有书目和专题索引。逐一检查正文链接的目标文件、行号以及各引用原有的 DOI 和 arXiv 标识。检查 160 个专题代号各有一个独立条目和一个总索引入口。
2. 用 Pandoc 的 GFM 及美元符号数学扩展读取全部交付文件，逐项比对源文本和解析后的公式、表格及链接。用 KaTeX 在禁止信任外部内容、遇到语法错误即报错的模式下解析每个公式。Markdown 解析及公式语法检查不能替代数学证明核查。
3. 检验每个本地文件、目录、显式锚点及 TeX 行链接的目标。外链另查 URL 结构、出版或存档标识和可读范围。链接里的 PDF 页序号可能包含封面，正文所列印刷页码或明确的版本定位优先。
4. 独立复核主命题量词、对称和有向、平均和单条、固定和泛型、流测度与端点 current、两个熵量以及曲率条件的包含关系。对本次独立推导逐项说明所用稿内结论。未做形式化证明验证，也未将这些推导计作外部定理。

**留待通知**　工作区中的 Introduction、references.tex 和其余章节没有被本次调研修改。未调用稿件编译、Overleaf 同步、Git 提交或推送。待收到 Phase 4–5 通知后，应重新读取届时的源码与符号，复核并行变化，再编辑、编译及查看分页、交叉引用、文献引用和公式溢出。本文件不将旧阅读本当作修改后的构建验收。
