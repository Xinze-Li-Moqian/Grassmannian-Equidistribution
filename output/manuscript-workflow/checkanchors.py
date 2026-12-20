from config import *
D=W/'anchors'
assert all(labels(D)[k]==v for k,v in labels(W/'stage0').items())
print('new',set(labels(D))-set(labels(W/'stage0')))
assert not re.findall(r'Warning|full \\[hv]box|^!',(D/'main.log').read_text(),re.M)
assert re.sub(r'\\label\{[^}]*\}','',flat(L))==re.sub(r'\\label\{[^}]*\}','',flat(B))
assert (D/'main.out').read_bytes()==(W/'stage0/main.out').read_bytes()
assert (D/'main.toc').read_bytes()==(W/'stage0/main.toc').read_bytes()
exec((W/'compare.py').read_text().split('def raster',1)[1].split('a=raster')[0].join(['def raster','']))
r=raster(D)
assert [(x['pixels0'],x['text0']) for x in read('page-compare',W/'stage1')]==r
print(len(r),'pages identical')
write('labels',[dict(label=k,number=n,page=p) for k,(n,p) in labels(D).items()],D)
