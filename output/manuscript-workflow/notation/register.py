"""Publish current working lists, keeping the previous 8296035 delivery intact."""
from paper import *
R=F/'source'
lab=labels(F)
info={q['label']:q for q in table(F/'labels.csv')}
units0={r['id']:r for r in table(N/'units.csv')}
art0={r['id']:r for r in table(N/'assets.csv')}
endpages=[3,4,5,8,9,10,11,14,16,16,17,20,22,25,29,29,30,32,34,35,36,38,38,39,41]
diagrams={'A007':12,'A008':12,'A016':28,'A025':18}
def page_range(a,b):return str(a) if a==b else str(a)+'–'+str(b)
for file in ['CANDIDATES.md','checks/calibration-notes.md','checks/U019-pilot.diff','checks/U022-pilot.diff','stage0/source/sections/03-conjugate-points.tex','stage0/source/sections/04-rigidity.tex',*re.findall(r'\]\(((?:candidates|checks)/[^)]+)\)',(W/'CANDIDATES.md').read_text())]:
 t=N/file
 if not t.exists():
  t.parent.mkdir(parents=True,exist_ok=True)
  shutil.copyfile(W/file,t)
 assert h(t)==h(W/file)
outa=[];outu=[]
fkeys=list(assets['A001'].keys())
for k,v in assets.items():
 a=art0[k]
 u=a['unit'];f=a['source'];lb=a['label']
 row={key:v.get(key,'') for key in fkeys}
 if k=='A025':
  row.update(host='sec:return-maps 中接触形式定义后，求值式前',location='4.2.1',proposed_file=contact,actual_file=contact,host_file=us[u]['source'],other_refs='—')
 cand=a['status']=='candidate'
 assert a['sha256']==h((N if cand else R)/f)
 page=lab[lb]['page'] if lb else diagrams.get(k,'')
 refs=info[lb]['callers'] if lb else '—'
 row.update(status=a['status'],snapshot_hash=a['sha256'][:12],other_refs=refs or '—',decision=a['decision'],input_at=a['input_at'] if not cand else '—',new_hash=a['sha256'][:12],baseline_source='' if k=='A025' else f,baseline_hash=a['baseline_hash'],number=lab[lb]['number'] if lb else '',final_page=page,sha256=a['sha256'],evidence=('CANDIDATES.md' if cand else f'units/{u}/review.md · final/main.pdf p.{page}'),baseline_page=v.get('final_page',''),baseline_decision=v.get('decision',''))
 outa.append(row)
assert len(outa)==25
for k,v in us.items():
 a=units0[k];row=v.copy();f=a['source']
 start=lab[v['anchor']]['page'];end=endpages[int(k[1:])-1]
 art=sorted([r for r in outa if r['unit']==k and r['status']!='candidate'],key=lambda r:int(r['input_at']))
 assert all(start<=int(r['final_page'])<=end for r in art)
 for lbl in row['statement_labels'].split():assert start<=lab[lbl]['page']<=end
 n0=len((S/f).read_text().splitlines());n=len((R/f).read_text().splitlines())
 assert h(R/f)==a['verified_hash'] and h(S/f)==a['baseline_hash']
 rows=table(N/'units'/k/'paragraphs.csv')
 cand=' '.join(t['id'] for t in outa if t['unit']==k and t['status']=='candidate')
 assert cand==v['candidate_assets']
 figures=' '.join(t['id'] for t in art)
 row.update(start=1,end=n,actual_file=f,proposed_file=f,in_paper_assets=figures,status=a['status'],snapshot_hash=a['verified_hash'][:12],change_summary=a['change_summary'],evidence=f'units/{k}/review.md',open_issues=v['open_issues'],baseline_span=f'1-{n0}',verified_hash=a['verified_hash'],final_pages=page_range(start,end),baseline_source=f,baseline_start=1,baseline_end=n0,baseline_hash=a['baseline_hash'],figure_pages=' '.join(t['id']+'@'+str(t['final_page']) for t in art),paragraphs=f'units/{k}/paragraphs.csv',paragraph_count=len(rows),final_evidence='final/main.pdf · final/labels.csv · final/checkpoints.csv · final/pages.csv',baseline_pages=v['final_pages'],math=a['math'],figures=figures,notation_edits=sum(t['comparison']!='逐字保留' for t in rows),release='ff02169')
 if k=='U017':row['result']='固定标记长度、geodesic currents、交数和弱拓扑的约定。'
 if k=='U025':row['math']=row['math'].replace('(ψ_t)₍#₎λ','(ψ_t)_#λ')
 outu.append(row)
assert len(outu)==25 and sum(int(u['notation_edits']) for u in outu)==48
def set_table(p,rows,prev=None):
 tmp=N/'checks'/('out-'+p.name)
 save(tmp,rows)
 if p.exists() and prev and p.read_bytes() not in (prev.read_bytes(),tmp.read_bytes()):raise ValueError('Please merge parallel table edits first. '+str(p))
 os.replace(tmp,p)
for kind,rows in [('units',outu),('assets',outa)]:
 name=kind+'.csv'
 set_table(N/name,rows)
 copies=[row.copy() for row in rows]
 for t in copies:
  for key in ['evidence','paragraphs','final_evidence']:
   if t.get(key) and t[key]!='CANDIDATES.md':t[key]=' · '.join('notation/'+z for z in t[key].split(' · '))
 set_table(W/name,copies,B/name)
print(Counter(r['status'] for r in outu),Counter(r['status'] for r in outa))
oldlit=table(W/'final/literature.csv')
cit=table(F/'citations.csv')
for e in oldlit:
 match=[r for r in cit if e['key']==r['key']]
 assert len(match)==int(e['count'])
 e.update(page=match[0]['page'],callers=' | '.join((next((k for k,v in us.items() if v['source']==r['file']),r['file'])+'@'+r['line']+' '+r['span']).strip() for r in match),basis='沿用 8296035 的版本与来源核对范围，按 ff02169 更新引用位置')
save(F/'literature.csv',oldlit)

