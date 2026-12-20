# 执行记录

## Stage 0 · 2026-12-18

独立克隆 Overleaf main（项目 6b1db90be7923ed7e3c571b0），基准 a6b36f18b8c02615cadf2fdd99a6623ebeff6154。主仓库 HEAD 40da05f988ccd1039558c91a0aecd14435335520，已有 11 个正式文件变更和 19 个新图文件，见 stage0/local.txt、preexisting.patch。32 个 TeX 和远端逐字节一致，使用远端快照（stage0/source.zip）。不使用已有 PDF、过期 ZIP 或旧清单重建正文。原工作包的 baseline、original、superseded 保留。独立仓库位置见 live.path。

按 main → macros → 摘要 → §1–7 与各自图 → references 读入。stage0/inputs.csv 按输入链列出 SHA256，hashes.csv 复算清单前 12 位，单元包括小节前的分隔空行。全匹配。初始锚点缺漏包括下一行的 sec:hyperbolic 和 sec:reduction-main、sec:reduction-closing。第七节仅标题和 sec:conclusion。引言 124–127 行和末行的分组、绿色来源及两处 Fully AI-generated 须共同保留。唯一人工标记为 cor:negative 内的 \reviewed，宏默认关闭。

独立 stage0/source 使用 latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=.. main.tex，40 页，最终日志无警告及坏盒。114 个正文标签、35 个正式数学环境，原叙述逐字见 stage0/statements.csv，含页码及原编号。数学核对见 MATH.md。外部文献另作原文核查，不把引用成功当作来源确认。

## 恢复

发布以后请先看 [恢复说明](RESUME.md)，定稿以 final/published.json、final/inputs.csv 为准。以下是最初的阶段记录。开始编辑时先获取远端 HEAD，对比 stage0/inputs.csv 和工作树。先检查已通过单元的源码、STYLE 和依赖变动。每单元以 units/对应号 下的 source.zip、构建记录及 units.csv 为准。修改过的前置命题须重审下游，出现冲突先保留双方。禁止从头执行迁移覆盖已改稿。
## Stage 1 · 纯迁移

独立提交 9cb0749180263ec7dcc615fdc6db144c3fffea3e，stage1/source.zip。7 份 index、25 份单元、22 份图、主稿及宏与文献共 57 份。引言原 124–127 和 295 行归 index 以包住两小节，§7 标题及标签单独在 index。每次图输入位置不变。A018、A024 仅在工作包。

初次检查发现引言末尾 input 后换行在段末引入额外空格，导致第 5 页换行并牵动后文。将 \par 紧接在该输入之后。重新编译，用 compare.py 核对展开文本、aux、toc、out 全同；108 dpi RGB 光栅及 pdftotext -layout 逐页散列 40/40 相同，见 stage1/page-compare.csv。无新增警告。首轮保留原有分隔空行，此后移到 index 的输入间隔。

## Stage 1 · 锚点

19ffbac（anchors/source.zip）增加 12 个语义标签，给 9 个小节、2 个三级标题和原有闭合式定位。未改计数器、别名或外部编号。把分隔空行移至 index 后，第 3 页末行字距曾受输入行尾影响；各单元输入行末用 % 消去多余空格。checkanchors.py 重检通过，旧 114 个标签含页码完全一致，toc、书签和 40 页逐页渲染与抽文相同。

## Stage 2

对读 §4 全部 944 行与 §3.3。提取的规范见 STYLE.md，校准前副本在 checks。仅以原始稿提炼，不取自动改写段作风格依据。

## Stage 3 · 两个离线小样

checks/U019-pilot.diff 和 checks/U022-pilot.diff 以 anchors 版本为底稿。逐项核对通过，见 checks/calibration-notes.md。已回写 STYLE.md。未提前改动正式单元。接下来按 U004–U025、U001–U003、摘要和参考文献核查。

工作副本使用 live.path 的独立 main，纯结构与锚点提交都在该副本。正式循环用 cycle.py N start、build、done，持续写每个单元的状态、依赖、构建、对照和源树快照。单元阶段暂存下游欠满页，验收以最后独立重编为准。GitHub 工作树待发布前再核对并同步。

