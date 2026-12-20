from config import *
F=W/'final'
a=read('citations',F)
b=read('units')
src=(W/'SOURCES.md').read_text()
lines=[l for l in src.splitlines() if l.startswith('|')][2:]
assert len(lines)==37
ids=['10','30','24','6','14','26','7','27','34','11','12','26','5','17','18 19 36','32','32','35','3 8','15','25','28','22','33','9','1','32','2','20 37','31','33','30','21','16','4','30','23','31','13','29']
level={2:'已核开篇，背景引文',3:'原著目录与后文转述',5:'按正文指定英译本',14:'间接，未取得原刊',29:'原文命题与辅助引理，见疑点',32:'原书提要与后文转述',33:'译本开篇与后文转述',34:'原刊和作者稿，见排印疑点',36:'原刊条目与后文转述',40:'间接，未取得问题页'}
records=[]
keys=[]
for n,l in enumerate(ids,1):
 rows=[v for v in a if int(v['number'])==n];key=rows[0]['key']
 assert len(set(v['key'] for v in rows))==1
 keys.append(key)
 callers=[(next(u['id'] for u in b if u['source']==v['file']),v['line'],v['span']) for v in rows]
 cv=' | '.join(uid+'@'+num+((' '+v) if v else '') for uid,num,v in callers)
 extracts=[lines[int(m)-1].strip('|').split('|') for m in l.split()]
 fields=[' / '.join(x[z] for x in extracts) for z in range(3)]
 h=re.findall(r'\]\((https://[^)]+)\)', ' '.join(fields))
 assert h
 records.append(dict(number=n,key=key,page=rows[0]['page'],count=len(rows),callers=cv,scope=level.get(n,'已核所用位置'),works=fields[0],evidence=fields[1],use=fields[2],urls=' '.join(h)))
assert len(set(keys))==40 and len(a)==sum(v['count'] for v in records)==68
write('literature',records,F)
if 'final/literature.csv' not in src:
 src=src.replace('表中链接指向实际检查的版本。','表中链接指向实际检查的版本。[按书目编号查 40 项](final/literature.csv) 或 [按 68 处调用查源文件与行号](final/citations.csv)。同一行合列的文献按表内分工理解。')
 (W/'SOURCES.md').write_text(src)
print(len(records),'verified indexing')
