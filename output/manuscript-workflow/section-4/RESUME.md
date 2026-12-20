# 第四节与图 15　交付和恢复

**Overleaf main 已核对至 4e4ae68。** 本轮从 cbf6b03 的 43 页稿起步。定稿 46 页，第四节在第 16–33 页。六个单元验收完毕，余下十九个原样核对。文稿、清单和图件均无待处理单元。

[论文](final/main.pdf) · [可编译源码](final/source.zip) · [中文报告](final/report.pdf) · [离线校读](final/review.html) · [基线](base/main.pdf) · [本轮差异](final/manuscript.diff) · [发布记录](final/published.json)

## 建议先读

- [第 21–23 页](final/main.pdf#page=21)的命题 4.4。区分解析性给出的局部常值与单侧频率给出的全局传播。
- [第 25–29 页](final/main.pdf#page=25)的截断模型、引理 4.7 和 §4.4.4。检查非零扭转的来源、真实迭代的余项及迹的符号，并核对周期倍次。
- [第 29–33 页](final/main.pdf#page=29)的定向覆盖、引理 4.9 与 §4.5.5。第 30 页的两个方程分别对应[图 15](final/figure-15.pdf)中的两个横截面。

[逐节说明](REPORT.md) · [反向核查](REFEREE.md) · [数学细节](MATH.md) · [记号对照](NOTATION.md) · [引文依据](SOURCES.md) · [另列的疑点](ISSUES.md) · [风格规范](STYLE.md)

## 独立复核

在解压目录运行下列命令。核对脚本只读，使用 Python 3.9 或更新版本的标准库。第一行核对完整性、源文件、定位、版本和审阅记录。第二行可选，将路径换成含 main.tex 的稿件目录。存在差异时列出单元和路径，退出码为 2。

~~~sh
python3 verify.py
python3 verify.py --compare /path/to/overleaf
~~~

[校验脚本测试](checks/verify-test.json)保留了对定稿和已知旧稿分别执行比较的结果。包内 CHECKSUMS.sha256 包含各交付条目的散列，不含清单自身。工作区另有 DELIVERY.sha256，包含工作包本身。两者均在本目录运行核对。日志中本机用户目录及临时路径已省去。

另取空目录解压 final/source.zip，进入含 main.tex 的目录后用 TeX Live 的 pdfLaTeX 和 latexmk 编译。

~~~sh
latexmk -norc -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=build main.tex
~~~

[逐页记录](final/pages.csv)、[引用](final/references.csv)、[标签](final/labels.csv)、[定稿检查](final/audit.json)、[克隆复编](final/remote-compare.csv)和[源码包复编](final/stock-compare.csv)使用同一版面。PDF 生成时间、文档标识及本机 TeX 版本可能影响散列。论文不依赖中文字体。中文报告单独用 XeLaTeX 排印，复编该报告需安装 reports/report.tex 指定的 LXGWNeoZhiSong 和 LXGWNeoXiHei 等字体。

## 记录与后续更新

1. [单元](units.csv)和[图件](assets.csv)沿用总工作区的相对路径。单独解压后，证据路径去掉开头的 `section-4/` 即可。正文和图件源文件相对 `final/source/` 定位。两件[候选图](CANDIDATES.md)未纳入正文。checked 表示本轮编辑核查通过，不代表作者人工审阅。
2. [单元记录](records/unit-status.csv)列出逐轮校样目录，各附当时的完整输入、差异、日志与 PDF。[工作记录](PROGRESS.md)标明过渡版本与定稿的区别。[校读索引](final/reading-index.csv)按数学内容对应 87 组文字，包含跨小节移动。[五组抽查](final/samples.csv)按操作类别抽取。各组来自第一版抽查，已经对照最后校样重核。[全文定位](final/paragraphs.csv)另按单元覆盖全文。
3. base 是直接起点。3b3f1f5 是第一次发布，[最终校样](records/last-proof.diff)只校正第 30 页的一处标点。before 中保留较早的全篇符号修订前后版本。stage0 保存初次提取文风所依据的第三、四节。supplied 收录作者的图 15 源件。正式版本以 final 为准。
4. 继续编辑前，先在独立目录取得 Overleaf 最新稿，对照[发布时逐文件记录](final/remote-files.csv)及当前本地文件。若发现新改动，先逐处保留并复核受影响的单元及其依赖。不要以存档覆盖较新稿。按项目约定只在独立的 Overleaf 仓库发布正式源码。报告、校样和构建产物留在本地，GitHub 主仓库不参与发布。

