from blocks import *
from reasons import *
from reviewnotes import *
import difflib
rel=N.name+'/'
sig,tree,old=(F/'source-commit.txt').read_text().splitlines()
assert old==(B/'revision.txt').read_text().splitlines()[0]
status=table(N/'records/status.csv')
assert all(v['status']=='checked' and h(R/v['source'])==v['digest'] for v in status)
l1=labels(F)
figure_rows=table(F/'figures.csv')
figmap={a['asset']:a for a in figure_rows}
cur=tex(R)
def cells(p):
 if not p:return []
 return list(range(int(p.split('–')[0]),int(p.split('–')[-1])+1))
assert all(l1[v['anchor']]['page']==cells(pages_new[i])[0] for i,v in enumerate(us.values()))
notes={
 'A017':'图 16 采用两对带区分的端点 {a,b}、{a′,b′}，避免 c 与自由同伦类重名。移到定义 5.2 后，与定义 5.3 同页。',
 'A018':'原件存档。合并备选图与图注同步新端点记号。本稿保留三联图，便于看清交点与端点。',
 'A019':'图 17 为有向选取的满周期起点矩形，面积 s²。第三幅差集 P(v,w) 的方向和负号与上界一致。',
 'A020':'图 18 比较同一类的具体代表。即使扰动后不再极小也能作为竞争曲线，必须保留曲线自变量。',
 'A021':'图 19 右侧积分沿 γ_{c_n}(g_{t_n})。加权流只在极限和长度泛函中出现，曲线下标仍为类。',
 'A022':'图 20 保留底点与切向量的提升。无需在度量拉回或流共轭图中引入端点测度。',
 'A023':'图 21 分别引向 (a) 横截区间与 (b) 保时商。χ 表示映射，λ 是 Liouville 概率的前推。',
 'A024':'原候选带 δ 的历史源保留。独立备选图注改用 ε，展示两个可能的末端次序，未入稿。'}
ledger=[]
for j,a in assets.items():
 v=dict(a);is_candidate=v['status']=='candidate'
 q=v['source'];k=v['unit']
 dest=(N if is_candidate else R)/q
 assert dest.is_file()
 v.update(baseline_source=q,baseline_hash=a['sha256'],baseline_page=a['final_page'],baseline_number=a['number'],baseline_decision=a['decision'],snapshot_hash=h(dest)[:12],new_hash=h(dest)[:12],sha256=h(dest),decision=notes.get(j,'本次原样保留并检查位置与记号。'+a['subject']+'。'),release=sig[:7])
 if is_candidate:
  assert h(dest)==a['sha256'] and not (R/q).exists()
  v.update(evidence=rel+'CANDIDATES.md',preview_tex=rel+a['preview_tex'],preview_pdf=rel+a['preview_pdf'])
  assert (W/v['preview_pdf']).exists() and (W/v['preview_tex']).exists()
 else:
  assert h(S/q)==a['sha256']
  host=(R/paths[k]).read_text()
  p=r'\input{'+q[:-4]+'}'
  assert host.count(p)==1
  if v['label']:
   r=figmap[j]
   assert v['number']==r['number'] and l1[v['label']]['number']==r['number']
   v.update(final_page=r['page'],other_refs=r['calls'] or '—')
  assert int(v['final_page']) in cells(pages_new[int(k[1:])-1]),(j,k)
  v.update(status='checked' if j=='A017' else 'unchanged-checked',host_file=paths[k],input_at=1+host[:host.index(p)].count('\n'),evidence=rel+'units/'+k+'/review.md · '+rel+'final/main.pdf p.'+v['final_page'])
 ledger.append(v)
