from config import *
us=read('units');aa=read('assets')
hosts=['底空间与切向分布的差异','反演与流的共轭','lem:conjugate-open 的边界论证','lem:closed-graph 前的径向识别','lem:three-times 后的凸包解释','lem:jacobi-transport 的配对恒等式','lem:orientation-lift 证明中的双覆盖推前方图','def:fourier-modes 的双线性转置图','eq:fourier 及 lem:positive-modes 的边界指标','prop:support 证明的测试函数搬运','sec:return-maps、def:weak-manifolds、lem:local-curves','prop:analytic 的横截回返与解析因子','eq:twist-scale 前后','lem:hyperbolic-cycles 的闭角与选根','lem:persistence 的有限时间输运','prop:density 证明末的提升和下降图','sec:current 的链接关系及后续端点论证','同端点两条射线的反证','prop:angular 的参数对计数和切平面上界','lem:unique-minimizer 的竞争者','eq:moments 前的共同极大点','cor:closing-lemma 证明中一阶数据与共轭','sec:quotient 的纤维及半共轭','商流跟踪时刻和末端误差']
for a,h in zip(aa,hosts):
 u=us[int(a['unit'][1:])-1];s=(L/u['actual_file']).read_text()
 a['host']=h
 a['title']=re.search(r'\\(?:sub)?section\{(.*?)(?:\\texorpdfstring|\}\\label|\}\n)',s if s.startswith('\\subsection') else (L/u['index']).read_text())[1]
 a['other_refs']=' '.join(v['id']+'@'+str(n) for v in us for n,line in enumerate((L/v['actual_file']).read_text().splitlines(),1) if a['label'] and ('\\ref{'+a['label']+'}') in line) or '—'
 a['input_at']=next((str(n) for n,line in enumerate(s.splitlines(),1) if a['proposed_file'] and a['actual_file'][:-4] in line),'—')
 a['new_hash']=digest(((L if a['proposed_file'] else W)/a['actual_file']).read_bytes())[:12]
write('assets',aa)
