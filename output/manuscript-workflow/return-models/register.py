from blocks import *
p0=W/'notation'
pub=json.loads((F/'published.json').read_text())
release=pub['pushed'][:7]
assert release=='6c32e7e'
endpages=[3,4,5,8,9,10,11,14,16,16,17,20,22,26,29,29,31,33,35,35,36,38,39,39,41]
diagrams={'A007':12,'A008':12,'A016':29,'A025':18}
lab=labels(F)
info={q['label']:q for q in table(F/'labels.csv')}
outa=[];outu=[]
fkeys=list(assets['A001'])
for k,v in assets.items():
 u=v['unit'];f=v['source'];lb=v['label']
 d={ky:v.get(ky,'') for ky in fkeys}
 cand=v['status']=='candidate'
 page=lab[lb]['page'] if lb else diagrams.get(k,'')
 host=us[u]['source']
 no=lab[lb]['number'] if lb else ''
 digest=h((N if cand else R)/f)
 if cand:
  assert not (R/f).exists()
  at='—'
 else:
  at=[j for j,l in enumerate((R/host).read_text().splitlines(),1) if r'\input{'+f[:-4]+'}' in l]
  assert len(at)==1,(f,at)
  at=at[0]
 assert k=='A026' or v['sha256']==digest
 decision=re.sub(r'图 (?:\d+)',lambda m:'图 '+str(no),d['decision']) if no else d['decision']
 if k=='A004':decision='两条逆径向映射均指向固定单位切丛，底端等式以 # 前推测度。'
 if k=='A007':decision='四角为概率测度，箭头标出空间之间的映射。'
 if k=='A011':
  d.update(host='sec:weak-manifolds、def:weak-manifolds、lem:local-curves')
  decision='原图和图注逐字保留。图 10(a) 回引置于讨论 Σ 上 Φ 的迭代处，(b)、(c) 仍用于双曲分解与横截同宿点。'
 if k=='A012':decision='图 11 保留 §4.3 的大型立体图，突出横截同宿回返与在 p 处聚集的交点。仍注明 λ_s>0 仅为示意。'
 if k=='A013':decision='图 12 保留 §4.4 的刚性旋转、扭转与重标度，避免将纯旋转模型当作非线性结论。'
 if k=='A026':
  d.update(host='sec:return-maps 的乘子、双曲型、椭圆型与无理椭圆型定义之后')
  decision='新图 9 采用作者 TikZ 原件。用空心 v、实心 Av 标出一次返回。图注给出 λ_s=1/2、λ_u=2 及 e^{±iβ}，环面仅属于刚性旋转模型。'
 d.update(status='candidate' if cand else 'checked' if k=='A026' else 'unchanged-checked',host_file=host,proposed_file=v.get('proposed_file',f),actual_file=f,snapshot_hash=digest[:12],other_refs=(info[lb]['callers'] if lb else '—'),decision=decision,input_at=at,new_hash=digest[:12],baseline_source='' if k=='A026' else f,baseline_hash=v.get('sha256',''),number=no,final_page=page,sha256=digest,evidence=('CANDIDATES.md' if cand else f'units/{u}/review.md · final/main.pdf p.{page}'),baseline_page=v.get('final_page',''),baseline_decision=v.get('decision',''),baseline_number=v.get('number',''),release=release)
 outa.append(d)
