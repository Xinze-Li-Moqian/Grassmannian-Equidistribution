from config import *
d0=W/'stage0';d1=W/'stage1'
assert flat(B)==flat(S)
assert labels(d0)==labels(d1)
for ext in ['aux','toc','out']:
 a='main.'+ext
 print(a,(d0/a).read_bytes()==(d1/a).read_bytes())
 assert (d0/a).read_bytes()==(d1/a).read_bytes()
def raster(d):
 pdf=d/'main.pdf'
 text=subprocess.check_output(['pdftotext','-layout',pdf,'-']).split(b'\x0c')
 raw=subprocess.check_output(['pdftoppm','-r','108',pdf])
 hdr=b'P6\n918 1188\n255\n'
 step=len(hdr)+918*1188*3
 assert len(raw)%step==0 and raw.startswith(hdr)
 return [(digest(raw[i:i+step]),digest(text[i//step])) for i in range(0,len(raw),step)]
a=raster(d0);b=raster(d1)
assert len(a)==len(b)
r=[dict(page=i+1,pixels0=p,pixels1=q,text0=t,text1=u,equal=p==q and t==u) for i,((p,t),(q,u)) in enumerate(zip(a,b))]
write('page-compare',r,d1)
print(len(r),'pages, different:',[line['page'] for line in r if not line['equal']])
assert a==b
