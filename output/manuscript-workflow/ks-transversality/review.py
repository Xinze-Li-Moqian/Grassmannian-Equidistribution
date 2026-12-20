"""Build the single-file, private, offline manuscript review."""
from paper import *
from base64 import b64encode
from difflib import SequenceMatcher
from html import escape
R=F/'source'
S=N/'before/source'
def b64(p):return b64encode(p.read_bytes()).decode('ascii')
def highlight(a,b):
 if a==b or not a or not b:return [escape(a),escape(b)]
 tokenize=lambda s:re.findall(r'\\(?:[A-Za-z]+|.)|[A-Za-z0-9]+|\s+|.',s,re.S)
 a,b=tokenize(a),tokenize(b)
 x=[];y=[]
 for act,i,j,u,v in SequenceMatcher(None,a,b,autojunk=False).get_opcodes():
  for out,ls in ((x,a[i:j]),(y,b[u:v])):
   t=escape(''.join(ls))
   if act!='equal' and t.strip():t='<mark>'+t+'</mark>'
   out.append(t)
 return [''.join(x),''.join(y)]
units=table(N/'units.csv');arts=table(N/'assets.csv')
for u in units:u.update(baseline_pages=u['original_pages'],status=u['combined_status'],change_summary=u['notation_history']+' '+(us[u['id']]['change_summary'] if u['id']=='U012' else u['change_summary'] if u['id']=='U014' else ''))
data=[]
cuts=defaultdict(list)
for x in table(F/'paragraphs.csv'):
 k=x['unit'];i=x['new_paragraph']
 # Compare the complete argument together where the boundary between two paragraphs moved.
 key=(k,'contact') if k=='U012' and i in ('4','5') else (k,x['old_paragraph'] or 'new'+i)
 cuts[key].append(x)
for (k,i),cluster in cuts.items():
 f=cluster[0]['new_source']
 def block(kind,root):
  spans=[q[kind+'_lines'] for q in cluster if q[kind+'_lines']]
  if not spans:return '',''
  a=int(spans[0].split('–')[0]);b=int(spans[-1].split('–')[-1])
  return str(a)+('–'+str(b) if a!=b else ''),'\n'.join((root/f).read_text().splitlines()[a-1:b])
 a,s=block('old',S);b,t=block('new',R)
 act=' · '.join(dict.fromkeys(q['judgment'] for q in cluster))
 unchanged=all(q['comparison']=='逐字保留' for q in cluster)
 reason=''.join(q['reason'] for q in cluster) if not unchanged else ''
 data.append(dict(unit=k,id=k+'-'+cluster[0]['new_paragraph'],file=f,old=a,new=b,what=act,reason=reason,changed=not unchanged,src=highlight(s,t)))
for a in arts:
 if a['status']=='candidate':continue
 f=a['source'];x=(S/f).read_text() if (S/f).exists() else '';y=(R/f).read_text()
 data.append(dict(unit=a['unit'],file=f,id=a['id'],old='1–'+str(len(x.splitlines())) if x else '',new='1–'+str(len(y.splitlines())),what=('图 '+a['number'] if a['number'] else a['subject'])+' · 第 '+a['final_page']+' 页',reason=a['decision'],changed=x!=y,src=highlight(x,y)))
m={k:r for k,r in us.items()}
data.sort(key=lambda r:(r['unit'],r['id'].startswith('A'),int(r['new'].split('–')[0])))
sym=table(F/'notation.csv')
for q in sym:
 assert q["context"][int(q["column"])-1:].startswith(q["tex"]),q
 if q['owner'].startswith('A'):q['unit']=assets[q['owner']]['unit']
 else:q['unit']=q['owner']
uinfo={r['id']:{k:r[k] for k in ['id','title','location','final_pages','baseline_pages','anchor','math','status','change_summary']} for r in units}
pdfs={'plate':b64(F/'figure-12.pdf'),'old':b64(N/'before/main.pdf'),'fig':b64(F/'figure-9.pdf'),'new':b64(F/'main.pdf'),'rep':b64(F/'report.pdf')}
template=(N/'review-template.html').read_text()
for key,val in [('DATA',data),('SYMBOLS',sym),('UNITS',uinfo),('PDFS',pdfs)]:
 template=template.replace('@@'+key+'@@',json.dumps(val,ensure_ascii=False,separators=(',',':')).replace('<',r'\u003c'))
for name in ['before1','before2','contact']:
 template=template.replace('@@'+name+'@@',b64(N/'checks/reader'/(name+'.png')))
template=template.replace('@@modelimg@@',b64(F/'figure-9.png'))
template=template.replace('@@plateimg@@',b64(F/'figure-12.png'))
assert '@@' not in template
(F/'review.html').write_text(template)
print('offline comparison, rows',len(data),sum(q['changed'] for q in data),'notation',len(sym),'bytes',(F/'review.html').stat().st_size)

