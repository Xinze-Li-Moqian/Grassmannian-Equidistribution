# 当前发布与核验

**Overleaf main 已核对至 0da7531。** 从 4e4ae68 的定稿出发，统一 geodesic currents 的记号。第 34 页的定义 5.3 引入计数流，第 36 页的定义 5.4 构造 Liouville 流。第 37 页给出长度与交数的换算。四个主结果及归一化保持不变。

[47 页定稿](currents/final/main.pdf) · [60 份正式 TeX](currents/final/source.zip) · [五页中文报告](currents/final/report.pdf) · [离线校读](currents/final/review.html) · [完整审阅包](currents/final/review-package.zip)

[本轮验收](currents/REPORT.md) · [记号对照](currents/NOTATION.md) · [数学复核](currents/MATH.md) · [引文疑点](currents/ISSUES.md) · [修改文件](currents/final/changes.csv) · [单元表](units.csv) · [图件表](assets.csv) · [写作规范](STYLE.md) · [校验表](currents/SHA256SUMS) · [工作记录](currents/PROGRESS.md) · [恢复说明](currents/RESUME.md)

在当前工作流目录执行下列命令，核对本地正式稿。若以后有其他作者的修改，请先保留各方版本，再比较需要重开的单元。旧发布及原始 PDF、ZIP 均保留，当前交付位于 currents/final。

~~~sh
python3 currents/verify.py --compare ../../overleaf
~~~

## 历史版本 4e4ae68

