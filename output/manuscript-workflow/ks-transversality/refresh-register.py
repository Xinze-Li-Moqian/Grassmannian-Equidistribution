from paper import *
r=(A/'register.py').read_text()
def replace(a,b):
 global r
 assert a in r,a
 r=r.replace(a,b)
replace("p0=W/'notation'","p0=A")
replace("release=='6c32e7e'","release=='cbf6b03'")
replace('26,29,29,31,33,35,35,36,38,39,39,41','26,30,30,31,33,35,36,37,39,39,40,42')
replace("k=='A026'","k=='A027'")
replace("decision='图 12 保留","decision='图 13 保留")
replace("d.update(host='sec:return-maps 的乘子、双曲型、椭圆型与无理椭圆型定义之后')","d.update(host='def:kupka-smale 的第二条，图注回引 prop:analytic')")
replace('新图 9 采用作者 TikZ 原件。用空心 v、实心 Av 标出一次返回。图注给出 λ_s=1/2、λ_u=2 及 e^{±iβ}，环面仅属于刚性旋转模型。','图 12 采用作者原始 TikZ。左侧区分极限轨道，右侧两行使用同一组三类局部截痕。(a)、(d) 限于所示弧，(c)、(f) 被排除，(e) 为命题 4.4 使用的横截同宿点。')
replace("assert len(outa)==26","assert len(outa)==27")
replace("edit=k=='U012'","edit=k=='U014'")
replace("previous=v['change_summary'].replace('图 18','图 19') if k=='U023' else v['change_summary']","previous=v['notation_history'].replace('图 19','图 20') if k=='U023' else v['notation_history']")
replace("加入 A026，对照两类返回模型。回引首返图时写明 Σ 和 Φ。调节局部公式间距，引理 4.3 证明的起始段同页。","在定义 4.5 后按作者原句引入 A027，图注回引命题 4.4。引理 4.7 仅加一组 samepage。")
replace("if k=='U012':row['math']+=' 图 9 用两组行列式为 1 的模型。示例的正乘子和旋转环面不限制后文的一般情形。'","if edit:row['math']+=' 图 12 的横截盘避开周期轨道。两张流形的切平面都包含流向，故只需比较两条截痕的切线。轨道的正、负极限决定同宿与异宿。'")
replace("baseline_release='ff02169'","baseline_release='6c32e7e'")
replace("combined_status=v['status'],original_pages=v['baseline_pages'],original_hash=v['baseline_hash']","combined_status=v['combined_status'],original_pages=v['original_pages'],original_hash=v['original_hash']")
start=r.index("  lines+=['## 对照图")
end=r.index(" if row['open_issues']",start)
r=r[:start]+"""  lines+=['## 从横截盘回到流形','图 12 与定义 4.5 同在第 23 页。两行使用相同的横截盘。沿轨道倒向趋近红色不稳定流形的来源，正向趋近蓝色稳定流形的来源。两端极限轨道相同与否，区分同宿与异宿。','在 (b)、(e) 中，切线的斜率是 24/59 和 −4/5。在 (c)、(f) 中，两条抛物线在 q 共切。第 27 页另以 Contreras 与 Oliveira 的结果取得同宿点。定义 4.5 (ii) 只约束相交方式。详见[数值与切线](../../final/geometry.json)及[图 12 单页](../../final/figure-12.pdf)。','图 13、图 14 的 TikZ 和图注未改。引理 4.7 正合性论证仅调整分页。']
 if k=='U012':lines+=['## 前次保留的返回模型','图 9 中的两个模型仍与乘子定义同页，图 10 保留截面上的第一次返回及弱流形。见[坐标和乘子核对](../../final/models.json)及[图 9 单页](../../final/figure-9.pdf)。']
""" +r[end:]
replace('与 ff02169 的','与 6c32e7e 的')
replace("in outu)==5 and sum(x['combined_paragraph_changes'] for x in outu)==52","in outu)==3 and sum(x['combined_paragraph_changes'] for x in outu)==55")
replace("pages.csv')[:17]","pages.csv')[:22]")
r+="""
lit=table(A/'final/literature.csv')
cit=table(F/'citations.csv')
owner={v['source']:k for k,v in us.items()}
for z in lit:
 rec=[x for x in cit if x['key']==z['key']]
 assert len(rec)==int(z['count']) and {q['number'] for q in rec}=={z['number']}
 z['page']=rec[0]['page']
 z['callers']=' | '.join((owner[q['file']]+'@'+q['line']+' '+q['span']).strip() for q in rec)
 z['basis']='沿用此前版本的文献核查范围，按 '+release+' 更新页码和引用位置'
assert len(lit)==40 and len(cit)==68
save(F/'literature.csv',lit)
"""
(N/'register.py').write_text(r)
shutil.copy2(A/'base/revision.txt',N/'before/notation-revision.txt')
