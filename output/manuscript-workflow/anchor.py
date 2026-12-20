from config import *
assert tex(L)==tex(S)
us=read('units')
anchors={2:'related-work',3:'outline',8:'fourier',9:'support-proof',18:'liouville-current',21:'minimizers',22:'conformal-selection',24:'fixed-metrics',25:'quotient'}
for i,u in enumerate(us,1):
 p=L/u['actual_file']; t=p.read_text()
 if i in anchors:
  tag='sec:'+anchors[i]
  assert not u['anchor'] and t.startswith('\\subsection{')
  t=t.replace('\n','\\label{'+tag+'}\n',1)
  u['anchor']=tag
 if i==1:t=t.replace('\\begin{equation}\n','\\begin{equation}\\label{eq:closing}\n')
 if i==2:
  t=t.replace('The closing problem}',r'The closing problem}\label{sec:closing-problem}').replace('Weyl law and equidistribution}',r'Weyl law and equidistribution}\label{sec:weyl-law}')
 if t.endswith('\n\n'):
  q=L/u['index']
  s='\\input{'+u['actual_file'][:-4]+'}\n'
  assert s in q.read_text()
  q.write_text(q.read_text().replace(s,s+'\n'))
  t=t[:-1]
 p.write_text(t)
write('units',us)
D=W/'anchors';D.mkdir(exist_ok=True)
snapshot(L,D/'source.zip')