## Stage 3 · 正式逐单元修订

- U004 · checked · 区分完整轨道上的共轭对、轨道质量和径向识别，压缩投影说明。见 [核对记录](units/U004/review.md)。

- U005 · checked · 节首先说明底面满支撑与切丛空隙，点明推论在 §4 的用途。见 [核对记录](units/U005/review.md)。

- U006 · checked · 把全局角向构造所需定向与实线上平行法向标架分开。见 [核对记录](units/U006/review.md)。

- U007 · checked · 用同一配对解释切向拉回和余切正向输运，图注明确平坦示例。见 [核对记录](units/U007/review.md)。

- U008 · checked · 压缩重复对偶计算，明确子级数连续性、复双线性测试及 −1 与 0 两个边界项。见 [核对记录](units/U008/review.md)。

- U009 · checked · 把 Han 的正频构造与本文支撑估计分开，补分部积分及变系数消去。见 [核对记录](units/U009/review.md)。

- U010 · checked · 以唯一性问题开场，明确本文多出的反演条件。见 [核对记录](units/U010/review.md)。

- U011 · checked · 明确方向选时的一致性，补有限阶 Taylor 替换与求和损失。见 [核对记录](units/U011/review.md)。

- U012 · checked · 区分局部曲线与整条弱流形在截面上的迹，写明两次返回之间的控制。见 [核对记录](units/U012/review.md)。

- U013 · checked · 明确局部解析性的有效区域，保留两阶段常值性证明，缩短收尾。见 [核对记录](units/U013/review.md)。

- U014 · checked · 解释扭转矩阵为何只有一项，点明从圆盘取得正合性及交叉方向如何决定迹。见 [核对记录](units/U014/review.md)。

- U015 · checked · 明确有限时间命中映射的参数依赖及先在底面逼近的理由。见 [核对记录](units/U015/review.md)。

- U016 · checked · 说明用单个闭曲线流的正倍数逼近，改为比较相交线段对的质量。见 [核对记录](units/U016/review.md)。

- U017 · checked · 将原有流与交数约定合为可引用的定义，补足完备性与非定向权重。见 [核对记录](units/U017/review.md)。

- U018 · checked · 说明扇形面积下界、Liouville 质量、基本域取原像与异度量交点上界。见 [核对记录](units/U018/review.md)。

- U019 · checked · 区分参数圆上的矩形与切平面上的平行四边形，明确两次取极限与可退化情形。见 [核对记录](units/U019/review.md)。

- U020 · checked · 明确带权轨道测度投影到未归一化面积，说明共形导数同时逼近有限个积分。见 [核对记录](units/U020/review.md)。

- U021 · checked · 明确局部缩短只需竞争曲线，补上位移函数常值和变动轨道测度的极限理由。见 [核对记录](units/U021/review.md)。

- U022 · checked · 用固定参数下的长度比证明共同极大点趋零，标明两层指标和回到固定度量的稠密性。见 [核对记录](units/U022/review.md)。

- U023 · checked · 分清 C 上任取与 O 上选取，补从满支撑到指定初值和不改周期的拉回。见 [核对记录](units/U023/review.md)。

- U024 · checked · 提前说明实分布共轭，按椭圆正则、光滑核、递推的次序处理球面。见 [核对记录](units/U024/review.md)。

- U025 · checked · 区别周期提升存在和目标概率提升唯一，写出精确跟踪区间、末端双向误差与统一界。见 [核对记录](units/U025/review.md)。

- U001 · checked · 压缩开篇面积比例说明，分开有限样本与极限，四个主定理原句保持。见 [核对记录](units/U001/review.md)。

### 章节核对

