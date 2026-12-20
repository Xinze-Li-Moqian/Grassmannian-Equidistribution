from variants import *
orig=(N/'checks/first/unit.tex').read_text()
def wrap(left,right,cmd=r'\begin{samepage}',end=r'\end{samepage}'):
 l=orig.index(left)
 r=orig.index(right,l)+len(right)
 return orig[:l]+cmd+'\n'+orig[l:r]+end+orig[r:]
a=wrap('To see why',r'is exact on the annulus.')
b=wrap('To see why',r'is exact on the annulus.',r'\begingroup\postdisplaypenalty=10000\relax',r'\endgroup')
c=wrap('To see why',r'\dd\theta=0$.',r'\begin{samepage}',r'\par\end{samepage}')
d=orig.replace('To see why', '\nTo see why')
if __name__=='__main__':
 with ThreadPoolExecutor(max_workers=3) as pool:list(pool.map(build,[set_version(name,t) for name,t in [('pair',a),('paired-displays',b),('exactness',c),('paragraph',d)]]))
