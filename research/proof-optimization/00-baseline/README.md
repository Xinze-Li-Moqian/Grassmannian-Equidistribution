# 研究基线

2026-12-19 UTC，工作树以 40da05f988ccd1039558c91a0aecd14435335520 为 Git 基点。并行工作含未提交文件，[状态](git-status.txt)与[基点](head.txt)须一起理解。只在新目录建立候选，不对正式稿执行还原、合并或远程操作。

## 可复核的对象

* [原始文件快照](sources-and-history.zip)保存 1,210 个常规文件，共 85,466,428 字节的压缩包。范围是 overleaf、formalization、research、archive，另有项目说明与下述阅读本及 aux。排除本研究目录、.lake、.git、缓存、系统索引和符号链接。包括历史材料和日志，只供本地溯源。新版导出包不应夹入此档案。
* [逐文件摘要](files.sha256)与[压缩包摘要](archive.sha256)。在 proof-optimization 下运行 `python3 00-baseline/check_snapshot.py` 同时验档与各项内容。加 `--live` 列出当下的差异，它们可能来自其他会话。采集采用仅新建模式，无覆盖路径。
* [正式稿阅读本](reading-copy.pdf)来自 output/manuscript-workflow/currents/final/main.pdf，SHA-256 为 d151d0878dfe07bc2acee4ca0298ac7465f518346f6aa7984c18a6edfcab5977。共 47 页，书目在第 46–47 页。以工作树的 60 个 TeX 文件为文本依据，含拆分的章节、宏、插图、书目，主文件未输入附录。先前对照过构建源，本轮按冻结版本复核。不要取旧的 overleaf/main.pdf 代替。以 texcount -inc -sum -total 记录正文 15,116 词、标题 197 词、图注等 821 词、165 个行间公式、21 幅浮动图，另有行内示意图。TeXcount 不等同于数学内容量。
* [旧证明依赖](dependencies.md)与[逐节阅读记录](../../literature-review/01-manuscript.md)互补。研究中的公式编号一律注明版本。旧 Lean 目录和早期归档的数字编号与正式稿有错位，以数学对象和标签匹配。

## 版本分层

| 层次 | 实际内容及本轮用途 |
|---|---|
| 工作树正式稿 | §§1–7。§3 用三时刻和弱支撑，§4 用解析、同宿与逼近，§§5–6 用无向 currents 和共同选参。保留所有原证明、插图、绿色标记和署名。 |
| 前期文献审查 | [文献索引](../../literature-review/README.md)、七个专题、引用审计和数份缩短笔记。区分已经发表、预印本、二手定位、原作者结论与额外推论。 |
| 光滑候选 | [替代证明](../../alternative-rigidity/mathematical-proof.md)、候选 §4、独立来源核验。这里已有局部开片、非退化稠密、单侧延拓、定向双盖的方案。另一个会话在基线后新增了[双轨同时观察](../../alternative-rigidity/no-width-rigidity.md)。该文作为补读，不能把运行中的日志视为冻结的证明。 |
| 变分候选 | [报告](../../reports/曲面%20Weyl%20定律与等分布证明.md)和[工作笔记](../../research_notes/曲面%20Weyl%20定律与等分布证明/)。首次到达、平方扰动、Poisson 符号与角分布分支已有推导。本轮重新审查相对泛性、等号、测度正则性及统一选择。 |
| 历史路线 | [研究史](../../PROOF-HISTORY.md)、[审稿档案](../../../archive/audit/AUDIT.md)、[独立修补](../../../archive/audit/G1_INDEPENDENT.md)、[原始补证](../../../archive/paper/G1.md)。早稿的 G1 是对有限正则度引用同宿定理的担忧。正式稿用光滑扰动和有限阶持续性处理。按本轮光滑路线，该问题完全退出主证明，但原同宿判据有不同的局部假设，值得保留。 |
| 形式化 | [Lean 项目](../../../formalization/README.md)及 [obligations](../../../archive/lean/OBLIGATIONS.md)。原四个入口在项目内仍分别依赖 9、9、8、1 项外部断言。独立光滑候选的显式前提另计。库的编译成功、无新增 axiom、无项目外部依赖、证明了论文中某项几何结论是四个不同判断。 |
 
本轮没有把历史 14 页稿用来计算降幅。也没有将其他会话的新结论追溯为原刊稿内容。
