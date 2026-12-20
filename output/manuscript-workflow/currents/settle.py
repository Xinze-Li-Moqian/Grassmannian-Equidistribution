from paper import *
from pypdf import PdfReader
d=N/'checks'/('layout-'+sys.argv[1])
t=(d/'text.txt').read_text()
r=PdfReader(d/'main.pdf')
q=labels(d)['def:currents']
assert 1+r.get_destination_page_number(r.named_destinations[q['dest']])==q['page']==34
assert len(r.pages)==47 and not any(x for x in warnings(d) if 'Underfull' in x or 'Overfull' in x)
assert 'Definition 5.2 (' in t.split('\f')[33]
assert 'Two lines are linked' in t.split('\f')[33]
assert diff(tex(d/'source'),tex(R))=={un(17)}
F.rename(N/'checks/anchor-kept')
F.mkdir()
shutil.copyfile(d/'source'/un(17),w(17))
shutil.copytree(work,R)
assert diff(tex(N/'checks/first-clean/source'),tex(R))=={un(17)}
save(F/'before-after.csv',[dict(file=f,baseline=source0[f],final=tex(R)[f],changed=f in changed_files) for f in expand(R)[1]])
log('同页环境将上一段也带到新页，造成 48 页试排。改为只约束定义内部的段间换页，保持定义与图同页并重新干净编译。')

