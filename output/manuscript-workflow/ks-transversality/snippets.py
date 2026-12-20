from blocks import *
S=N/'before/source'
folder=N/'reports'
aux=(F/'main.aux').read_text()
bib=dict(re.findall(r'^\\bibcite\{([^}]+)\}\{(\d+)\}',aux,re.M))
loc=labels(F)
loc_before=labels(W/'notation/base')
def quote(name,d,k,start,end=None,beg=None,stop=None):
 path=us[k]['source']
 data=blocks(d/path)
 t='\n\n'.join(part[2] for part in data[start:(end or start)+1])
 if beg:t=t[t.index(beg):]
 if stop:t=t[:t.index(stop)]
 assert t.strip() in (d/path).read_text()
 text=re.sub(r'\\cite(?:\[([^]]+)\])?\{([^}]+)\}',lambda m:'['+bib[m[2]]+(', '+m[1] if m[1] else '')+']',t)
 text=re.sub(r'\\(eq)?ref\{([^}]+)\}',lambda m:('(' if m[1] else '')+(loc_before if d==S else loc)[m[2]]['number']+(')' if m[1] else ''),text)
 text=text.replace(r'\input{figures/',r'\input{../final/source/figures/')
 (folder/(name+'.tex')).write_text(text.strip()+'\n')
 return [name,path,start,(end or start),sha(t.strip().encode())]
def make():
 rows=[]
 for rev,d in [('old',S),('new',R)]:
  b=d==S
  rows+=[quote('angular-'+rev,d,'U019',8,stop='In a local orthonormal frame'),
         quote('contact-'+rev,d,'U012',4,5,stop='For the $q$th iterate'),
         quote('radial-'+rev,d,'U004',14 if b else 16,beg='Weak convergence' if b else 'We compare'),
         quote('transport-'+rev,d,'U007',3,beg='Suppose $M$'),
         quote('closing-'+rev,d,'U023',8,stop=r'\end{proof}'),
         quote('quotient-'+rev,d,'U025',2),
         quote('current-'+rev,d,'U017',12 if b else 13,12 if b else 14,beg='For density on' if b else 'Write $',stop='Indeed, the stabilizer')]
 rows.append(quote('conventions-new',R,'U004',7,8))
 save(F/'excerpts.csv',[dict(zip(['excerpt','file','block_start','block_end','verbatim_sha256'],r)) for r in rows])
make()

