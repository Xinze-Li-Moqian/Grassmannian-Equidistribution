# 记号修订的交付与恢复

**本轮交付为 Overleaf main 的 0da7531。** 起点为 4e4ae68，25 个单元和 25 件在用图源都已复核。保留原有 2 件未入稿的候选图。没有待处理单元。

[47 页论文](final/main.pdf) · [完整可编译源码](final/source.zip) · [中文报告](final/report.pdf) · [离线校读](final/review.html) · [修改清单](final/changes.csv) · [21 项记号对照](NOTATION.md) · [验收详情](REPORT.md)

建议先核对[计数流与重数](final/main.pdf#page=34)、[密度与交数](final/main.pdf#page=36)及[同一列流的度量变分](final/main.pdf#page=41)。离线校读只需打开单个 HTML 文件，支持按主题、记号或 TeX 检索。正文拆开原段的地方，在原稿栏保留了相关段落。

## 独立核验

解压完整审阅包后进入 currents 目录，使用 Python 3.9 或更新版。以下命令只读，均无需联网或第三方库。

~~~sh
python3 verify.py
python3 verify.py --compare final/source
python3 verify.py --compare final/source.zip
~~~

在原项目的 output/manuscript-workflow 目录核对正式稿时执行下列命令。

~~~sh
python3 currents/verify.py --compare ../../overleaf
~~~

[包内校验表](DELIVERY.sha256)覆盖论文、源码、逐项记录与校读文件。外层工作目录另有 SHA256SUMS 用于核对完整 ZIP，包内不包含该 ZIP 自身。独立核验检查文件是否和本次发布记录相符。数学论证与文献适用范围请读[数学复核](MATH.md)、[问题记录](ISSUES.md)和[核查出处](SOURCES.md)。

## 从空目录重编

将 [60 份 TeX](final/source.zip) 解压到一个空目录，在其中运行下列命令。论文使用 pdfLaTeX，本次验收环境是 TeX Live 2026。报告和候选图不参与论文编译。

~~~sh
latexmk -norc -pdf -interaction=nonstopmode -halt-on-error -file-line-error main.tex
pdflatex -interaction=nonstopmode -halt-on-error -file-line-error main.tex
~~~

复编时以版面与交叉引用为准。PDF 的文档标识和生成日期可随编译时间变化。三次独立编译的渲染核对见[源码包复编](final/stock-compare.csv)和[远端克隆复编](final/remote-compare.csv)。[原稿](base/main.pdf)和[原稿源码](base/source.zip)便于回溯。

## 下一轮改动

先拉取新的独立 Overleaf 工作副本，结合[发布记录](final/published.json)与[逐文件摘要](final/remote-files.csv)核对远端和本地。遇到新改动，先保留各边，再按修改范围复阅相应单元。不要将历史快照直接覆盖到更新后的稿件。局部依赖包括 §5.1 对提升和重数的约定、§5.2 的横截积分、§5.3 的交数下界、§6.2 的变分和引言。§7.2 对商流的论证不依赖计数流逼近。

[单元状态](units.csv) · [图件状态](assets.csv) · [逐单元编译](records/status.csv) · [工作记录](PROGRESS.md) · [风格规范](STYLE.md) · [两幅备选图](CANDIDATES.md)

单元表中的证据路径以包含 currents 的目录为起点。单元的正文路径则相对于 final/source。原工作区保留早期发布与备份。独立仓库仅同步论文 TeX。
