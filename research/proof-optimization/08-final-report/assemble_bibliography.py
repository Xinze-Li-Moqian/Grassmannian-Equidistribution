"""Rebuild the candidate bibliography from the frozen manuscript and new verified entries."""
from pathlib import Path
import re
import zipfile
root=Path(__file__).resolve().parent.parent
paper=root/'07-optimized-manuscript'
with zipfile.ZipFile(root/'00-baseline/sources-and-history.zip') as z:
    old=z.read('overleaf/references.tex').decode()
new=(root/'01-literature/candidate-bibliography-additions.txt').read_text()
source='\n'.join(p.read_text() for p in sorted((paper/'sections').glob('*.tex')))
cites={x for s in re.findall(r'\\cite(?:\[[^\]]*\])?\{([^}]+)\}',source) for x in s.split(',')}
head=old[:old.index(r'\bibitem')]
data=old[len(head):old.index(r'\end{thebibliography}')]+ '\n'+new
data='\n'.join(s for s in data.split('\n') if not s.startswith('%'))
items={p.split('}')[0]:r'\bibitem{'+p.strip() for p in data.split(r'\bibitem{')[1:]}
order="""Almgren Anosov Bernard Bjorck BLP Bonahon BonahonCurrents Bowen BM Chen CM CKW Contreras CO CS CG DRH EPS ES Flaminio GR GRgreen Graham Gromov Guth Han IrieDensity Irie IrieICM IMN Katok KKW KKPS Lalley LiStaffa LMN LiuLiu LV LF Mamani MR MNS Mir PP Pitts PS Pugh Rifford RHW Schroeder Sigmund White""".split()
assert cites.issubset(set(order)&items.keys()),cites-(set(order)&items.keys())
text=head+'\n\n'.join(items[k] for k in order if k in cites)+'\n\n'+r'\end{thebibliography}'+'\n'
(paper/'references.tex').write_text(text)
print(len(cites),'candidate references')

