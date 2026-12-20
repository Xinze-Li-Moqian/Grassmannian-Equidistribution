from paper import *
R=F/'source'
def blocks(path):
 ls=path.read_text().splitlines()
 ranges=[(n,line) for n,line in enumerate(ls,1) if line.strip()]
 blocks_=[]
 for n,line in ranges:
  if not blocks_ or n!=blocks_[-1][1]+1:blocks_.append([n,n,line])
  else:
   blocks_[-1][1]=n
   blocks_[-1][2]+='\n'+line
 assert len(blocks_)==len(re.split(r'\n\s*\n',path.read_text().strip()))
 return [None]+blocks_
def span(x,y):return str(x) if x==y else f'{x}–{y}'