§2–7 的独立源码提交依次为 3247722、4eb9498、0e89abb、f832b57、973ca90、987d3f6。检查展开后的连读稿见 checks/section-2.tex 至 section-7.tex（完整公式，省略绘图指令）。已核两张候选原图，A018 建议合并，A024 建议重画，均未写入论文。§7 无节首正文单元。U001 的四个主定理忽略新定位标签后与基线逐字相同。出处、版本与不可直接查到的部分见 SOURCES.md，数学复核说明见 ISSUES.md。主稿 §1.1、1.2 的绿色和来源说明与 cor:negative 的标记保持。
- U002 · checked · 校正相关工作中各类扰动、测试空间和权重的说明，分别归属两种曲面证明。见 [核对记录](units/U002/review.md)。

- U003 · checked · 依支持、解析刚性与交数两条证明链重排，区分稠密与泛型、变动与固定度量。见 [核对记录](units/U003/review.md)。

§1 连读稿 checks/section-1.tex，独立提交 1d52f5b。各正文单元已完成首轮。摘要和文献见 checks/front，沿用已校准 STYLE。书目无文字改动。末轮将重开第 27 页有关的 U015，解决图式带来的垂直间距问题。
- U015 · 因图式前跨页且第 27 页欠满，复核截面导数与流导数的比较重开。已保留上次记录和源树 checks/history/U015/1。

- U015 · checked · 写明返回时间的导数为何在商空间消失、有限时间命中的依赖及底面逼近的理由。见 [核对记录](units/U015/review.md)。

## Stage 4 · 仅据修订稿反查

初次从零验收树 ae7e4e9 见 checks/referee-first，41 页，latexmk 后另跑一遍三表稳定，最终日志无坏盒或警告。由闭合定理查 6.3、两条剩余集、2、4.5，分别回到 3–4 的支集与刚性、5–6 的流和选择，再单查固定度量。未用 §7 反推主定理。复核 §7 引文时发现 Mamani v2 辅助引理 6.2 若不限制时间有周期反例。核出同一商流的直接平行出处 GR Theorem A、5.1(vii)、Corollary 6.4，与本文写明的 6.1 节时间约定一致。保留原定理引用及论证，另列外部问题。
- U025 · 因复核周期拼接的外部依据，补平行引文重开。已保留上次记录和源树 checks/history/U025/1。

- U025 · checked · 区分周期提升存在与目标概率提升唯一，核查时间误差并补无焦点情形的直接文献出处。见 [核对记录](units/U025/review.md)。

- U008 · 因正频引理在第 14 页但 aux 页码曾提前到 13，需将标签锚入第一句重开。已保留上次记录和源树 checks/history/U008/1。

- U008 · checked · 明确 Fourier 子级数连续性、复双线性测试和两个边界项，修正正频引理页码。见 [核对记录](units/U008/review.md)。

### 定稿首遍逐页检查

9dbd833 在独立目录从零构建，全部 41 页按 112 dpi 查看。stage4-audit.py 验证 39 个书签、127 个标签目标、40 个文献条目、26 个编号公式与原编号、所有链接目标和各单元快照。图和注清晰。第 6–8 页图 3 横隔 Remark 2.3 的两个段落，图 4 夹在证明的一句话之间。第 10–11 页图 6 在 Lemma 3.5 首句后。尝试逐单元改善这两处，须不损及下游分页、字号和交叉引用。没有数学改动。
- U004 · 因图 3 分隔短备注，图 4 穿插闭图证明，复核分页重开。已保留上次记录和源树 checks/history/U004/1。

- U004 · checked · 区分整轨道上的共轭对、轨道质量和径向识别。备注整段紧接图 3。见 [核对记录](units/U004/review.md)。

- U007 · 因图 5 隔开输运说明的配对句，检查第 9–12 页段落衔接重开。已保留上次记录和源树 checks/history/U007/1。

- U007 · checked · 用同一配对解释切向拉回和余切正向输运，保留平坦示例。输运动机与引理相邻。见 [核对记录](units/U007/review.md)。

### 重编与逐段对照

独立仓库 b28c498 在 final/source 中从空目录编译。latexmk 后单跑一次，aux、toc、out 均不变。检查日志、全部书签及标签目标通过，41 页无警告。与首遍像素比较，只有第 6–12 页发生变化。以同一分辨率重新查看这些页，短备注、两处输运说明及引理 3.5 均连续。逐段整理各单元原始行号、现行行号和取舍理由，原始层次不按文本相似度猜配。

