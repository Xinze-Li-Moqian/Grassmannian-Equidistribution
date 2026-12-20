from paper import *
assert tex(O)==tex(F/'source')==inz(F/'source.zip')
assert diff(inventory(O),json.loads((B/'local.json').read_text()))=={unit,model}
assert h(N/'STYLE.md')==h(W/'STYLE.md')==h(B/'STYLE.md')
pub=json.loads((F/'published.json').read_text())
assert pub['fresh_clone_commit']==pub['pushed']=='cbf6b0318e77bf62c015f9714295289abba51386'
for row in (N/'DELIVERY.sha256').read_text().splitlines():
 digest,name=row.split('  ',1)
 assert h(N/name)==digest
for f in ['units.csv','assets.csv']:
 rows=table(N/f)
 for row in rows:
  for col in ('paragraphs','final_evidence','evidence'):
   if not row.get(col):continue
   row[col]=' · '.join('ks-transversality/'+v for v in row[col].split(' · '))
   for link in row[col].split(' · '):
    assert (W/link.split(' p.')[0]).exists(),link
  if row['status']=='candidate':assert h(W/row['source'])==row['sha256']
 save(N/'checks'/('current-'+f),rows)
orig=(B/'RESUME.md').read_text()
assert orig.startswith('# 当前发布与核验') and '## 历史版本 8296035' in orig
title=(N/'registry-note.md').read_text().rstrip()
(N/'checks/current-RESUME.md').write_text(title+'\n\n'+orig[orig.index('## 历史版本 ff02169'):])
stamp=datetime.now(timezone.utc).strftime('%Y-%m-%d %H:%M UTC')
p=(B/'PROGRESS.md').read_text().rstrip()
p+='\n\n## Kupka–Smale 横截性图结案\n\n'+stamp+""" 以 6c32e7e 为起点，按作者引导句与 TikZ 新增 A027。在第 23 页定义 4.5 后插入图 12，图注回引命题 4.4。仅重开 U014，另 24 个单元逐字保留，0 个阻塞。21 幅编号图、4 个无编号图式、2 个候选。更新页码与引用，旧交付保留。Overleaf main 提交 cbf6b0318e77bf62c015f9714295289abba51386 已重新克隆核验。60 份输入、43 页渲染及全部目标和链接区域吻合。审阅包解压验证通过。见[过程](ks-transversality/PROGRESS.md)、[报告](ks-transversality/REPORT.md)、[交付校验](ks-transversality/DELIVERY.sha256)和[恢复入口](RESUME.md)。
"""
(N/'checks/current-PROGRESS.md').write_text(p)
for part in [N,A,W/'notation',W]:
 for line in (part/'DELIVERY.sha256').read_text().splitlines():
  dig,rel=line.split('  ',1)
  assert h(part/rel)==dig,rel
for link in re.findall(r'\[[^\]]+\]\(([^)]+)\)',title):
 path=link.split('#')[0]
 assert (W/path).exists(),link
assert not subprocess.check_output(['git','diff','--cached','--name-only'],cwd=O.parent)
assert subprocess.check_output(['git','rev-parse','HEAD'],cwd=O.parent).decode().strip()==pub['root_github_commit_unchanged']
names=('units.csv' ,'assets.csv','PROGRESS.md','RESUME.md')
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