save(N/'assets.csv',ledger)
save(F/'artwork.csv',ledger)
basegroups=[]
comp=[]
allpar=[]
units=[]
stmt=table(F/'statements.csv')
for n,(k,a) in enumerate(us.items(),1):
 q=paths[k]; v=dict(a)
 assert source0[q]==a['verified_hash'],(k,q)
 d=N/'units'/k;d.mkdir(exist_ok=True,parents=True)
 para0,para=blocks(S/q),blocks(R/q)
 mapping=pairings.get(n,{i:i for i in range(1,len(para))})
 assert sorted(i for i in mapping.values() if i is not None)==list(range(1,len(para0)))
 assert len(mapping)==len(para)-1
 info=[]
 for ix,(j,i) in enumerate(mapping.items(),1):
  z=para[j];y=para0[i] if i else None
  t=z[2];t0=y[2] if y else ''
  different=t!=t0
  assert different==(j in plan.get(n,{})),(k,j,i)
  if different:action,reason=plan[n][j]
  else:
   tag='图源、图注和归属不变。' if r'\begin{figure}' in t else '该段逐字保留。'
   if k not in keys:reason=tag+'结合当前编号、记号与前后引用核对。'
   else:reason=tag+findings[n]
   action='保留'
  info.append(dict(unit=k,part=ix,source=q,old_paragraph=i or '',new_paragraph=j,old_lines=span(*y[:2]) if y else '',new_lines=span(*z[:2]),action=action,reason=reason,old=t0,new=t))
 assert ''.join(x['new'] for x in info)==''.join(p[2]for p in para[1:])
 assert ''.join(x['old']for x in sorted(info,key=lambda r:r['old_paragraph']or 0))==''.join(p[2]for p in para0[1:])
 save(d/'paragraphs.csv',info)
 edits=[z for z in info if z['action']!='保留']
 if k in keys:
  comp+=edits
  (d/'source.diff').write_text(''.join(difflib.unified_diff((S/q).read_text().splitlines(True),(R/q).read_text().splitlines(True),fromfile='a/'+q,tofile='b/'+q)))
 allpar+=info
 assets1=[z for z in ledger if z['unit']==k and z['status']!='candidate']
 ids=[z['id']for z in assets1];choices=[z['id'] for z in ledger if z['unit']==k and z['status']=='candidate']
 assert sorted(ids)==sorted(a['in_paper_assets'].replace(',',' ').split()),(k,ids,a['in_paper_assets'])
 s='checked' if n in names else 'unchanged-checked'
 task={16:'怎样从闭曲线的计数流过渡到切向量的分布？',20:'从加权计数流的逼近得到单条轨道的概率极限还需满足什么条件？'}.get(n,a['task'])
 issues=a['open_issues'].replace('；','。')
 if k=='U025':issues='Mamani v2 引理 6.2 缺少时间限制。正文另有 GR 推论 6.4 的依据。见 currents/ISSUES.md。'
 od=source0[q]
 v.update(start=1,end=len((R/q).read_text().splitlines()),task=task,status=s,snapshot_hash=cur[q][:12],verified_hash=cur[q],change_summary=names.get(n,'逐字保留，核对记号、引用和分页。'),evidence=rel+'units/'+k+'/review.md',open_issues=issues,baseline_span='1-'+str(len((S/q).read_text().splitlines())),baseline_pages=a['final_pages'],baseline_source=q,baseline_start=1,baseline_end=len((S/q).read_text().splitlines()),baseline_hash=od,final_pages=pages_new[n-1],statement_labels=' '.join(z['label']for z in stmt if z['unit']==k),paragraphs=rel+'units/'+k+'/paragraphs.csv',paragraph_count=len(info),notation_edits=len(edits),comparison_groups=len(info),paragraph_changes=len(edits),combined_paragraph_changes=len(edits),combined_status=s,release=sig[:7],baseline_release=old[:7],original_hash=od,original_pages=a['final_pages'],math=findings.get(n,a['math']),figure_pages=' '.join(r['id']+'@'+r['final_page'] for r in assets1),notation_history=findings.get(n,a['notation_history']),final_evidence=rel+'final/main.pdf · '+rel+'final/labels.csv · '+rel+'final/pages.csv · '+rel+'final/published.json',layout_review='核对第 '+pages_new[n-1]+' 页。'+(' '.join(z['decision']for z in assets1)or'该单元没有单独插图。'))
 if n==16:v['result']='以计数流给出短段相交质量下界，再以轨道测度投影给出上界。'
 if n==17:v['result']='分开标记长度、计数流和交数，核实弱拓扑与非定向下降。'
 if n==19:v['result']='先固定短段长度取极限，再缩放至切平面，得到质量为 A_g 的 μ_g/(2π)。'
 if n==20:v['result']='分开端点流逼近与底面积分的收敛。'
 units.append(v)
 m=[f"# {k}　{v['title']}",'',f"原稿第 {a['final_pages']} 页，定稿第 {v['final_pages']} 页。{v['change_summary']}。".replace('。。','。'),'',v['task'],v['result'],'', '## 数学与图件','',v['math'],'',v['layout_review']]
 if choices:m+=['','另有 [备选图](../../CANDIDATES.md) '+', '.join(choices)+'，未入稿。']
 if issues:m+=['',issues]
 m+=['','## 逐段检查','',f"[段落表](paragraphs.csv)　[定稿 TeX](../../final/source/{q})　[原稿 TeX](../../base/source/{q})"]
 if edits:m[~0]+='　[文本差异](source.diff)'
 if k=='U017':m+=['','原定义中的计数流和原说明中的自交重数分出重写。原图前移，原末段拆成投影与平均两段。表内原行为空的项目在这里单独展开。']
 if k=='U018':m+=['','原来在构造段中的定义现独立编号。']
 if k=='U025':m+=['','纤维段拆为两段，先引出投影单射问题，再给出覆盖变换的论证。']
 for z in edits:
  m+=['',f"**{z['action']}**　原行 {z['old_lines'] or '另列'}，现行 {z['new_lines']}。{z['reason']}"]
 (d/'review.md').write_text('\n'.join(m)+'\n')
