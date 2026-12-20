from paper import *
from html import escape
import base64
def encode(path,mime):
 return 'data:'+mime+';base64,'+base64.b64encode(path.read_bytes()).decode()
def img(p):return encode(p,'image/png')
src=table(F/'section-comparison.csv')
specs=(N/'viewer-ranges.txt').read_text().strip().splitlines()
assert len(src)==len(specs)==44
rows=[]; idx=[]
head=[]; features={'focus':{1,6,8,11,13,17,21,23,25,28,30,33,35,38,41},'mult':{4,5,7,9,10,11,12,13,15,16,17,18,25,29,30,33,38,40,41},'norm':{2,3,19,20,21,23,25,26,27,30,32,33,34,35,36,37,38},'limit':{1,2,3,6,14,15,16,18,21,22,24,28,30,31,33,35,37,38,39,42,43,44}}
groups=[[1,2,28],[3,28,30],[4,11,33],[5,6,7,8],[9,10,11,12,13],[13,17,29,30],[14,15,16,17,18],[14,35],[19,20,21],[21,22,23,24,25],[25,26,27,35],[28,29,30],[31,35,38],[32,33,36],[34,35,36,37,38],[39,40,41],[42,43,44]]
units={u['id']:u for u in table(N/'units.csv')}
secs=['§1.2','第 5 节','§5.1','§5.2','§5.3','第 6 节','§6.1','§6.2','§7.2']
titles=['引言中的证明概要','两种测度','计数流与交数','Liouville 流与长度','角刚性','投影收敛','标记长度的变分','共形选取与极限','商流与周期拼接']
overview=['用两个定义衔接计数流的逼近和角刚性。','区分闭测地线的拓扑信息与单位切丛上的方向分布。','从原始提升的稳定子出发，检查遍历重数和双覆盖上的计数。','沿弧长累加横截密度，比较不同度量下的交数。','把有序交错线对的计数转为短线段相交概率的下界。','说明要得到角刚性，还需让轨道测度的投影趋于面积元。','对固定类比较不同度量下的极小代表，保留遍历次数。','固定计数流序列，使用同一参数控制有限组面积积分。','用 δ 表示覆盖变换，用 ε 表示周期拼接中的跟踪容差。']
for i,u in enumerate(sorted(keys)):
 head.append(dict(number=u,section=secs[i],name=titles[i],change=overview[i],pages=units[u]['final_pages']))
def bounds(v):
 return [list(map(int,re.split('[:\\-]',k))) for k in v.split(',')]
def exact(d,side,k):
 a=d[k+'_lines'].split('–')
 raw='\n'.join((side/d['source']).read_text().splitlines()[int(a[0])-1:int(a[-1])])
 assert d[k]==raw,(d['unit'],k)
for j,(s,q) in enumerate(zip(src,specs),1):
 name,x,y=q.split()
 name=re.sub(r'^(定义|命题|式|引理|图)',r'\1 ',name).replace('·',' · ').replace('Liouville流','Liouville 流')
 original=s
 shared=x.startswith('=')
 if shared:
  basis=int(x[1:]);original=src[basis-1];x=specs[basis-1].split()[1]
  assert s['unit']==original['unit'] and not s['old']
 exact(original,S,'old');exact(s,R,'new')
 sect=secs[sorted(keys).index(s['unit'])]
 related=[]
 for g in groups:
  if j in g:
   for t in g:
    if t!=j and str(t) not in related:related.append(str(t))
 o=dict(s,id=str(j),name=name,old=original['old'],old_lines=original['old_lines'],shared=shared,old_source=s['source'],new_source=s['source'],section=sect,oldSection=sect,before=bounds(x),after=bounds(y),topics=[k for k,v in features.items() if j in v],related=related,keywords='')
 rows.append(o)
 idx.append(dict(id=j,unit=o['unit'],topic=name,operation=o['action'],old_source=o['source'],old_lines=o['old_lines'],old_page_y_bp=x,shared_source='拆写或另列' if shared else '',new_source=o['source'],new_lines=o['new_lines'],new_page_y_bp=y,reason=o['reason'],before=o['old'],after=o['new']))
save(F/'reading-index.csv',idx)
views={}
for side,d in [('before',B),('after',F)]:
 coords=[a for r in rows for a in r[side]]
 assert all(1<=p<=47 and 62<=lo<hi<730 for p,lo,hi in coords)
 views[side]={str(p):img(d/'pages'/f'page-{p:02}.png') for p in sorted(set(k[0] for k in coords))}
files={'paper':(F/'main.pdf','47 页定稿','manuscript-0da7531.pdf'),'base':(B/'main.pdf','46 页原稿','manuscript-4e4ae68.pdf'),'tex':(F/'source.zip','全部 TeX 源码','source-0da7531.zip'),'report':(F/'report.pdf','中文报告','记号修订与核查.pdf'),'pairs':(F/'reading-index.csv','段落索引','段落索引.csv'),'symbols':(F/'notation.csv','记号对照','新旧记号对照.csv'),'diff':(F/'manuscript.diff','完整差异','manuscript.diff'),'changes':(F/'changes.csv','文件清单','文件清单.csv'),'norm':(F/'normalization.csv','系数核对','系数核对.csv'),'style':(N/'STYLE.md','写作规范','STYLE.md')}
docs={k:encode(p,{'.pdf':'application/pdf','.zip':'application/zip','.csv':'text/csv','.md':'text/markdown','.diff':'text/plain'}[p.suffix]) for k,(p,t,n) in files.items()}
downloads=''.join('<a data-file="'+k+'" download="'+n+'">'+t+' ↓</a>' for k,(p,t,n) in files.items())
changes=table(F/'changes.csv')
diffs=[];lines=re.split('(?=^diff --git )',(F/'manuscript.diff').read_text(),flags=re.M)[1:]
assert len(lines)==len(changes)==12
for a,l in zip(changes,lines):
 assert l.startswith('diff --git a/'+a['file']+' ')
 ss=''.join('<span class="'+({'+':'add','-':'del','@':'note'}.get(m[:1],''))+'">'+(escape(m) or ' ')+'</span>' for m in l.splitlines())
 diffs.append('<details><summary>'+escape(a['change'])+'<span>'+escape(a['file'])+'</span></summary><pre lang="en">'+ss+'</pre></details>')

