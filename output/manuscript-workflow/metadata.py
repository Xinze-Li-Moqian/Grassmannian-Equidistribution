from reading import *
from collections import Counter
original=read('units',W/'original')
aa=read('assets');a0=read('assets',W/'original')
assert len(aa)==len(a0)==24
assert len(us)==len(original)==25
base=tex(B);new=tex(R)
label={r['label']:r for r in read('labels',F)}
head={k:r['title'] for r in read('headings',F) for k in r['labels'].split()}
fnotes=dict(r.split(' ',1) for r in (W/'checks/figure-decisions.txt').read_text().splitlines())
fpages={'A007':'11','A008':'12','A016':'28'}
ps=['1–3','3–4','4–5','5–8','8','8–9','9–10','10–14','14–16','16','16–17','17–19','19–21','21–25','25–28','28','28–30','30–32','32–34','34','34–35','35–37','37–38','38','38–40']
for a,o in zip(aa,a0):
 uid=a['unit'];aid=a['id'];k=a['label']
 assert aid==o['id'] and uid==o['unit'] and (not o['label'] or o['label']==k)
 u=next(v for v in us if v['id']==uid);p=u['actual_file'];f=a['actual_file']
 included=a['status']=='checked'
 fig=(R if included else W)/f
 h=digest(fig.read_bytes())
 assert h[:12]==a['new_hash']
 n=label[k]['number'] if k else ''
 pno=label[k]['page'] if k else fpages.get(aid,'')
 lines=(R/p).read_text().splitlines()
 locs=[i for i,t in enumerate(lines,1) if f[:-4] in t]
 if included:
  assert locs==[int(a['input_at'])] and pno
  assert (k and label[k]['owner']==uid and label[k]['callers']==a['other_refs']) or (not k and a['kind']=='display')
  assert a['other_refs']!='—' or not k
  assert f==o['proposed_file']
  assert base[o['source']][:12]==o['snapshot_hash']
 else:
  assert locs==[] and h[:12]==o['snapshot_hash'] and a['status']=='candidate'
 variant={'A018':'A018-merge','A024':'A024-revised'}.get(aid)
 preview='checks/previews/'+variant+'.tex' if variant else ''
 a.update(subject=('切向量的拉回与余切向量的正向输运' if aid=='A006' else o['subject']),source=f,baseline_source=o['source'],baseline_hash=o['snapshot_hash'],snapshot_hash=h[:12],number=n,final_page=pno,host_file=p,sha256=h,decision=fnotes[aid],title=head[u['anchor']],preview_tex=preview,preview_pdf=f'checks/previews/{aid}.pdf' if variant else '',evidence=f'units/{uid}/review.md'+(' · CANDIDATES.md' if variant else f' · final/main.pdf p.{pno}'))
assert sum(1 for a in aa if a['sha256'][:12]!=a['baseline_hash'])==1
assert len(fnotes)==len(aa)
write('assets',aa)
for i,((u,q,goal,rows),o) in enumerate(zip(decisions(),original)):
 u.pop('definition_tags',None)
 uid=u['id'];f=u['actual_file'];v=(R/f).read_text()
 assert uid==o['id'] and f==u['proposed_file'] and new[f]==u['verified_hash']
 title=head[u['anchor']]
 assert label[u['anchor']]['page']==ps[i].split('–')[0]
 assets=[a for a in aa if a['unit']==uid]
 assert ' '.join(a['id'] for a in assets if a['status']=='checked')==u['in_paper_assets']
 assert all(a['host_file']==f for a in assets)
 u.update(source=f,start='1',end=str(len(v.splitlines())),snapshot_hash=new[f][:12],baseline_source=o['source'],baseline_start=o['start'],baseline_end=o['end'],baseline_hash=o['snapshot_hash'],final_pages=ps[i],figure_pages=' '.join(a['id']+'@'+a['final_page'] for a in assets if a['final_page']),title=title,task=q,result=goal,paragraphs='units/'+uid+'/paragraphs.csv',paragraph_count=str(len(rows)),candidate_assets=' '.join(a['id'] for a in assets if not a['final_page']),statement_labels=' '.join(a['label'] for a in read('statements',F) if a['unit']==uid),final_evidence='final/main.pdf · final/labels.csv · final/checkpoints.csv · final/pages.csv')
 d=W/'units'/uid
 text=(d/'review.md').read_text().split('\n## 定稿索引')[0].rstrip()
 text=text.replace('待核项为 无。','本单元无另列待核项。').replace('待核项为 ','另请留意 ').replace('。。','。')
 text=re.sub(r'(?:本轮)*版本以同目录 source.zip 为准，context.json 记录调用关系，revision.diff 相对于锚点版。', '本轮版本见 [源码快照](source.zip)、[调用关系](context.json) 及[相对锚点版的改动](revision.diff)。',text)
 text=text.replace('另请留意 ','').replace('见 ISSUES.md','见 [疑点记录](../../ISSUES.md)').replace('见 SOURCES.md','见 [引文原文记录](../../SOURCES.md)').replace('复核；本推论','复核。本推论')
 text=re.sub(r'\n{3,}','\n\n',text).replace('无警告\n','无警告。\n')
 text+='\n\n## 定稿索引\n\n'+q+goal+'\n\n[定稿正文](../../final/source/'+f+') 在 [整篇 PDF](../../final/main.pdf) 第 '+ps[i]+' 页。'
 if assets:text+='图件去向见 [图件表](../../assets.csv)。'
 text+='上方页码、日志和快照对应单元验收时的全文。最终构建已复查全部受影响页，见 [终版版面记录](../../LAYOUT.md)。\n\n[本单元逐段对照](paragraphs.csv) · [取舍索引](../../PARAGRAPHS.md#'+uid.lower()+')\n'
 (d/'review.md').write_text(text)
write('units',us)
print(Counter(u['status'] for u in us),Counter(a['status'] for a in aa))
