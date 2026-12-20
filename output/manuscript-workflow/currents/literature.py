from paper import *
e={z['key']:z for z in table(A/'final/literature.csv')}
c=table(F/'citations.csv')
parts=defaultdict(list)
who={v:k for k,v in paths.items()}
for q in c:
 parts[q['key']].append((who[q['file']]+'@'+q['line']+' '+q['span']).strip())
items=[]
for x in table(F/'bibliography.csv'):
 k=x['key']
 a=next(q for q in c if q['key']==k)
 row=dict(e[k]) if k in e else dict(number='',key=k,page='',count='',callers='',scope='本次核对命题 14 和 15',works='Bonahon, The geometry of Teichmüller space via geodesic currents (1988)',evidence='第 151–152 页。命题 14 的长度配对与命题 15 的自交常数。',use='§5.2 只引用命题 14 比较双曲度量的长度约定。',urls='https://doi.org/10.1007/BF01393996',basis='')
 row.update(number=x['number'],key=k,page=a['page'],count=len(parts[k]),callers=' · '.join(parts[k]),basis='沿用此前文献记录。本轮核对调用位置、编号与 PDF 跳转。')
 assert int(x['uses'])==row['count']
 if k=='BonahonCurrents':row['basis']='新增核对。作者书目、原文页码与 DOI 见 SOURCES.md。'
 if k=='Bonahon':row['basis']='本轮重核 §4.1 及命题 4.4 和 4.5 的英译本。有序对的交换因子保留。'
 if k=='GR':row['basis']='本轮重核定理 3.2，引理 3.4、3.5，定义 4.1，定理 5.1 和推论 6.4。其余沿用旧记录。'
 if k=='Mamani':row['basis']='本轮重核 v2 引理 6.2 和 6.3，详情见 ISSUES.md。其余沿用旧记录。'
 items.append(row)
assert len(items)==41 and sum(z['count'] for z in items)==68
save(F/'literature.csv',items)
print('checked links and mapped 41 bibliography items to all 68 citations')

