g=obj(F/'geometry.json')
assert g['figure_pdf_sha256']==filehash(F/'figure-12.pdf')
assert g['figure']==12 and g['asset']=='A027' and g['unit']=='U014'
assert g['label']==art['A027']['label']=='fig:ks-transversality' and art['A027']['number']=='12'
assert art['A027']['final_page']=='23' and art['A027']['source']==g['model']
assert g['sha256']==new[g['model']]==filehash(root/'supplied/ks-plate.tex')
assert delta(old,new)==sorted([units['U014']['source'],g['model']])
assert g['embedded_raster_images']==0 and g['printed_words_matched']==113
assert max(g['max_text_origin_drift_bp'])<.04 and g['shared_rows']
assert g['report_pages']==g['report_bookmarks']==7
assert g['disjoint']['min_gap_bp']==11.5 and g['crossing']['slopes']==['24/59','-4/5']
assert g['crossing']['det']=='-8811' and g['tangency']['common_tangent']=='y=0'
from fractions import Fraction as Q
from math import comb
raw=text(R/g['model'])
@CURVES@
assert json.loads(json.dumps(curves,default=str))==g['curves']
host=units['U014']['source']
intro=('Figure~\\ref{fig:ks-transversality} illustrates the second\n'
       'condition on a transverse disk, both for distinct periodic\n'
       'orbits and for a single periodic orbit.')
withfig=text(R/host)
author=text(root/'supplied/figure.tex')
figure=author[author.index(r'\begin{figure}'):].strip().replace(r'\input{ks-plate}',r'\input{'+g['model'][:-4]+'}').replace('are disjoint.}',"are disjoint. Panel (e) shows the transverse homoclinic\nintersection required in Proposition~"+r'\ref{prop:analytic}.}')
extra=intro+'\n\n'+figure+'\n\n'
assert '\\end{definition}\n\n'+extra in withfig and withfig.count(extra)==1
for p in (r'\begin{samepage}',r'\end{samepage}'):
    assert withfig.count(p)==1
    withfig=withfig.replace(p,'')
assert withfig.replace(extra,'')==text(S/host)
assert len(re.findall(r'\\begin\{proof\}',doc))==audit['proofs_unchanged_except_pagination']==28
assert all(x in [(q['page'],q['destination'],q['target_page']) for q in table('links')] for x in [('23','figure.12','23'),('23','theorem.4.4','20')])
assert auxiliary(F)['def:kupka-smale'][:2]==('4.5','23')
assert auxiliary(F)['prop:analytic'][:2]==('4.4','20')
assert auxiliary(F)['fig:twist'][:2]==('13','24')
assert len(table('notation-delta'))==346
def tokens(v):
    return [(q['owner'],q['tex'],q['meaning']) for q in table('notation-delta') if q['version']==v]
assert tokens('基线')==tokens('定稿')
print('Checked the six panels from the supplied cubic curves, the original caption, links and proof text.')
