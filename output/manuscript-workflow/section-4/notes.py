from blocks import *
def ids(s):
 a=[]
 for z in s.split(','):
  if z in ['','-']:continue
  m=list(map(int,z.split('-')))
  a.extend(range(m[0],m[-1]+1))
 assert len(a)==len(set(a))
 return a
def desc(k,n,mode='both'):
 for loc in ([S,work] if mode=='both' else [work]):
  print('base' if loc==S else 'new')
  print(' | '.join('%s:%s'%(i,normalized(b).replace('\\subsubsection{','§').replace('\\begin{','[')[:n]) for i,(_,_,b) in enumerate(blocks(loc/un(k))[1:],1)))
if __name__=='__main__':desc(*map(int,sys.argv[1:3]),*sys.argv[3:])
def readmap(k,where):
 uid=f'U{k:03}'
 old=blocks(S/un(k))
 new=blocks(where/un(k))
 spec=N/'records'/(uid+'.txt')
 notes=spec.read_text().strip().splitlines()
 row,cover,seen=[],set(),set()
 for m,line in enumerate(notes,1):
  a,b,q,r=line.split('|',3)
  o,t=ids(a),ids(b)
  assert all(x in range(1,len(old)) for x in o),(k,line,len(old))
  assert all(x in range(1,len(new)) for x in t),(k,line,len(new))
  assert not seen.intersection(t),(k,line,t)
  seen.update(t);cover.update(o)
  def code(items,js):return '\n\n'.join(items[j][-1] for j in js)
  def lines(items,js):return ', '.join(span(items[g[0]][0],items[g[-1]][1]) for g in [ids(z) for z in js.split(',')] if g)
  lo,ln=lines(old,a),lines(new,b)
  if q=='保留':assert code(old,o)==code(new,t),(k,line)
  row.append(dict(unit=uid,part=m,source=un(k),old_paragraph=a,new_paragraph=b,old_lines=lo,new_lines=ln,action=q,reason=r,old=code(old,o),new=code(new,t)))
 assert seen==set(range(1,len(new))),(k,'new',set(range(1,len(new)))-seen)
 assert cover==set(range(1,len(old))),(k,'old',set(range(1,len(old)))-cover)
 return row

