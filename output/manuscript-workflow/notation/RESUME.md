# 符号修订的核验与恢复

本轮所有单元已验收。当前源码对应 Overleaf main 的 [ff02169](final/published.json)，比较起点是 8296035。阅读可从[论文](final/main.pdf)、[对照报告](final/report.pdf)或[离线审阅页](final/review.html)开始。审阅页内嵌原稿、定稿和报告，浏览器可直接打开，不发送联网请求。部分 PDF 阅读器会忽略页码参数，可按页面提示手动定位。

## 文件用途

- [论文源码](final/source.zip)在根目录包含 main.tex。用 pdfLaTeX 编译，TeX Live 2026 下已测试。直接在解压出的源码目录使用 `latexmk -norc -pdf -interaction=nonstopmode -halt-on-error -file-line-error main.tex`。整个审阅包包含多版源码，不要整包导入 Overleaf。
- [验收索引](REPORT.md)、[STYLE](STYLE.md)、[单元表](units.csv)、[图件表](assets.csv)、[数学疑点](ISSUES.md)和[进度记录](PROGRESS.md)均按本次发布归档。[全部变化](final/changes.csv)保留变动行号与原文。单元表以单元编号定位当前目录，以 verified_hash 和 baseline_hash 分开标识两版。
- [定稿目录](final/source/main.tex)和[本轮比较稿](base/source/main.tex)分别含完整的 58 份和 57 份 TeX。stage0 中的 §3 和 §4 仅保留最初提炼文体时的样本。上一轮的核对底稿、校准片段和两幅候选图保持原来的版本。
- [快照表](final/checkpoints.csv)按实际处理顺序列出 27 次编译。各单元中的 PDF 是当时的全稿。前两个单元重开前的文件放在 checks/history，复验结果在 units。定稿全稿页码以[逐页核查表](final/pages.csv)为准。
- [五页报告的排印文件](reports/report.tex)单独使用 XeLaTeX，在 reports 目录中编译，需 TeX Live 中的LXGWNeoZhiSong.ttf、LXGWNeoXiHei.ttf 和 Latin Modern Math。论文不依赖这些中文字体。报告引用两版正文，内部交叉引用及文献号按定稿展开，行号与原始片段摘要见[节选表](final/excerpts.csv)。

## 离线校验

在审阅包解压后的根目录运行下列命令，使用 Python 3.9 或以上版本的标准库。程序只读取文件。

```sh
python3 verify.py
python3 verify.py --compare final/source
```

第一条校验打包清单、源树、压缩包、逐行变化、单元快照、公式、符号索引、标签、三份编译记录及审阅资料。第二条还比较指定目录下的全部 TeX，额外的 PDF、日志和 Git 数据不参与比较。若改为另一个包含 main.tex 的目录，脚本会列出增加、缺失及改动的文件和可对应的单元，存在差异时返回非零状态。[临时副本测试](checks/verify-test.json)验证了这一行为。打包副本的日志将本机工作目录替换成占位符，清单以打包后的字节计算。核验不自动调用编译器、联网、修改或推送稿件。

## 有后续编辑时

1. 从新的独立克隆读取线上版本，保留本地正式目录和并行修改。逐一与本次发布对照。遇到差异先查源文件及依赖，不用交付包直接覆盖。
2. 以 units.csv 和 assets.csv 的身份号、语义锚点及摘要定位需重开的单元。涉及共用宏、假设、引文或输入路径时也复查其他调用处。仅分页改变时用新 PDF 的实际落点重核标签和清单。
3. 按 STYLE 的粒度独立处理各单元，保留原文和新文。对变化范围做数学、插图和全文编译复查，记录新版本。归档本次清单后再开始下一轮。
4. 正式发布继续遵循项目内 Overleaf 约定。仅在独立仓库提交正式论文源码，推送前核对远端，正常推送后独立回读。报告、备份、工作文件与候选图保留在本地。