### 公式文本层复验

独立试排 checks/extraction 使用 TeX Live 可选的 glyphtounicode-cmr.tex。比对 b28c498 的 41 页图像和 3 个交叉引用文件，均逐字节相同。pdftotext 的异常控制字符从 19 个降到 0 个。只重开主文件导言区，保留上次构建 checks/before-mapping，正文清单哈希保持不变。

### 独立发布与回读

终版 8296035 通过从零编译和各表核对。推送前重查主仓库原 32 份源码及远端 main，仍与 a6b36f1 一致。独立仓库对现有 Overleaf 执行 git push origin main。远端读回 82960356bfc2f3bece24550aa5fa7a97b8588a78，再以新克隆逐项核对 57 个文件，树 7a21003f2aca173ab7f14ef78ee9f619722c97d6。无工作包、旧 PDF、候选图或日志。另开空目录编译回读版。

### 更新本地正式源码

安装前再次比对原 32 份源码、主仓库的原状态以及新克隆。先写 54 个新路径，复查原文件散列才切换 main.tex，旧的 7 节与 22 件图移存至 stage0/local-retained。原入口、宏和书目也留有副本，复算 32/32 与基线相同。现有 AGENTS.md、旧的 main.pdf 和 overleaf-source.zip 保持原样。主仓库未暂存、提交或推送。

### 回读编译完成

新克隆独立编译无警告。aux、out、toc、41 页逐页图像与文字、211 个命名目标和 348 个链接区域均与最终交付版一致。57 份 TeX 在回读仓库、编辑仓库、本地正式树和交付目录逐字节相同。详见 [同步记录](SYNC.md)。

### 交付包复核

从 final/source.zip 解压，隔离个人 texmf 和 latexmk 配置后重新编译，最终日志干净。41 页、全部跳转及引用文件仍一致，见 final/stock-compare.csv。三页验收报告逐页查看。离线对照稿内嵌两版原始 PDF 和两件候选预览。以九种宽度作 78 组浏览器检查，修正窄屏长文献调用的折行后全部通过，实测命题的原编号与定稿编号分别打开第 31 和 32 页。

### 全部陈列与行内记号

[公式复读](FORMULAS.md) 补齐原稿 106 组和定稿 108 组无编号陈列的去向，另列摘要及正文两版的行内数学片段与准确行号。侧重检查了 −k 的配对、−2ij 和 −4j、覆盖的 1/2、切平面差集的方向、同一极大点的 +2t 和周期误差。此轮只补充证据，未再改动正式论文。

## 本轮结案

2026-12-18 23:02 UTC 复读 Overleaf main 为 82960356bfc2f3bece24550aa5fa7a97b8588a78。25 项 checked，0 项 blocked，22 件正式图和 2 件候选图均已处理。独立检查程序在新克隆和本地正式目录通过。对临时副本中人为引入的一处 U013 变动能返回非零状态，且定位到正确文件与标签。[验收报告](REPORT.md) 汇总结果、限制、作者亲读处和交付链接。后续请按 [恢复说明](RESUME.md) 从本轮发布版开始，先保留新的人工改动。


## 后续符号修订

以本轮结案的 8296035 为新基线。交付历史已冻结在 final/records 和原审阅包。后续逐单元记录见 [notation/PROGRESS.md](notation/PROGRESS.md)。


### 符号修订结案

2026-12-18 23:48 UTC 当前发布为 ff02169c1362c39c6de66f771c39f9b73adce33c，独立回读完整。25 个单元中 17 个有修改，8 个逐字保留，0 个阻塞。正式图源 23 件，另有 2 件候选。定稿 42 页，原有 127 个标签和编号全部保留。见[符号验收报告](notation/REPORT.md)、[最新对照](notation/final/review.html)、[校验清单](notation/DELIVERY.sha256)与[恢复说明](notation/RESUME.md)。上一版交付和本轮比较稿均可独立核验。

