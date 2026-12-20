# Overleaf 项目记忆

每次完成本项目 overleaf/ 论文源码修改后，默认在独立的 Overleaf Git 仓库自动 commit 和 push 到现有线上项目，核实远端版本并在回复中报告，无需用户再次要求。“更新 Overleaf”指更新线上项目。

按用户澄清，任务模板中一般性的“不要 commit 或 push”针对 GitHub 主仓库，Overleaf 仍按上面的流程发布。若用户当次明确要求仅本地、暂不上线或禁止向 Overleaf 推送，遵循当次要求。只读审阅、单独修改报告或项目记忆不触发推送。

线上项目为 https://www.overleaf.com/project/6b1db90be7923ed7e3c571b0 。在独立临时目录克隆

    git clone https://git@git.overleaf.com/6b1db90be7923ed7e3c571b0

先核对线上与本地基线，保留合作者改动。只在独立的 Overleaf 仓库同步论文源码，排除本文件、报告、备份、ZIP、PDF 与构建产物。编译检查后正常推送，再核对远端提交。不要强推。更新 Overleaf 不包含提交或推送 GitHub 主仓库。
