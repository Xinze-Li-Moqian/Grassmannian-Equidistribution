# Overleaf 发布核验

[线上项目](https://www.overleaf.com/project/6b1db90be7923ed7e3c571b0) 的 main 已从 `a6b36f18b8c02615cadf2fdd99a6623ebeff6154` 正常快进到 **`82960356bfc2f3bece24550aa5fa7a97b8588a78`**。推送后读取远端分支，并另行克隆。新克隆的提交和文件树均与发布目标一致。树为 `7a21003f2aca173ab7f14ef78ee9f619722c97d6`。

## 基线和人工内容

- 开始工作时，主仓库相对于自身 HEAD 已有 11 份 TeX 被修改、19 个新图未跟踪。与独立克隆的原稿逐文件比对后，32 份 TeX 全部一致。旧 PDF 与旧 ZIP 未用作基线。原有未提交修改随最新稿保留，原始树另存为[基线包](stage0/source.zip)。仅在原工作目录额外保存启动时的状态和差异。
- 推送前再查远端 main，仍为基线。发送范围只含在主文件输入链上的 57 份 TeX。沿用原有宏、书目和其中的注释。保留 §1.1 和 §1.2 的绿色来源说明与 cor:negative 中唯一的人工标志，显示开关保持关闭。未添加人工标志。
- 正式版本仅经独立 Overleaf Git 仓库推送，无强制更新。主仓库仍为 `40da05f988ccd1039558c91a0aecd14435335520`，暂存区为空，未向 GitHub 提交或推送。报告、候选图、ZIP、PDF、日志、项目说明均未发到 Overleaf。

## 回读和编译

- [57 项文件比对](final/remote-files.csv) 覆盖新克隆、编辑仓库、本地 overleaf 和交付源码。用回读源码在另一个空目录独立执行 latexmk 和附加一遍 pdfLaTeX，三份引用文件先后稳定，也与交付版一致。回读仓库仍干净。
- [41 页比对](final/remote-compare.csv) 的 112 dpi PNG、按页提取文字、全部 348 个链接区域及去向一致，211 个命名目标一致。两次编译时间和 PDF 文件标识不同，故未使用二进制 PDF 散列相等作为条件。该验证来自从线上回读源码后的本地编译，未操作网页端编译器。
- 本地正式入口已更新。替换前再次比较 32 项原文件的完整散列，先安装新增路径，再切换入口，旧结构保存在 stage0/local-retained，已确认 32/32 与基线相同。既有 overleaf/main.pdf 和 overleaf/overleaf-source.zip 仍为旧归档，未覆盖。**请用[本轮 PDF](final/main.pdf) 和[本轮可编译源码](final/source.zip)。**

## 审阅和恢复

[发布记录](final/published.json) · [独立提交](final/commits.txt) · [结构及锚点差异](final/structural.diff) · [锚点版到定稿的文字和版面改动](final/manuscript.diff) · [恢复说明](RESUME.md)

## 从可编译源码包再验一次

将 final/source.zip 解压到第三个空目录，使用空的 TEXMFHOME 与 TEXMFCONFIG，并禁用 latexmk 启动配置。此前环境中优先命中的个人 texmf 仅有 etoolbox.sty，与 TeX Live 2026 系统文件散列相同。这一次的输入记录没有读取个人目录中的文件。核验 [独立重编日志](checks/stock/main.log) 和[逐页结果](final/stock-compare.csv)，全部 41 页图像、文字、命名目标、链接区域和三份交叉引用文件与交付版相同。