**第四节重构与图 15。** 第四节在[第 16–33 页](section-4/final/main.pdf#page=16)。新增 §4.4.4 选取度量与双曲轨道，§4.5.5 从稠密性推出泛性。作者三联图 15 紧接第 30 页的引理 4.9，位于[第 31 页](section-4/final/main.pdf#page=31)。

[46 页论文](section-4/final/main.pdf) · [60 份 TeX](section-4/final/source.zip) · [图 15](section-4/final/figure-15.pdf) · [六页报告](section-4/final/report.pdf) · [离线校读](section-4/final/review.html) · [完整审阅包](section-4/final/review-package.zip)

[本轮说明](section-4/REPORT.md) · [记号对照](section-4/NOTATION.md) · [另列疑点](section-4/ISSUES.md) · [单元表](section-4/units.csv) · [图件表](section-4/assets.csv) · [写作规范](section-4/STYLE.md) · [校验值](section-4/DELIVERY.sha256) · [工作记录](section-4/PROGRESS.md) · [恢复步骤](section-4/RESUME.md)

以下命令核对第四节定稿和后续记号修订的起点。

~~~sh
python3 section-4/verify.py --compare currents/base/source
~~~

## 历史版本 cbf6b03

此轮在定义 4.5 后加入图 12。[43 页论文](ks-transversality/final/main.pdf) · [源码](ks-transversality/final/source.zip) · [图 12](ks-transversality/final/figure-12.pdf) · [试读](ks-transversality/final/review.html) · [报告](ks-transversality/REPORT.md) · [历史单元](ks-transversality/units.csv) · [图件](ks-transversality/assets.csv) · [审阅包](ks-transversality/final/review-package.zip) · [校验表](ks-transversality/DELIVERY.sha256)

~~~sh
python3 ks-transversality/verify.py --compare section-4/base/source
~~~

## 历史版本 6c32e7e

加入返回模型图的[43 页论文](return-models/final/main.pdf)、[图 9](return-models/final/figure-9.pdf)、[验收说明](return-models/REPORT.md)、[历史单元](return-models/units.csv)、[图件](return-models/assets.csv)、[审阅包](return-models/final/review-package.zip)和[校验表](return-models/DELIVERY.sha256)均保留。使用以下命令可核对图 12 插入前的起点。

~~~sh
python3 return-models/verify.py --compare ks-transversality/base/source
~~~

## 历史版本 ff02169

符号修订后的[42 页论文](notation/final/main.pdf)、[原报告](notation/REPORT.md)、[历史单元](notation/units.csv)、[历史图件](notation/assets.csv)、[当时的工作包](notation/final/review-package.zip)及[校验清单](notation/DELIVERY.sha256)保留于 notation 目录。使用下列命令可核验该轮交付及本轮起点。

~~~sh
python3 notation/verify.py --compare return-models/base/source
~~~

## 历史版本 8296035

以下记录仅适用于上次交付，旧版 final 目录保留以便追溯。该轮使用的[规范](final/records/STYLE.md)、[单元表](final/records/units.csv)和[图件表](final/records/assets.csv)已单独归档。

已发布版本为 82960356bfc2f3bece24550aa5fa7a97b8588a78。以 [回读记录](final/published.json) 和 [输入文件表](final/inputs.csv) 为准。独立 Overleaf 仓库和备份只用于检验，不需要它们即可阅读或编译。主仓库没有提交。

- 先读[三页验收报告](final/report.pdf)或[带证据链接的报告](REPORT.md)。[离线对照](final/review.html) 内嵌原稿和定稿 PDF。在浏览器打开可按章节、单元、公式标签、图号、文献和关键词检索。使用逐词着色时，原稿橙色、定稿绿色。拆分和合并的段落只作原文并列。内嵌 PDF 在新标签页打开，部分阅读器可能忽略页码参数，可按显示的页码直接定位。
- [可编译源码](final/source.zip) 只含定稿 57 个 TeX 文件，解压后 main.tex 在根目录。[审读说明](final/records/STYLE.md) 和所有检查材料均不参与论文编译。请勿把整个审读工作包导入 Overleaf。
- 完整工作包保留各轮原件。打包副本不含个人路径记录、预先存在的工作区差异和 Git 凭证，日志中只将用户目录和随机临时目录替换成占位词。原始日志保留在本地。校验表按打包后的实际字节计算。
- 各单元目录的 main.pdf 和 main.log 是当时全文快照，后续章节可能尚未修订。U003 与 U018 的旧日志各有一次下游欠满页，终审均已消除。各次复开前的版本在 checks/history。单元 review.md 末尾是定稿索引。

## 离线核验

在解压出来的工作包根目录运行。Python 3.9 及以上，只使用标准库。不会修改论文、调用网络或推送仓库。

~~~sh
python3 verify_delivery.py
~~~

要比较另一个源码目录，使用同一命令并在末尾加上 `--compare` 和包含 main.tex 的目录路径。已知包内可用的例子如下。

~~~sh
python3 verify_delivery.py --compare final/source
~~~

包内 CHECKSUMS.sha256 覆盖每个被打包的文件，清单本身除外。脚本还会比较各版输入、两份清单、25 组稿件和规范散列、逐段文本、图件归属、主结果、编号和无编号陈列及行内数学位置、目录文件、回读构建、页面图像和交互稿内嵌的两份 PDF。它只验证一致性，数学审读结论与限制另见 [REFEREE.md](REFEREE.md)、[ISSUES.md](ISSUES.md)、[SOURCES.md](SOURCES.md)。

## 从零编译

在可编译源码解压后的根目录运行，指定一个新的输出目录。默认引擎为 pdfLaTeX。参考文献直接由 references.tex 提供，无外部数据库。

~~~sh
mkdir build
latexmk -norc -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=build main.tex
pdflatex -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=build main.tex
~~~

本轮用 TeX Live 2026。最后一次额外编译前后核对 main.aux、main.toc、main.out。不同时间生成的 PDF 可以有不同散列。验收用文字、图像、命名目标和链接逐项比较。TeX Live 中的可选字符映射文件若缺失，导言区会跳过，影响部分符号的复制。用其他字体或 TeX 版本重编，分页也可能变化。

## 有后续作者改动时

1. 在新目录克隆[现有 Overleaf 项目](https://www.overleaf.com/project/6b1db90be7923ed7e3c571b0)的 Git 仓库。读远端 HEAD，同时对照本地源树和本轮输入表。以前述命令的 `--compare` 检查两个目录。变化时会列出新增、缺失或修改的路径，返回非零状态。先另存双方修改，不要把旧快照直接覆盖到远端或工作树。
2. 从 main.tex 重新展开输入，查 [单元表](final/records/units.csv) 的 source、anchor 和 verified_hash，及[图件表](final/records/assets.csv) 的 host_file、input_at、sha256。定位时优先语义标签，原稿位置用 baseline_source 与 baseline_span。旧路径或编号改变时保留 ID，新对象从现有最大号后追加。
3. 重开变动单元及其调用方。可从 [调用位置](final/references.csv)、[标签映射](final/labels.csv)、[书目调用](final/citations.csv) 与[证明依赖](MATH.md) 双向核对。文字中没有显式引用的依赖仍须按证明阅读。宏、总入口、书目、规范变动时另查全部受影响单元。不要把回归检查等同于作者标记。
4. 每次沿用单个单元的审读、编辑、图件检查、整稿编译、复看与新快照流程。单元版本含当时所有 TeX，若只想还原某段，先在临时目录解压并做三方比较。纯迁移和补锚点版本分别见 [9cb0749](stage1/source.zip) 和 [19ffbac](anchors/source.zip)。
5. 发布前后按项目 AGENTS.md 复核，独立 Overleaf 仓库正常推送后再读取远端。若发现冲突，隔离该单元和依赖项。包内没有自动发布功能。
