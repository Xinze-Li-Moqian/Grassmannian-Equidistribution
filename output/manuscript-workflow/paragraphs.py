from config import *
us=read('units')
F=W/'final'
R=F/'source'
def chunks(i,current):
 u=us[i-1]
 if current:
  f=u['actual_file']
  start=1
  lines=(R/f).read_text().splitlines()
 else:
  f=u.get('baseline_source') or u['source']
  start,end=map(int,u['baseline_span'].split('-'))
  lines=(B/f).read_text().splitlines()[start-1:end]
 blocks=[]
 for n,l in enumerate(lines,start):
  if not l.strip():continue
  if not blocks or n>blocks[-1][1]+1:
   blocks.append([n,n,l])
  else:blocks[-1][1]=n;blocks[-1][2]+='\n'+l
 return blocks
def snap(t):
 t=re.sub(r'\\(?:label|input)\{[^}]+\}','',t)
 t=re.sub(r'\\(?:begin|end)\{(?:samepage|proof)\}|\\(?:noindent|centering|par|nopagebreak)\b','',t)
 t=re.sub(r'\\begin\{figure\}[^\\]*\\caption\{','FIG ',t)
 t=re.sub(r'\\(?:sub)+section\{[^\n]*\}\s*','',t)
 t=re.sub(r'\\\[.*?\\\]|\\begin\{(equation|align\*)\}.*?\\end\{\1\}', ' ◇ ',t,flags=re.S)
 return ' '.join(t.split())
if __name__=='__main__':
 for i in map(int,sys.argv[1:]):
  print(us[i-1]['id'])
  for k in [False,True]:
   print('new' if k else 'base')
   for j,(a,b,t) in enumerate(chunks(i,k),1):
    s=snap(t)
    print('%2d %3d-%-3d '%(j,a,b), s[:65]+('  … '+s[-27:] if len(s)>95 else s[65:]))