formats=[
('A_g, dA_g','',25),('c','',4),('γ_c(h)','',32),('L_g(c)','',4),
('c','η_c',11),('C_g, C_h','ℒ_g, ℒ_h',21),('μ_g, μ̄_g','',20),('ν_γ','',33),
('i(α, β)','',7),('i(c, c)','i(η_c, η_c)',30),('i(c, C_g)','i(η_c, ℒ_g)',25),
('i(C_g, C_g)<br>i(C_g, C_h)','i(ℒ_g, ℒ_g)<br>i(ℒ_g, ℒ_h)',27),
('(π/2)i(α, C_g)','(π/2)i(α, ℒ_g)',25),
('Jc = ĉ + τ_*ĉ','Jη_c = η_ĉ + τ_*η_ĉ',17),
('w_n c_n ⇀ C_g','w_n η<sub>c<sub>n</sub></sub> ⇀ ℒ_g',28),
('L<sub>g<sub>t</sub></sub>(C_g)','L<sub>g<sub>t</sub></sub>(ℒ_g)',35),
('w<sub>n(m)</sub> c<sub>n(m)</sub>','w<sub>n(m)</sub> η<sub>c<sub>n(m)</sub></sub>',38),
('Γ, δ','',13),('a, b ∈ Γ','δ_1, δ_2 ∈ Γ',30),('δ','ε',42),('{a, b}, {c, d}','{a, b}, {a′, b′}',8)]
def form(s):
 t=re.sub(r'_(.)',r'<sub>\1</sub>',s)
 t=re.sub('[ALd]',lambda m:'<em>'+m[0]+'</em>',t) if s.startswith(('L','A')) else t
 return t
dictionary=[]
notation=table(F/'notation.csv')
assert len(notation)==len(formats)==21
for j,(r,(old,new,n)) in enumerate(zip(notation,formats),1):
 label,oldtex,newtex,desc=list(r.values())
 if j==1:label='面积与面积元'
 if j==5:label='计数流'
 if j==6:label='Liouville 流'
 if j==11:label='流与标记长度'
 if j==18:label='覆盖群与周期元'
 if j==19:label='两条提升的变换'
 if j==21:label='图 16 的端点'
 if j in (1,9,14,18):
  heading={1:'同一条闭测地线对应的对象',9:'交数和归一化',14:'覆盖与收敛',18:'覆盖变换与局部变量'}[j]
  dictionary.append('<h2>'+heading+'</h2><div class="dhead"><span>对象</span><span>原稿</span><span>定稿</span><span>约定</span><span>定位</span></div>')
 rows[n-1]['keywords']+=' '+' '.join([label,oldtex,newtex,desc,old,new])
 desc={4:'取该类中代表长度的最小值，按遍历次数计。曲线的实际长度仍以曲线为自变量。',7:'前者质量为面积的 2π 倍，后者质量为 1。前者除以 2π 后的质量为面积。',10:'这是一般写法。§5.3 的自交配对取第 n 个类对应的计数流。',11:'式 (5.2) 给出交数等于标记长度的 2/π 倍。',12:'自交等于面积的 2/π 倍。混合配对用带标记交点的线对给出上界。',13:'式 (5.3) 在类的计数流上恢复该类的标记长度。',14:'投影保留全部遍历。J 限制作用群，覆盖对合 τ 在端点测度上的作用由前推给出。',15:'用无序端点对空间上的紧支连续函数测试。',16:'固定 g 和计数流序列，只改变评价它们的长度泛函。',17:'同一子列的轨道测度经径向识别后，才在公共单位切丛上比较。',18:'Γ 是万有覆盖变换群。求和中的 [a] 是左陪集，δ 加支撑点下标表示 Dirac 质量。',19:'§5.3 中右乘 δ⁻¹ 改变满周期代表，共同左乘改变交点的提升。',20:'§7.2 用 ε 表示拼接容差，δ 表示识别横截区间上两个向量的覆盖变换。'}.get(j,desc)
 assert '$' not in desc
 dictionary.append(f'<article><b>{escape(label)}</b><span class="was math">{form(old)}</span><span class="math">{form(new or old)}</span><p>{escape(desc)}</p><button data-go="{n}" aria-label="对照{escape(label)}">对照 →</button></article>')
db=dict(rows=rows,heads=head,views=views,docs=docs,hero=img(N/'checks/reader/fig16.png'))
html=(N/'reader.tpl').read_text()
for name,value in dict(CSS=(N/'reader.css').read_text(),JS=(N/'reader.js').read_text(),DICT=''.join(dictionary),DIFF=''.join(diffs),DOCS=downloads,JSON=json.dumps(db,ensure_ascii=False,separators=(',',':')).replace('<',r'\u003c')).items():
 html=once(html,'@@'+name+'@@',value)
(F/'review.html').write_text(html)
print(len(rows),'pairs,',sum(map(len,views.values())),'page images,',len(files),'embedded documents,',len(html.encode()),'bytes')
dump(N/'checks/reader/content.json',dict(document_sha256={k:h(p) for k,(p,t,n) in files.items()},review_html_sha256=h(F/'review.html'),original_page_count=len(views['before']),revised_page_count=len(views['after'])))

