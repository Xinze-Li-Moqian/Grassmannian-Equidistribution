"""Record a validated release in the same workspace without replacing new manual changes."""
from paper import *
import tempfile
pub,tree,previous=(F/'source-commit.txt').read_text().splitlines()
prior=(B/'revision.txt').read_text().splitlines()[0]
assert pub.startswith('4e4ae68') and previous.startswith('3b3f1f5') and prior.startswith('cbf6b03')
assert all(h(B/t)==h(W/t) for t in ('units.csv','assets.csv','PROGRESS.md','RESUME.md','STYLE.md'))
assert h(N/'STYLE.md')==h(W/'STYLE.md')
assert tex(O)==tex(L)==tex(L.parent/'proofread')==tex(F/'source')==inz(F/'source.zip')
assert all(h(N/p)==digest for digest,p in [row.split('  ',1)for row in (N/'DELIVERY.sha256').read_text().splitlines()])
for q in ('units.csv','assets.csv'):
 assert all(row['release']==pub[:7] for row in table(N/q) if row['status']!='candidate')
resume=(B/'RESUME.md').read_text()
title,rest=resume.split('## 历史版本 6c32e7e',1)
newtext="""# 当前发布与核验

**Overleaf main 已核对至 4e4ae68。** 第四节在[第 16–33 页](section-4/final/main.pdf#page=16)。新增 §4.4.4 选取度量与双曲轨道，§4.5.5 从稠密性推出泛性。作者三联图 15 紧接第 30 页的引理 4.9，位于[第 31 页](section-4/final/main.pdf#page=31)。

[46 页论文](section-4/final/main.pdf) · [60 份 TeX](section-4/final/source.zip) · [图 15](section-4/final/figure-15.pdf) · [六页报告](section-4/final/report.pdf) · [离线校读](section-4/final/review.html) · [完整审阅包](section-4/final/review-package.zip)

[本轮说明](section-4/REPORT.md) · [记号对照](section-4/NOTATION.md) · [另列疑点](section-4/ISSUES.md) · [单元表](units.csv) · [图件表](assets.csv) · [写作规范](STYLE.md) · [校验值](section-4/DELIVERY.sha256) · [工作记录](section-4/PROGRESS.md) · [恢复步骤](section-4/RESUME.md)

在当前工作流目录执行下列命令，核对正式稿与当前发布。遇到新改动请先保留，按列出的差异和依赖关系重新审阅。本层 final 目录及其校验表保留初次全篇修订历史，最新定稿在 section-4/final。

~~~sh
python3 section-4/verify.py --compare ../../overleaf
~~~

## 历史版本 cbf6b03

此轮在定义 4.5 后加入图 12。[43 页论文](ks-transversality/final/main.pdf) · [源码](ks-transversality/final/source.zip) · [图 12](ks-transversality/final/figure-12.pdf) · [试读](ks-transversality/final/review.html) · [报告](ks-transversality/REPORT.md) · [历史单元](ks-transversality/units.csv) · [图件](ks-transversality/assets.csv) · [审阅包](ks-transversality/final/review-package.zip) · [校验表](ks-transversality/DELIVERY.sha256)

~~~sh
python3 ks-transversality/verify.py --compare section-4/base/source
~~~

## 历史版本 6c32e7e"""+rest
history=(B/'PROGRESS.md').read_text().rstrip()+"""

## 第四节重构与图 15 结案

"""+datetime.now(timezone.utc).strftime('%Y-%m-%d %H:%M UTC')+f"""　第 4 节自 {prior[:7]} 经 {previous[:7]} 发布至 {pub}。第二个提交只修订引理 4.9 公式后的标点。保留本轮之前的源码和版本记录。U010–U015 逐单元验收，19 个单元原样复核，0 个阻塞。图 15 改为作者的三联版，另 24 件已用图源保留。正文 46 页，第四节在第 16–33 页。保留原有 129 个标签编号及 36 项正式数学陈述，增加两个三级标题。远端独立重克隆和 ZIP 从空目录编译，逐页核对一致。GitHub 主仓库无提交或推送。

[全稿](section-4/final/main.pdf) · [编译源码](section-4/final/source.zip) · [中文报告](section-4/final/report.pdf) · [独立审阅](section-4/REFEREE.md) · [范围疑点](section-4/ISSUES.md) · [离线校读](section-4/final/review.html) · [阶段记录](section-4/PROGRESS.md) · [核验及恢复](section-4/RESUME.md) · [校验表](section-4/DELIVERY.sha256)
"""
records={'units.csv':(N/'units.csv').read_bytes(),'assets.csv':(N/'assets.csv').read_bytes(),'PROGRESS.md':history.encode(),'RESUME.md':newtext.encode()}
for src in (newtext,history):
 for rel in re.findall(r'\[[^\]\n]*\]\((section-4/[^)\n]+)\)',src):
  assert (W/rel.partition('#')[0]).is_file(),rel
temp={}
for t,b in records.items():
 with tempfile.NamedTemporaryFile(dir=W,prefix='.'+t+'.',delete=False) as f:
  f.write(b)
  temp[t]=Path(f.name)
 shutil.copymode(W/t,temp[t])
 assert h(temp[t])==sha(b)
assert all(h(B/t)==h(W/t) for t in records)
for t,v in temp.items():
 if h(B/t)!=h(W/t):raise RuntimeError('Preserve concurrent change '+t)
 os.replace(v,W/t)
assert all((W/t).read_bytes()==b for t,b in records.items())
print('Updated release pointers and both current ledgers. Historical records preserved.')