assert len(outa)==26
save(N/'assets.csv',outa)
pages={}
combined=table(F/'paragraphs.csv')
for k,v in us.items():
 f=v['source'];row=v.copy();edit=k=='U012'
 start=lab[v['anchor']]['page'];end=endpages[int(k[1:])-1]
 pages[k]=range(start,end+1)
 art=sorted([r for r in outa if r['unit']==k and r['status']!='candidate'],key=lambda r:int(r['input_at']))
 assert all(int(r['final_page']) in pages[k] for r in art),k
 for lbl in row['statement_labels'].split():assert lab[lbl]['page'] in pages[k],lbl
 n0=len((S/f).read_text().splitlines());n=len((R/f).read_text().splitlines())
 assert h(S/f)==v['verified_hash']
 assert edit==(h(S/f)!=h(R/f))
 rows=table(N/'units'/k/'paragraphs.csv')
 figures=' '.join(t['id'] for t in art)
 previous=v['change_summary'].replace('图 18','图 19') if k=='U023' else v['change_summary']
 delta='加入 A026，对照两类返回模型。回引首返图时写明 Σ 和 Φ。调节局部公式间距，引理 4.3 证明的起始段同页。' if edit else '源码逐字保留。'
 if (start,end)!=(int(v['final_pages'].split('–')[0]),int(v['final_pages'].split('–')[-1])):delta+='重新核对跨页位置。'
 if k=='U012':row['math']+=' 图 9 用两组行列式为 1 的模型。示例的正乘子和旋转环面不限制后文的一般情形。'
 row.update(start=1,end=n,in_paper_assets=figures,status='checked' if edit else 'unchanged-checked',snapshot_hash=h(R/f)[:12],change_summary=delta,evidence=f'units/{k}/review.md',baseline_span=f'1-{n0}',verified_hash=h(R/f),final_pages=span(start,end),baseline_source=f,baseline_start=1,baseline_end=n0,baseline_hash=h(S/f),figure_pages=' '.join(t['id']+'@'+str(t['final_page']) for t in art),paragraphs=f'units/{k}/paragraphs.csv',paragraph_count=len(rows),final_evidence='final/main.pdf · final/labels.csv · final/pages.csv · final/published.json',baseline_pages=v['final_pages'],figures=figures,release=release,baseline_release='ff02169',paragraph_changes=sum(q['comparison']!='逐字保留' for q in rows),notation_history=previous,combined_status=v['status'],original_pages=v['baseline_pages'],original_hash=v['baseline_hash'],combined_paragraph_changes=sum(q['unit']==k and q['comparison']!='逐字保留' for q in combined))
 assert (row['combined_status']=='checked')==(row['original_hash']!=row['verified_hash'])
 outu.append(row)
 lines=[f"# {k} · {v['title']}",f"定稿第 {row['final_pages']} 页。{delta}",'## 核对内容',row['math'],'## 符号修订记录',previous]
 if art:
  lines+=['## 关联图件']
  for a in art:
   lines+=[f"{a['id']} · 第 {a['final_page']} 页。{a['decision']}"]
 if edit:
  lines+=['## 对照图与后文的关系','新图置于 sec:return-maps 最后一个定义与 sec:weak-manifolds 之间。稳定面和不稳定面属于流；右邻二维图中的特征方向位于定点截面的切空间。椭圆模型的半径不变给出一个环面。后文研究扭转项时不依赖一般情形存在环面。','图 9、图 10 的首次引用分别在第 18、19 页。图 11 和图 12 的图源和图注原样保留。核对[逐段差异](paragraphs.csv)、[两种模型的点与乘子](../../final/models.json)及[图 9 单页](../../final/figure-9.pdf)。']
 if row['open_issues']:lines+=['## 既有待核项',row['open_issues'],'见[数学疑点](../../ISSUES.md)。']
 lines+=['## 核验',f"源码为 [{f}](../../final/source/{f})。与 ff02169 的[逐段对照](paragraphs.csv)以及[全部页码](../../final/pages.csv)分别按源码和实际渲染登记。以 8296035 为起点的符号对照保存在[合并表](../../final/paragraphs.csv)。",f"正式稿 SHA-256 为 {row['verified_hash']}。"]
 (N/row['evidence']).write_text('\n\n'.join(lines)+'\n')
save(N/'units.csv',outu)
assert sum(x['paragraph_changes'] for x in outu)==5 and sum(x['combined_paragraph_changes'] for x in outu)==52
notes=[x['review'] for x in table(p0/'final/pages.csv')[:17]]+(N/'pages-notes.txt').read_text().strip().splitlines()
assert len(notes)==43
rows=[]
rh={int(e['page']):e['independent'] for e in table(F/'remote-compare.csv')}
zh={int(e['page']):e['independent'] for e in table(F/'stock-compare.csv')}
for i,note in enumerate(notes,1):
 t=h(F/'pages'/f'page-{i:02d}.png')
 assert rh[i]==t==zh[i]
 rows.append(dict(page=i,units=' '.join([k for k,v in pages.items() if i in v]),assets=' '.join(x['id'] for x in outa if x['final_page']==i),review=note,rendered=t,remote_match=True,stock_match=True))
save(F/'pages.csv',rows)
print(Counter(r['status'] for r in outu),Counter(r['status'] for r in outa),len(rows))
