from paper import *
import tempfile
if not __debug__:raise SystemExit('Use Python without optimization.')
pub=json.loads((F/'published.json').read_text())
base=pub['baseline']
published=pub['pushed']
assert published.startswith('0da7531') and base.startswith('4e4ae68')
assert tex(R)==tex(O)==inz(F/'source.zip')==tex(L)==tex(Path(os.environ['T'])/'verified')
assert source0==inz(B/'source.zip') and diff(source0,tex(R))==changed_files
assert diff(inventory(O),json.loads((B/'local.json').read_text()))==changed_files
assert subprocess.check_output(['git','-C',str(W),'rev-parse','HEAD'],text=True).strip()==pub['root_github_commit_unchanged']
assert all(h(W/p)==h(B/p) for p in ['assets.csv','units.csv','PROGRESS.md','RESUME.md','STYLE.md'])
assert (N/'STYLE.md').read_text().startswith((B/'STYLE.md').read_text().strip())
assert [r['id'] for r in table(N/'units.csv')]==[r['id'] for r in table(B/'units.csv')]
assert [r['id'] for r in table(N/'assets.csv')]==[r['id'] for r in table(B/'assets.csv')]
now=datetime.now(timezone.utc).strftime('%Y-%m-%d %H:%M UTC')
first="""# 当前发布与核验

**Overleaf main 已核对至 0da7531。** 从 4e4ae68 的定稿出发，统一 geodesic currents 的记号。第 34 页的定义 5.3 引入计数流，第 36 页的定义 5.4 构造 Liouville 流。第 37 页给出长度与交数的换算。四个主结果及归一化保持不变。

[47 页定稿](currents/final/main.pdf) · [60 份正式 TeX](currents/final/source.zip) · [五页中文报告](currents/final/report.pdf) · [离线校读](currents/final/review.html) · [完整审阅包](currents/final/review-package.zip)

[本轮验收](currents/REPORT.md) · [记号对照](currents/NOTATION.md) · [数学复核](currents/MATH.md) · [引文疑点](currents/ISSUES.md) · [修改文件](currents/final/changes.csv) · [单元表](units.csv) · [图件表](assets.csv) · [写作规范](STYLE.md) · [校验表](currents/SHA256SUMS) · [工作记录](currents/PROGRESS.md) · [恢复说明](currents/RESUME.md)

在当前工作流目录执行下列命令，核对本地正式稿。若以后有其他作者的修改，请先保留各方版本，再比较需要重开的单元。旧发布及原始 PDF、ZIP 均保留，当前交付位于 currents/final。

~~~sh
python3 currents/verify.py --compare ../../overleaf
~~~

"""
previous=(W/'RESUME.md').read_text()
part1,part2=previous.split('## 历史版本 cbf6b03',1)
part1=once(part1,'# 当前发布与核验','## 历史版本 4e4ae68')
part1=once(part1,'**Overleaf main 已核对至 4e4ae68。**','**第四节重构与图 15。**')
part1=once(part1,'[单元表](units.csv) · [图件表](assets.csv) · [写作规范](STYLE.md)','[单元表](section-4/units.csv) · [图件表](section-4/assets.csv) · [写作规范](section-4/STYLE.md)')
part1=once(part1,'在当前工作流目录执行下列命令，核对正式稿与当前发布。遇到新改动请先保留，按列出的差异和依赖关系重新审阅。本层 final 目录及其校验表保留初次全篇修订历史，最新定稿在 section-4/final。','以下命令核对第四节定稿和后续记号修订的起点。')
part1=once(part1,'python3 section-4/verify.py --compare ../../overleaf','python3 section-4/verify.py --compare currents/base/source')
parts=first+part1+'## 历史版本 cbf6b03'+part2
msg=f"""
## Geodesic currents 记号修订结案

{now}　以 Overleaf {base[:7]} 为起点，在独立仓库发布 {published}。交付前再查远端 main 与新克隆一致。正式稿仅更新 12 份 TeX。9 个正文单元经修订验收，另 16 个原样核对，0 个阻塞。保留 21 幅图、4 个无编号图式、2 个候选图。核对 63 处新宏、16 处交数、12 处系数及 16 个遍历重数算例。新增定义 5.3 和 5.4，保留原有标签和全部公式号、图号。47 页全稿无编译警告。交付源码包与远端新克隆逐页复编相符。完整审阅包在空目录通过校验，含 44 组离线排印稿与源文对照。GitHub 主仓库未暂存、提交或推送。

[论文](currents/final/main.pdf) · [源码](currents/final/source.zip) · [中文报告](currents/final/report.pdf) · [数学核查](currents/MATH.md) · [引文说明](currents/ISSUES.md) · [审阅入口](currents/final/review.html) · [校验与恢复](currents/RESUME.md) · [版本记录](currents/PROGRESS.md) · [外层校验表](currents/SHA256SUMS)
"""
files={p:(N/p).read_bytes() for p in ['units.csv','assets.csv','STYLE.md']}
files['PROGRESS.md']=(B/'PROGRESS.md').read_bytes()+msg.encode()
files['RESUME.md']=parts.encode()
for name in ('RESUME.md','PROGRESS.md','STYLE.md'):
 for loc in re.findall(r'\[[^\]\n]*\]\(([^)\n]+)\)',files[name].decode()):
  if loc.startswith('currents/'):
   assert (W/loc.partition('#')[0]).is_file(),loc
for name,payload in files.items():
 with tempfile.NamedTemporaryFile(dir=W,prefix='.currents-',delete=False) as handle:
  handle.write(payload)
  tmp=Path(handle.name)
 tmp.chmod((W/name).stat().st_mode & 0o777)
 assert h(W/name)==h(B/name),name
 tmp.replace(W/name)
 assert (W/name).read_bytes()==payload
dump(N/'records/root-ledger.json',{k:{'previous':h(B/k),'current':h(W/k)} for k in files})
print('五份工作流记录已更新。旧记录另存于基线目录。')

