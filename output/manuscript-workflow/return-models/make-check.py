from paper import *
src=(W/'notation/verify.py').read_text()
def piece(a,b):
 start=src.index(a)
 return src[start:src.index(b,start)]
save(B/'inputs.csv',files(S))
X=N/'before'
save(X/'inputs.csv',files(X/'source'))
check=json.loads((F/'audit.json').read_text())
check.update(source_sha256=h(F/'source.zip'),status=Counter(u['status'] for u in table(N/'units.csv')),assets=Counter(u['status'] for u in table(N/'assets.csv')))
dump(F/'audit.json',check)
report=['记号与页码表','约定、弱极限及配对','接触形式与变时项','返回模型、乘子和环面限制','端点对、缩放、共轭与商流','逐单元页码、编译与引文边界']
save(F/'report-inspection.csv',[dict(page=j,review=u,rendered=h(N/'reports'/f'page-{j}.png')) for j,u in enumerate(report,1)])
s=piece('"""Read-only',"assert len(table('remote-files'))")
s=s.replace('for the notation revision','for the manuscript and return-model revision')
s=s.replace("[(B,old,seq0,57),(F,new,seq,58)]","[(B,old,seq0,58),(F,new,seq,59)]")
s=s.replace("len(delta(old,new))==21","len(delta(old,new))==2")
s=s.replace("B/'head.txt'","B/'revision.txt'").replace('ff02169c1362c39c6de66f771c39f9b73adce33c','6c32e7e1ae4530b694a54c5eac5e28b3edb409f6')
s=s.replace("audit['source_files']==58","audit['source_files']==59").replace("audit['base_pages']==41","audit['base_pages']==42").replace("audit['pages']==42","audit['pages']==43")
s+="""
X=root/'before';P=X/'source';original=inventory(P)
orig,seq_first=source(P)
assert original==packed(X/'source.zip')=={r['file']:r['sha256'] for r in read(X/'inputs.csv')}
assert len(original)==len(seq_first)==57 and git_tree(P)==text(X/'head.txt').splitlines()[1]
assert text(X/'head.txt').splitlines()[0]==text(B/'revision.txt').splitlines()[2]
assert len(table('remote-files'))==59
for r in table('remote-files'):
    assert old.get(r['path'],'')==r['baseline']
    assert all(new[r['path']]==r[k] for k in ('prepared','published','installed','archived'))
assert len(delta(original,new))==22
print('Verified the original, notation and figure revisions and the 59 TeX inputs.')
"""
s+=piece('if len(sys.argv)==3:\n    other=','assert parts==table').replace('all 58','all 59').replace("list(art)==['A%03d'%i for i in range(1,26)]","list(art)==['A%03d'%i for i in range(1,27)]").replace("{'checked':17,'unchanged-checked':8}","{'checked':1,'unchanged-checked':24}").replace("{'checked':4,'unchanged-checked':19,'candidate':2}","{'checked':1,'unchanged-checked':23,'candidate':2}")
s+="""
assert parts==table('paragraphs-delta') and len(parts)==281
for col,path,count in [('-delta',S,5),('',P,52)]:
    t=table('paragraphs'+col)
    assert len(t)==281
    assert [v for v in t if v['comparison']!='逐字保留']==table('changed-paragraphs'+col)
    assert len(table('changed-paragraphs'+col))==count
    for v in t:
        assert v['old_text']==span(path/v['old_source'],v['old_lines'])
        assert v['new_text']==span(R/v['new_source'],v['new_lines'])
        assert (v['old_text']==v['new_text'])==(v['comparison']=='逐字保留')
"""
s+=piece('for key,a in art.items():','# Reapply').replace('range(1,43)','range(1,44)').replace("figure}')==19","figure}')==20").replace("tikzpicture}')==23","tikzpicture}')==24")
s+="""
m=obj(F/'models.json')
assert m['file']==art['A026']['source'] and m['tikz_sha256']==new[m['file']]==filehash(root/'supplied/return-pair.tex')
assert m['figure_pdf_sha256']==filehash(F/'figure-9.pdf')
assert m['label']==art['A026']['label']=='fig:linear-return-models' and art['A026']['number']=='9'
assert m['figure']==9 and m['asset']=='A026' and m['unit']=='U012' and art['A026']['final_page']=='18'
assert delta(old,new)==sorted([units['U012']['source'],m['file']])
assert m['v']==[27,10] and m['hyperbolic']['Av']==[13.5,20] and m['elliptic']['r_squared']==829
assert m['hyperbolic']['det']==m['elliptic']['det']==1 and m['embedded_raster_images']==0
assert max(m['max_text_origin_drift_bp'])<.02 and max(m['elliptic']['maximum_coordinate_rounding_bp'].values())<.001
assert not any(a['status']=='blocked' for a in list(units.values())+list(art.values()))
for col,base_dir,old_map,total in [('-delta',S,old,7),('',P,original,75)]:
"""
s+='\n'.join('    '+r for r in piece('hunks=defaultdict(list)','state=old').replace("table('changes')","table('changes'+col)").replace("==68","==total").replace('delta(old,new)','delta(old_map,new)').replace('text(S/name)','text(base_dir/name)').replace('in old else','in old_map else').splitlines())+'\n'
s+="""
print('Checked the TeX differences, 25 units, 26 assets and 281 text blocks.')
"""
s+=piece('labels=auxiliary(F)',"assert {r['label'] for r in table('equations')").replace("==212","==214").replace("    assert base_labels[k]==(r['legacy'],r['oldpage'],r['destination'])","""    if k in base_labels:
        assert base_labels[k][:2]==(r['legacy'],r['oldpage'])
        if k.startswith('fig:'):assert int(r['number'])==int(r['legacy'])+int(int(r['legacy'])>=9)
        else:assert base_labels[k][2]==r['destination'] and r['legacy']==r['number']
    else:assert k==m['label'] and r['number']=='9'""").replace('for k in labels)==68','for k in base_labels)==16').replace('==349','==350').replace('==219','==220').replace('|proof|figure|equation','|proof|equation').replace("('statements',36,27),('equations',26,24)","('statements',36,36),('equations',26,26)")
s+=piece("assert {r['label'] for r in table('equations')","assert len(table('report-inspection'))").replace("table('equations')","table('notation-equations')").replace("('original',S,","('original',P,").replace("'基线':S","'基线':P").replace("'定稿':1867","'定稿':1881").replace("'定稿':172","'定稿':173").replace("(doc0,'基线'","(orig,'基线'").replace('292 symbol positions, 127 label identities','293 symbol positions, 128 labels').replace('==42 and filehash','==43 and filehash').replace("len(table('pages'))==42","len(table('pages'))==43").replace("'cycle_match',","")
s+="""
assert len(table('report-inspection'))==6
for q in table('report-inspection'):
    assert q['rendered']==filehash(root/'reports'/('page-'+q['page']+'.png'))
assert set(labels)-set(base_labels)=={m['label']}
assert len(table('figures'))==20
assert [r['label'] for r in table('figures')]==list(dict.fromkeys(x['target'] for x in table('references') if x['target'].startswith('fig:')))
"""
s+=piece("html=text(F/'review.html')","print('Verified all 42").replace("('old',B/'main.pdf')","('old',X/'main.pdf'),('fig',F/'figure-9.pdf')").replace("[(S,'old')","[(P,'old')").replace('==298','==300').replace('==47','==52')
s+="""
assert len(rows)==qa['groups_total'] and qa['pdf_links']==15
print('PASS 6c32e7e. Verified 43 manuscript pages, six report pages and four embedded PDFs.')
"""
(N/'verify.py').write_text(s)
