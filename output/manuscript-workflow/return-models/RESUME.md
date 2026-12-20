# 版本、复编与恢复

[当前报告](REPORT.md)涵盖符号和图 9 两轮修订。Overleaf main 的交付提交为 6c32e7e。若远端已有后续编辑，以最新稿为准，先比较差异并保留人工修改。

|版本|论文|源码|比较用途|
|---|---|---|---|
|8296035|[41 页](before/main.pdf)|[57 份 TeX](before/source.zip)|符号修订前的版本|
|ff02169|[42 页](base/main.pdf)|[58 份 TeX](base/source.zip)|加入模型图前的版本|
|6c32e7e|[43 页](final/main.pdf)|[59 份 TeX](final/source.zip)|定稿|

## 阅读与核对

- [六页报告](final/report.pdf)与[离线审阅页](final/review.html)的原稿均指 8296035。离线页内嵌原稿、定稿、图 9 矢量版与报告。下载后用本机浏览器打开。部分 PDF 阅读器会忽略页码参数，可按显示页码定位。
- [单元清单](units.csv)和[图件清单](assets.csv)中的 baseline 指 ff02169。status 表示本次图件修订，combined_status 表示自 8296035 起的累计状态。每个单元目录保存本次逐段记录。单独核对图 9 时先看 [U012](units/U012/review.md)。
- [两轮段落表](final/paragraphs.csv)、[两轮符号表](final/notation.csv)、[陈列表](final/displays.csv)、[行内数学](final/inline.csv)及文件名以 notation- 开头的陈述与公式表取 8296035 作原稿。文件名带 -delta 的表、[本次陈述表](final/statements.csv)、[本次公式表](final/equations.csv)、[补丁](final/manuscript.diff)只比较 ff02169 和 6c32e7e。
- [核对记录](PROGRESS.md)和[回读结果](final/published.json)记录各步骤。[交叉引用](final/references.csv)、[原始引文](final/citations.csv)及[书目](final/literature.csv)按定稿更新。审稿疑点见[单独记录](ISSUES.md)。

## 离线核验

在解压的审阅包根目录执行。使用 Python 3.9 及以上的标准库，只读校验，无网络或 Git 操作。

~~~sh
python3 verify.py
python3 verify.py --compare final/source
~~~

第二条可换成其他包含 main.tex 的目录。若有变化，程序列出相关文件和单元。先核对论文实际输入、引用和依赖，再在独立目录更新。不要用归档覆盖后来修改的文件。压缩包内的 CHECKSUMS.sha256 覆盖除自身外的所有入包文件，日志中的本机用户路径与随机临时目录已替换为占位词。

## 重编

论文只需要[定稿源码](final/source.zip)。解压后在含 main.tex 的目录执行以下命令，使用空的输出目录。已在 TeX Live 2026 下测试。

~~~sh
mkdir build
latexmk -norc -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=build main.tex
pdflatex -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=build main.tex
~~~

图 9 的 figure 环境、英文图注和标签保留在[正文](final/source/sections/04-rigidity/20-hyperbolic-orbits.tex)中。单独的 [TikZ 源文件](final/source/figures/04-rigidity/20-hyperbolic-orbits/30-linear-return-models.tex)只负责绘图。提供的[单图 PDF](final/figure-9.pdf)包含正式图注，独立预览的计数器设定不进入论文。

中文验收报告可在 reports 目录用 XeLaTeX 编译 report.tex，需要 LXGWNeoZhiSong、LXGWNeoXiHei 和 Latin Modern Math。论文无需中文字体。编译时间戳与文件标识可能使 PDF 字节不同，验收另比较文字、链接、目标坐标和逐页渲染。