print('units',Counter(x['status'] for x in units),'assets',Counter(x['status'] for x in ledger))
print('compared blocks',len(allpar),'edits',len(comp))
save(N/'units.csv',units)
save(F/'units.csv',units)
save(F/'section-comparison.csv',comp)
save(F/'all-paragraphs.csv',allpar)

def page_status(label):
 path=F/(label+'-compare.csv')
 return {int(d['page']):d['delivered']==d['independent'] for d in table(path)} if path.exists() else {}
stock=page_status('stock');clone=page_status('remote')
pages=[]
for j,note in enumerate(page_notes,1):
 ids=' '.join(x['id'] for x in units if j in cells(x['final_pages']))
 ids2=' '.join(x['id'] for x in ledger if str(j)==x['final_page'])
 pages.append(dict(page=j,units=ids,assets=ids2,review=note,rendered=h(F/f'pages/page-{j:02d}.png'),remote_match=clone.get(j,''),stock_match=stock.get(j,'')))
save(F/'pages.csv',pages)
changes=[]
for f in sorted(changed_files):
 name=next((u for u,v in paths.items() if v==f),'')
 topic=names[int(name[1:])] if name else {model:'图 16 的第二对理想端点改为带撇字母','macros.tex':'加入两种 current 的语义宏，明确轨道测度按实际长度计重','references.tex':'补 Bonahon 的长度归一化依据，保留原有书目及引用键'}[f]
 old0=(S/f).read_text().splitlines();new0=(R/f).read_text().splitlines()
 changes.append(dict(file=f,id=name or ('A017'if f==model else ''),section=us[name]['location'] if name else ('5.1' if f==model else '共用'),pages=pages_new[int(name[1:])-1] if name else ('34' if f==model else '46' if f=='references.tex' else '全稿'),change=topic,before_lines=len(old0),after_lines=len(new0),sha_before=h(S/f),sha_after=h(R/f)))
save(F/'changes.csv',changes)
print('page rows',len(pages),'changes',len(changes),'remote',len(clone))

