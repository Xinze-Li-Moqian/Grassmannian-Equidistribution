from paper import *
rev=(F/'source-commit.txt').read_text().splitlines()
s=(A/'publish-records.py').read_text()
s=s[:s.index('title="""')].replace(rev[2],rev[0]).replace("'return-models/'","'ks-transversality/'")
s+='''title=(N/'registry-note.md').read_text().rstrip()
(N/'checks/current-RESUME.md').write_text(title+'\\n\\n'+orig[orig.index('## 历史版本 ff02169'):])
stamp=datetime.now(timezone.utc).strftime('%Y-%m-%d %H:%M UTC')
p=(B/'PROGRESS.md').read_text().rstrip()
p+='\\n\\n## Kupka–Smale 横截性图结案\\n\\n'+stamp+""" 以 6c32e7e 为起点，按作者引导句与 TikZ 新增 A027。在第 23 页定义 4.5 后插入图 12，图注回引命题 4.4。仅重开 U014，另 24 个单元逐字保留，0 个阻塞。21 幅编号图、4 个无编号图式、2 个候选。更新页码与引用，旧交付保留。Overleaf main 提交 cbf6b0318e77bf62c015f9714295289abba51386 已重新克隆核验。60 份输入、43 页渲染及全部目标和链接区域吻合。审阅包解压验证通过。见[过程](ks-transversality/PROGRESS.md)、[报告](ks-transversality/REPORT.md)、[交付校验](ks-transversality/DELIVERY.sha256)和[恢复入口](RESUME.md)。
"""
'''
start=(A/'publish-records.py').read_text()
s+=start[start.index("(N/'checks/current-PROGRESS.md')"):]
s=s.replace("names=('units.csv'",'''for part in [N,A,W/'notation',W]:
 for line in (part/'DELIVERY.sha256').read_text().splitlines():
  dig,rel=line.split('  ',1)
  assert h(part/rel)==dig,rel
for link in re.findall(r'\\[[^\\]]+\\]\\(([^)]+)\\)',title):
 path=link.split('#')[0]
 assert (W/path).exists(),link
assert not subprocess.check_output(['git','diff','--cached','--name-only'],cwd=O.parent)
assert subprocess.check_output(['git','rev-parse','HEAD'],cwd=O.parent).decode().strip()==pub['root_github_commit_unchanged']
names=('units.csv' ''')
(N/'publish-records.py').write_text(s)
