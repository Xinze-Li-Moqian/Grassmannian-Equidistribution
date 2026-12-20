from paper import *
assert tex(O)==tex(F/'source')==inz(F/'source.zip')
assert diff(inventory(O),json.loads((B/'local.json').read_text()))=={unit,model}
assert h(N/'STYLE.md')==h(W/'STYLE.md')==h(B/'STYLE.md')
pub=json.loads((F/'published.json').read_text())
assert pub['fresh_clone_commit']==pub['pushed']=='6c32e7e1ae4530b694a54c5eac5e28b3edb409f6'
for row in (N/'DELIVERY.sha256').read_text().splitlines():
 digest,name=row.split('  ',1)
 assert h(N/name)==digest
for f in ['units.csv','assets.csv']:
 rows=table(N/f)
 for row in rows:
  for col in ('paragraphs','final_evidence','evidence'):
   if not row.get(col):continue
   row[col]=' · '.join('return-models/'+v for v in row[col].split(' · '))
   for link in row[col].split(' · '):
    assert (W/link.split(' p.')[0]).exists(),link
  if row['status']=='candidate':assert h(W/row['source'])==row['sha256']
 save(N/'checks'/('current-'+f),rows)
orig=(B/'RESUME.md').read_text()
assert orig.startswith('# 当前发布与核验') and '## 历史版本 8296035' in orig
title="""# 当前发布与核验

**Overleaf main 已核对至 6c32e7e。** 论文第 18 页新增双曲与椭圆周期轨道的对照图。使用[最新稿](return-models/final/main.pdf)、[59 个 TeX 文件](return-models/final/source.zip)、[图 9 矢量版](return-models/final/figure-9.pdf)与[六页报告](return-models/final/report.pdf)。[离线对照](return-models/final/review.html)可以从新图进入 TikZ 或检查接触形式、正文和符号。

[验收说明](return-models/REPORT.md) · [独立审阅包](return-models/final/review-package.zip) · [校验值](return-models/DELIVERY.sha256) · [恢复步骤](return-models/RESUME.md) · [写作规范](STYLE.md) · [单元](units.csv) · [图件](assets.csv)

核对当前源码可在本目录运行以下命令。发现差异时请先保护新的编辑，按列出的文件和单元回查依赖。

~~~sh
python3 return-models/verify.py --compare ../../overleaf
~~~

本层清单的最近比较起点为 ff02169，符号修订累计比较起点为 8296035。工作目录中的旧报告和旧版源文件包均保留。

## 历史版本 ff02169

符号修订后的[42 页论文](notation/final/main.pdf)、[原报告](notation/REPORT.md)、[历史单元](notation/units.csv)、[历史图件](notation/assets.csv)、[当时的工作包](notation/final/review-package.zip)及[校验清单](notation/DELIVERY.sha256)保留于 notation 目录。使用下列命令可核验该轮交付及本轮起点。

~~~sh
python3 notation/verify.py --compare return-models/base/source
~~~

"""
(N/'checks/current-RESUME.md').write_text(title+orig[orig.index('## 历史版本 8296035'):])
stamp=datetime.now(timezone.utc).strftime('%Y-%m-%d %H:%M UTC')
p=(B/'PROGRESS.md').read_text().rstrip()
p+='\n\n## 返回映射对照图结案\n\n'+stamp+""" 在 ff02169 上只重开 U012，按作者提供的 TikZ 原件新增 A026，对应第 18 页图 9。U012 的原有两图与余下 24 个单元均保持。20 幅编号图、4 个无编号图式、2 件候选，0 个阻塞。更新单元、图件及引用页码，保留之前两次交付。新版本 6c32e7e1ae4530b694a54c5eac5e28b3edb409f6 已由 Overleaf 独立回读，43 页渲染与 59 个输入一致。审阅包重新解压核验通过。见[本轮过程](return-models/PROGRESS.md)、[报告](return-models/REPORT.md)、[交付校验表](return-models/DELIVERY.sha256)和[恢复入口](RESUME.md)。
"""
(N/'checks/current-PROGRESS.md').write_text(p)
names=('units.csv','assets.csv','PROGRESS.md','RESUME.md')
for f in names:
 assert h(W/f)==h(B/f),f
 assert not (W/f).is_symlink()
for f in names:
 assert h(W/f)==h(B/f),f
 p=N/'checks'/('current-'+f)
 payload=p.read_bytes()
 os.replace(p,W/f)
 assert (W/f).read_bytes()==payload
print('Updated',names)
print('Units',Counter(q['status'] for q in table(W/'units.csv')),'Assets',Counter(q['status'] for q in table(W/'assets.csv')))