## 返回映射对照图结案

2026-12-19 01:16 UTC 在 ff02169 上只重开 U012，按作者提供的 TikZ 原件新增 A026，对应第 18 页图 9。U012 的原有两图与余下 24 个单元均保持。20 幅编号图、4 个无编号图式、2 件候选，0 个阻塞。更新单元、图件及引用页码，保留之前两次交付。新版本 6c32e7e1ae4530b694a54c5eac5e28b3edb409f6 已由 Overleaf 独立回读，43 页渲染与 59 个输入一致。审阅包重新解压核验通过。见[本轮过程](return-models/PROGRESS.md)、[报告](return-models/REPORT.md)、[交付校验表](return-models/DELIVERY.sha256)和[恢复入口](RESUME.md)。

## Kupka–Smale 横截性图结案

2026-12-19 01:32 UTC 以 6c32e7e 为起点，按作者引导句与 TikZ 新增 A027。在第 23 页定义 4.5 后插入图 12，图注回引命题 4.4。仅重开 U014，另 24 个单元逐字保留，0 个阻塞。21 幅编号图、4 个无编号图式、2 个候选。更新页码与引用，旧交付保留。Overleaf main 提交 cbf6b0318e77bf62c015f9714295289abba51386 已重新克隆核验。60 份输入、43 页渲染及全部目标和链接区域吻合。审阅包解压验证通过。见[过程](ks-transversality/PROGRESS.md)、[报告](ks-transversality/REPORT.md)、[交付校验](ks-transversality/DELIVERY.sha256)和[恢复入口](RESUME.md)。

## 第四节重构与图 15 结案

2026-12-19 02:38 UTC　第 4 节自 cbf6b03 经 3b3f1f5 发布至 4e4ae68deea47d2eb323741caca2a5cad6c8d915。第二个提交只修订引理 4.9 公式后的标点。保留本轮之前的源码和版本记录。U010–U015 逐单元验收，19 个单元原样复核，0 个阻塞。图 15 改为作者的三联版，另 24 件已用图源保留。正文 46 页，第四节在第 16–33 页。保留原有 129 个标签编号及 36 项正式数学陈述，增加两个三级标题。远端独立重克隆和 ZIP 从空目录编译，逐页核对一致。GitHub 主仓库无提交或推送。

[全稿](section-4/final/main.pdf) · [编译源码](section-4/final/source.zip) · [中文报告](section-4/final/report.pdf) · [独立审阅](section-4/REFEREE.md) · [范围疑点](section-4/ISSUES.md) · [离线校读](section-4/final/review.html) · [阶段记录](section-4/PROGRESS.md) · [核验及恢复](section-4/RESUME.md) · [校验表](section-4/DELIVERY.sha256)

## Geodesic currents 记号修订结案

2026-12-19 04:21 UTC　以 Overleaf 4e4ae68 为起点，在独立仓库发布 0da7531fa042da8ac24f65bc9a7fcbfc1e3d6734。交付前再查远端 main 与新克隆一致。正式稿仅更新 12 份 TeX。9 个正文单元经修订验收，另 16 个原样核对，0 个阻塞。保留 21 幅图、4 个无编号图式、2 个候选图。核对 63 处新宏、16 处交数、12 处系数及 16 个遍历重数算例。新增定义 5.3 和 5.4，保留原有标签和全部公式号、图号。47 页全稿无编译警告。交付源码包与远端新克隆逐页复编相符。完整审阅包在空目录通过校验，含 44 组离线排印稿与源文对照。GitHub 主仓库未暂存、提交或推送。

[论文](currents/final/main.pdf) · [源码](currents/final/source.zip) · [中文报告](currents/final/report.pdf) · [数学核查](currents/MATH.md) · [引文说明](currents/ISSUES.md) · [审阅入口](currents/final/review.html) · [校验与恢复](currents/RESUME.md) · [版本记录](currents/PROGRESS.md) · [外层校验表](currents/SHA256SUMS)
