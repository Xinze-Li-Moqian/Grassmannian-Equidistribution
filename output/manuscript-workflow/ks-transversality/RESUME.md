# 版本与恢复

[本轮报告](REPORT.md)对应 Overleaf main 提交 cbf6b03。下表保留符号修订、返回模型图和 Kupka–Smale 图的比较起点。若远端已有更晚版本，先核对后来的编辑并合并，勿用归档覆盖。

|提交|论文|源码|用途|
|---|---|---|---|
|8296035|[41 页](before/main.pdf)|[57 份 TeX](before/source.zip)|符号修订前的版本|
|ff02169|[42 页](before/notation-main.pdf)|[58 份 TeX](before/notation-source.zip)|完成符号修订|
|6c32e7e|[43 页](base/main.pdf)|[59 份 TeX](base/source.zip)|加入图 9，本轮插入图 12 前的版本|
|cbf6b03|[43 页](final/main.pdf)|[60 份 TeX](final/source.zip)|当前交付|

## 审阅

- [图 12](final/figure-12.pdf)见[论文第 23 页](final/main.pdf#page=23)。定义、引导句、图、图注同页。[U014](units/U014/review.md)记录核对过程。图号由 LaTeX 计数器生成，标签为 fig:ks-transversality。图注中使用 prop:analytic 回引命题。
- [七页报告](final/report.pdf)与[离线审阅页](final/review.html)中的原稿为 8296035。下载 HTML 后用浏览器直接打开。选择“只看截面”以比较两行。部分阅读器会忽略 PDF 页码参数，可按显示页码定位。
- [单元清单](units.csv)和[图件清单](assets.csv)中的 baseline 指 6c32e7e。status 记录本轮，combined_status 记录自 8296035 起的累计状态。A027 是 U014 的新增图件。A018、A024 依旧为候选。人工审读标志只由作者决定。
- [段落表](final/paragraphs.csv)、[符号表](final/notation.csv)、[陈列公式](final/displays.csv)、[行内数学](final/inline.csv)与 notation- 开头的[正式陈述](final/notation-statements.csv)和[公式表](final/notation-equations.csv)均以 8296035 为起点。带 -delta 的表、[本次陈述](final/statements.csv)、[本次公式](final/equations.csv)与[补丁](final/manuscript.diff)只比较最近两个版本。
- [进度](PROGRESS.md)、[远端回读](final/published.json)、[交叉引用](final/references.csv)、[各处引文](final/citations.csv)和[书目](final/literature.csv)对应当前版本。疑点另见[数学记录](ISSUES.md)。

## 离线核验

在解压的审阅包根目录执行以下命令。使用 Python 3.9 及以上的标准库，只读检查，不访问网络。

~~~sh
python3 verify.py
python3 verify.py --compare final/source
~~~

可将第二条中的 final/source 换成另一份含 main.tex 的项目目录。若内容有变化，程序会列出相关文件和单元。先检查正文、依赖、引用及图件，再从有变化的单元继续。压缩包中的 CHECKSUMS.sha256 覆盖除自身外的全部文件，编译日志中的用户路径和临时目录已替换为占位词。

## 重编

只需解压[当前源码包](final/source.zip)，在含 main.tex 的目录内使用空的输出目录。已在 TeX Live 2026 下测试。

~~~sh
mkdir build
latexmk -norc -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=build main.tex
pdflatex -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=build main.tex
~~~

图 12 的 figure 环境、英文图注和标签在[§4.4 正文](final/source/sections/04-rigidity/40-finding-orbit.tex)，[单独的 TikZ 文件](final/source/figures/04-rigidity/40-finding-orbit/05-ks-transversality.tex)只负责绘图。带正式图注的[单页预览](final/figure-12.pdf)可以用[独立入口](checks/figure/source/main.tex)重编，进入该文件所在目录再运行上述命令。编译所得为信纸大小的单页。在同一目录运行下列命令裁边，可得到与交付件相同的 435 × 277 bp 画幅。独立预览只显示命题号，论文中可点击该号跳到命题。

~~~sh
pdfcrop --margins 10 build/main.pdf build/figure-12.pdf
~~~

中文报告使用工作包内 final/source 中的宏、接触形式图式及 final 下的两份单图。保留目录结构，在 reports 目录使用 XeLaTeX 编译 report.tex，需 LXGWNeoZhiSong、LXGWNeoXiHei 及 Latin Modern Math。论文自身无需中文字体。编译时间戳与文件标识可能使 PDF 字节不同，验收另外比较文本、目标坐标、链接与各页渲染结果。
