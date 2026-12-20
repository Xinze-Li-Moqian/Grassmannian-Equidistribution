"""Validate local PDF references including xr-hyper cross-document links."""
import argparse, hashlib, json, subprocess
from pathlib import Path
from collections import Counter
from pypdf import PdfReader, __version__

V=Path(__file__).resolve().parent
ap=argparse.ArgumentParser()
ap.add_argument('--out',type=Path,default=V/'tex')
ap.add_argument('--artifacts',type=Path,default=V.parent)
a=ap.parse_args()
data=json.loads((a.out/'results.json').read_text())
assert data['official_sources_unchanged']
assert data['sectionSha256']==hashlib.sha256((V.parent/'section4-alternative.tex').read_bytes()).hexdigest()
full='candidate-full.pdf'
files=[full,'section4-alternative.pdf']
readers={name:PdfReader(a.artifacts/name,strict=True) for name in files}
res={}
for name,r in readers.items():
    f=a.artifacts/name
    assert hashlib.sha256(f.read_bytes()).hexdigest()==data['build'][f.stem]['fingerprint']
    assert not data['build'][f.stem]['issues']
    dest=r.named_destinations
    for d in dest.values(): assert 0<=r.get_destination_page_number(d)<len(r.pages)
    counts=Counter()
    xlinks=[]
    for i,page in enumerate(r.pages,1):
        for ref in page.get('/Annots',[]):
            link=ref.get_object()
            if link['/Subtype']!='/Link': continue
            action=link['/A']
            mode=action['/S']
            counts[mode]+=1
            if mode=='/GoTo': assert action['/D'] in dest
            elif mode=='/GoToR':
                assert action['/F']==full and name!=full and action['/D'] in readers[full].named_destinations
                xlinks.append(dict(page=i,file=full,destination=str(action['/D'])))
            else:
                assert mode=='/URI' and action['/URI'].startswith(('https://','http://','mailto:'))
    raw=subprocess.check_output(['pdftotext','-layout',str(f),'-'],text=True)
    assert '??' not in raw
    assert 'Generic rigidity of invariant measures' in raw
    assert 'Figure 9.' in raw
    assert all(x in raw for x in ('Lemma 4.1.', 'Definition 4.3.', 'Proposition 4.7','Lemma 4.9.', 'Proof of Theorem 1.3.'))
    res[name]=dict(pages=len(r.pages),destinations=len(dest),counts=dict(counts),external_companion=xlinks)
assert res[files[1]]['external_companion']
print('All internal and companion targets resolve. Remote URI syntax checked only.')
print({n:x['counts'] for n,x in res.items()})
(a.out/'links.json').write_text(json.dumps(dict(pypdf=__version__,files=res),indent=2)+'\n')
