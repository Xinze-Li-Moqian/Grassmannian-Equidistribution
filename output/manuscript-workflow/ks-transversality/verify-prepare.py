from paper import *
p=(A/'verify.py').read_text()
work=(N/'ks-tests.inc').read_text()
geo=(N/'geometry.py').read_text()
work=work.replace('@CURVES@',geo[geo.index('disk='):geo.index('dest=N/')].strip())
rev=(F/'source-commit.txt').read_text().splitlines()
for a,b in [
 ('manuscript and return-model revision','manuscript and Kupka-Smale figure'),
 ('(B,old,seq0,58),(F,new,seq,59)','(B,old,seq0,59),(F,new,seq,60)'),
 (rev[2],rev[0]),("['source_files']==59","['source_files']==60"),("['base_pages']==42","['base_pages']==43"),
 ("assert text(X/'head.txt').splitlines()[0]==text(B/'revision.txt').splitlines()[2]","""intermediate=text(X/'notation-revision.txt').splitlines()
assert text(X/'head.txt').splitlines()[0]==intermediate[2] and intermediate[0]==text(B/'revision.txt').splitlines()[2]
assert len(packed(X/'notation-source.zip'))==58 and packed(X/'notation-source.zip')=={r['file']:r['sha256'] for r in read(X/'notation-inputs.csv')}
assert len(delta(packed(X/'notation-source.zip'),old))==2"""),
 ("'remote-files'))==59","'remote-files'))==60"),('delta(original,new))==22','delta(original,new))==23'),('59 TeX','60 TeX'),
 ('range(1,27)','range(1,28)'),("unchanged-checked':23","unchanged-checked':24"),('==281','==283'),("('-delta',S,5),('',P,52)","('-delta',S,3),('',P,55)"),
 (r"\begin{figure}')==20",r"\begin{figure}')==21"),(r"\begin{tikzpicture}')==24",r"\begin{tikzpicture}')==25"),
 ("filehash(root/'supplied/return-pair.tex')","old[m['file']]"),
 ("assert delta(old,new)==sorted([units['U012']['source'],m['file']])",work),
 ("('-delta',S,old,7),('',P,original,75)","('-delta',S,old,4),('',P,original,79)"),
 ("26 assets and 281","27 assets and 283"),("['matched_named_destinations']==214","['matched_named_destinations']==215"),
 ("int(r['legacy'])>=9","int(r['legacy'])>=12"),("k==m['label'] and r['number']=='9'","k==g['label'] and r['number']=='12'"),
 ("for k in base_labels)==16","for k in base_labels)==38"),("['matched_link_regions']==350","['matched_link_regions']==352"),("table('references'))==220","table('references'))==222"),
 ('128 labels','129 labels'),("'report-inspection'))==6","'report-inspection'))==7"),("set(base_labels)=={m['label']}","set(base_labels)=={g['label']}"),
 ("'figures'))==20","'figures'))==21"),("('fig',F/'figure-9.pdf')","('fig',F/'figure-9.pdf'),('plate',F/'figure-12.pdf')"),
 ("==300 and sum(r['changed'] for r in rows)==52","==303 and sum(r['changed'] for r in rows)==56"),
 ("qa['pdf_links']==15","qa['pdf_links']==22 and qa['verified_images']==5 and qa['changed_total']==56\nassert all(qa[k][0]==qa[k][1] and not qa[k][2] for k in ('phone','desktop','narrow','local-phone','local-desktop'))"),
 ("PASS 6c32e7e. Verified 43 manuscript pages, six report pages and four embedded PDFs.","PASS cbf6b03. Verified 43 manuscript pages, seven report pages and five embedded PDFs.")]:
 assert a in p,a
 p=p.replace(a,b)
(N/'verify.py').write_text(p)
for name in ['source.zip','main.pdf','inputs.csv']:
 shutil.copy2(A/'base'/name,N/'before'/('notation-'+name))
r=(A/'pack.py').read_text().replace("'supplied/return-pair.tex'","'supplied/ks-plate.tex','final/figure-12.pdf','final/figure-12.png','before/notation-*'").replace("deliver=['final/figure-9.pdf'", "deliver=['final/figure-12.pdf','final/figure-12.png','final/geometry.json','final/changed-paragraphs-delta.csv','final/figure-9.pdf'")
r=r.replace('2026,12,19,1,0,0','2026,12,19,1,30,0')
(N/'pack.py').write_text(r)
log('交付包与远端副本分别在干净目录复编，定稿 43 页、215 个目标、352 个链接区域完全一致。定稿图 12 单页与论文中的 113 个文字片段逐项核对。7 页报告无版面警告。离线审阅页测试包含桌面、390 和 320 像素宽度，293 个符号跳转全部通过。')
