from paragraphs import *
from collections import Counter
def ranges(x):
 a,b,t=x
 return str(a) if a==b else '%d–%d'%(a,b)
def fmt(rows):
 return '、'.join(ranges(k) for k in rows)
def texnorm(t):
 t=re.sub(r'\\label\{[^}]+\}|\\(?:begin|end)\{samepage\}|\\(?:nopagebreak|par)\b','',t)
 t=re.sub(r'\\input\{figures/[^}]+\}',r'FIG',t)
 return ' '.join(t.split())
def decisions():
 sections=(W/'checks/decisions.txt').read_text().strip().split('@')[1:]
 assert len(sections)==len(us)==25
 for n,text in enumerate(sections,1):
  title,*parts=text.strip().splitlines()
  sn,title=title.split(' ',1)
  assert int(sn)==n
  target,result=title.split('|')
  old=chunks(n,False)
  new=chunks(n,True)
  assert len(parts)==len(new)
  covered=set(); rows=[];u=us[n-1]
  for j,(instr,now) in enumerate(zip(parts,new),1):
   nums,action,comment=instr.split(' ',2)
   ids=list(map(int,nums.split(',')))
   covered.update(ids)
   src=[old[k-1] for k in ids]
   one='\n\n'.join(k[2] for k in src)
   match= '逐字' if one==now[2] else ('同文' if texnorm(one)==texnorm(now[2]) else '有差异')
   rows.append(dict(unit=u['id'],old_paragraph=nums,old_source=u.get('baseline_source') or u['source'],old_lines=fmt(src),new_paragraph=j,new_source=u['actual_file'],new_lines=ranges(now),comparison=match,judgment=action,reason=comment,old_text=one,new_text=now[2]))
  assert set(range(1,len(old)+1))==covered
  yield u,target,result,rows
if __name__=='__main__':
 full=[]
 intro=['# 逐段对照与取舍','以 Stage 0 原稿和最终 TeX 非空行块为定位单位。空行分块，标题、图、公式与紧接的证明可能同块。节标题与输入、绿色分组归各节 index，摘要另见 [卷首记录](checks/front/review.md)。原稿 258 块，修订稿 274 块。下表每行对应一块定稿，原稿行号可能重复或不连续，表示拆分、合并或移位。','“保留”指保留论证与篇幅层次，实际文字差异另算。“逐字”不计段落两端的空白行。“同文”另忽略空格换行、图输入路径、定位标签和连排命令。“有差异”也可能包含段落分合。原文及修订文逐块并排存入 [总表](final/paragraphs.csv)。文献直接核对范围见 [出处](SOURCES.md)。',' · '.join(f'[{u["id"]}](#{u["id"].lower()})' for u in us)]
 sections=[]
 for u,q,goal,rows in decisions():
  uid=u['id'];d=W/'units'/uid
  full.extend(rows)
  write('paragraphs',rows,d)
  sections.extend(['## '+uid,'**'+u['focus']+'**　'+q+goal,'[原稿](stage0/source/'+rows[0]['old_source']+') · [修订稿](final/source/'+u['actual_file']+') · [数学与图件记录](units/'+uid+'/review.md) · [两稿逐段全文](units/'+uid+'/paragraphs.csv)','|原行|新行|文本|取舍|理由|\n|---|---|---|---|---|\n'+'\n'.join('|{old_lines}|{new_lines}|{comparison}|{judgment}|{reason}|'.format(**k) for k in rows)])
 write('paragraphs',full,F)
 (W/'PARAGRAPHS.md').write_text('\n\n'.join(intro+sections)+'\n')
 print(len(full),Counter(v['comparison'] for v in full),Counter(v['judgment'] for v in full))
