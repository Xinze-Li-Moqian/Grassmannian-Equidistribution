"""Generate versioned paper records. All paths below are relative to this release."""
from notes import *
pub,tree,previous=(F/'source-commit.txt').read_text().splitlines()
parent=(B/'revision.txt').read_text().splitlines()[0]
pr=pub[:7];br=parent[:7]
current=json.loads((F/'published.json').read_text())
assert current['fresh_clone_commit']==pub
item_to_unit={q['source']:k for k,q in us.items()}
lab={r['label']:r for r in table(F/'labels.csv')}
new_hash=tex(R)
old_hash=tex(S)
pages={q:us[q]['final_pages'] for q in list(us)[:9]}
pages.update(zip([f'U{i:03d}' for i in range(10,26)],'16 16–18 18–21 21–23 23–29 29–33 33 33–34 34–36 36–38 39 39–40 40–42 42 43 43–45'.split()))
def range_of(s):
 a=list(map(int,s.split('–')))
 return range(a[0],a[-1]+1)
figure_notes={
 'A011':'图 10 仍在定义 4.2 后。切线、局部曲线和回返的不稳定弧分别表示，(c) 限正稳定乘子。',
 'A012':'保留大型同宿图。先构造 qₙ 和解析因子 B 再放图 11，开圆点表明除 yᵐ 的位置。图注不变。',
 'A013':'固定度量下的截断模型。图 13(a,b) 区分恒角旋转和非线性扭转，(c) 对应式 (4.2) 的 q 步重标度。',
 'A014':'图 14(a) 辅助说明零均值，(b) 为正扭转的向上穿越。负扭转取向下穿越，图注保留对应说明。',
 'A015':'图 15 采用作者的三联 TikZ 及英文图注。新增原轨道与延续轨道、固定盘 Σ 及不动点放大图。保留有限时间输运与 D 上交点，顺次改标 (b)、(c)。',
 'A016':'命题 4.11 的下降图。度量先在底面逼近再拉回，刚性从定向双覆盖经引理 3.5 回到底面。',
 'A025':'保留无编号图式。在固定 z=(x,v) 后写度量对偶及投影微分的对偶，随后给自然配对的求值式。',
 'A026':'图 9 仍紧随乘子定义。空心点 v 属于截面的切空间，实心点表示 Av。新增图注限定，环面属于纯旋转模型，单凭椭圆性不能推出不变环面的叶分解。',
 'A027':'图 12 紧随定义 4.5。左右区分轨道归属和盘上截痕，(a)、(d) 为局部分离，(c)、(f) 被排除，(e) 为命题 4.4 所需的相交。'}
displays={'A007':12,'A008':12,'A025':19,'A016':32}
ordered={}
decisions=[]
for a,r in assets.items():
 q=dict(r)
 file=r['source'];candidate=r['status']=='candidate'
 q.update(release=pr,baseline_source=file,baseline_hash=r['sha256'],baseline_page=r['final_page'],baseline_number=r['number'],baseline_decision=r['decision'])
 if candidate:
  assert file not in new_hash and h(N/file)==r['sha256']
  q.update(evidence='section-4/CANDIDATES.md')
  assert (N/r['preview_pdf']).exists() and (N/r['preview_tex']).exists()
 else:
  who=q['unit']
  assert q['sha256']==old_hash[file]
  host=us[who]['source']
  path=file[:-4]
  source=(R/host).read_text()
  matches=[i for i,s in enumerate(source.splitlines(),1) if '\\input{'+path+'}' in s]
  assert len(matches)==1
  if q['kind']=='display':
   assert not q['label'] and not q['number']
   page=str(displays[a]);refs='—'
  else:
   ob=lab[q['label']];page=ob['page'];refs=ob['callers']
   assert ob['number']==q['number'] and refs
  assert int(page) in range_of(pages[who])
  sha0=new_hash[file]
  q.update(status='checked' if a=='A015' else 'unchanged-checked',actual_file=file,
   snapshot_hash=sha0[:12],new_hash=sha0[:12],sha256=sha0,final_page=page,other_refs=refs,
   input_at=str(matches[0]),host_file=host,evidence=f'section-4/units/{who}/review.md · section-4/final/main.pdf p.{page}',decision=figure_notes.get(a,q['decision']))
  assert (q['status']=='checked')==(q['baseline_hash']!=q['sha256'])
  if a=='A015':q.update(host='lem:persistence 的定点、有限时间输运与横截相交',subject='周期轨道与横截同宿交点在度量扰动下的延续')
  if a=='A012':q.update(host='prop:analytic 中先给解析因子、再证明其在回返弧上消失')
  if a=='A014':q.update(host='lem:hyperbolic-cycles 的零均值与穿越符号')
  if who in keys:
   block=source.split('\\input{'+path+'}',1)[0]
   one=re.findall(r'\\subsubsection\{.*?\}\s*\\label\{([^}]+)\}',block)
   q['location']=lab[one[-1]]['number'] if one else us[who]['location']
 ordered[a]=q
save(N/'assets.csv',list(ordered.values()))
summaries=[
 ('在定理 1.3 中，唯一性怎样推出对所有均布序列的结论？','由 §2 确定弱聚点所在的集合。先证充分判据，再在任意开集实现它并证明泛性。','把唯一性移至节首，保留 KKW、Han 背景及速度反演条件，分开两段论证。','底面均布保证每个聚点的投影。概率空间紧性加上唯一聚点控制全部平均。没有预设遍历性。','以路线段说明顺序，尚未引入要画的截面或算子。'),
 ('支撑信息为何不够，正频分布何以能在共轭点区域逐点求值？','从正频约化得到 u，在 K_g 上证实解析性。','前移 u=(F−1)/2 与零模约化。解释傅里叶变换、三时刻选取、角向非驻相和解析估计。','方向选时与 k 无关。只对角度分部积分，光滑截断取 L 阶 Taylor 数据。取 L=n+4 补偿求和损失及二维积分。','沿用 §3 三时刻与余切搬运图。此处关键是相位导数的统一下界，直接陈列。'),
 ('保面积和局部稳定性分别能告诉我们什么？','引出横截同宿，准备解析直化和 C¹ 连续延续。','由 xy 反例引入额外回返。分开保面积在谱分类及长时间位移中的作用，明确弱流形与局部截痕。','变时项沿流向，作用在 α 上给正的 dτ。先在 U 上拉回面积形式，固定点处再读行列式。稳定和不稳定时间方向相反。','度量对偶图、图 9 和图 10 依次说明映射方向、线性模型、切线与回返分支。'),
 ('一个横截回返怎样决定全束上的分布？','命题 4.4 在闭连通定向曲面上给出充分判据。','合并重复的流盒论证。按弱流形、局部解析因子、单侧频谱传播三步重排。','Wˢ 和 Wᵘ 都在开且流不变的 K_g 中。只在 y 非零处除法。解析性到局部为止，有限平移的最低频率排除抵消。','保留图 11，在 qₙ 与 B 都出现之后展示。'),
 ('怎样在任意给定非空开集中得到 K_g 内的双曲轨道？','得到光滑 KS 度量 g₀ 和所需整条双曲周期轨道。','展开实根与非实根、有理与无理角的分类和三次扭转。重排引理 4.7 的 C¹ 估计、恰当性和迹判据。新增 §4.4.4。','KS(i) 限制全部迭代。非零扭转另由定理 4.6。闭合取双侧符号，先全程控条带，再由商空间处理实际流的最小周期。','图 12 对照两个来源和三个局部形态。图 13 为截断模型，图 14 为完整迭代的符号选择。'),
 ('怎样把光滑构型变成解析度量的刚性，再由稠密得到泛性？','定向覆盖上应用判据并下降，得到命题 4.11 与定理 1.3。','同宿点直接在所需曲面上取得。引理 4.9 分列两个局部方程。缩短命题 4.11，新增 §4.5.5。','覆盖提升最小周期 T 或 2T。有限时间输运，Jacobi 严格负号延续。仅在底面逼近。固定阈值后由紧性、闭图和弱连续性得相对闭坏集。','图 15 与引理 4.9 的两次延续和有限时间输运逐项对照。保留命题 4.11 的无编号下降图。')]


stats={q['id']:q for q in table(N/'records/unit-status.csv')}
assert list(stats)==keys and all(r['status']=='checked' for r in stats.values())
source_notes=[];revised=[];unit_list=[]
def row_normal(q):
 return dict(unit=q['unit'],old_paragraph=q['old_paragraph'],old_source=q['source'],old_lines=q['old_lines'],new_paragraph=q['new_paragraph'],new_source=q['source'],new_lines=q['new_lines'],comparison='相同' if q['old']==q['new'] else '有变动',judgment=q['action'],reason=q['reason'],old_text=q['old'],new_text=q['new'],prior_review='cbf6b03',part=q['part'])
for uid,ur in us.items():
 u=dict(ur)
 file=u['source']
 earlier,now=(S/file).read_text(),(R/file).read_text()
 d=N/'units'/uid;d.mkdir(exist_ok=True,parents=True)
 matches=[a for a in ordered if ordered[a]['unit']==uid and ordered[a]['status']!='candidate']
 matches.sort(key=lambda a:int(ordered[a]['input_at']))
 owner_numbers=[a+'@'+ordered[a]['final_page'] for a in matches]
 start=int(u['start'])
 assert old_hash[file]==u['verified_hash'] and start==1 and int(u['end'])==len(earlier.splitlines()),uid
 assert int(lab[u['anchor']]['page']) in range_of(pages[uid]),uid
 checked=uid in keys
 assert checked==(old_hash[file]!=new_hash[file])
 if checked:
  item=int(uid[1:])
  groups=readmap(item,R)
  revised+=groups
  u['task'],u['result'],u['change_summary'],u['math'],visual=summaries[item-10]
  assert h(N/stats[uid]['run']/'source'/file)==new_hash[file]
  save(d/'paragraphs.csv',groups)
 else:
  assert blocks(R/file)==blocks(S/file)
  groups=[dict(unit=uid,part=j,source=file,old_paragraph=str(j),new_paragraph=str(j),old_lines=span(lo,hi),new_lines=span(lo,hi),action='保留',reason='已核对照版本与定稿，段落和源码一致。',old=b,new=b) for j,(lo,hi,b) in enumerate(blocks(R/file)[1:],1)]
  save(d/'paragraphs.csv',groups)
  u['change_summary']='保留原文，复核引用、符号和全文重排后的版面。'
  u['math']=u['math'].replace('此次复开只调整标签与分页。','')
  visual='保留原图、图注与引用。' if matches else '无需新增图件。'
 source_notes += [row_normal(t) for t in groups]
 subcount=now.count(r'\subsubsection{')
 nc=sum(g['old']!=g['new'] for g in groups)
 u.update(status='checked' if checked else 'unchanged-checked',end=len(now.splitlines()),
  baseline_start=ur['start'],baseline_end=ur['end'],baseline_source=file,baseline_span=ur['start']+'-'+ur['end'],baseline_hash=old_hash[file],
  baseline_pages=ur['final_pages'],final_pages=pages[uid],verified_hash=new_hash[file],snapshot_hash=new_hash[file][:12],
  subsubsections=subcount,figure_pages=' '.join(owner_numbers),in_paper_assets=' '.join(matches),figures=' '.join(matches),
  evidence=f'section-4/units/{uid}/review.md',paragraphs=f'section-4/units/{uid}/paragraphs.csv',
  paragraph_count=len(blocks(R/file))-1,paragraph_changes=nc,release=pr,baseline_release=br,
  final_evidence='section-4/final/main.pdf · section-4/final/labels.csv · section-4/final/pages.csv · section-4/final/published.json',
  combined_status='checked' if checked else ur['combined_status'],
  combined_paragraph_changes=int(ur['combined_paragraph_changes'])+nc,
  comparison_groups=len(groups),layout_review=visual)
 assert set(u['statement_labels'].split())=={r['label'] for r in table(F/'statements.csv') if r['unit']==uid},(uid,u['statement_labels'],[r['label'] for r in table(F/'statements.csv') if r['unit']==uid])
 if u['statement_labels']:
  for label in u['statement_labels'].split(): assert lab[label]['owner']==uid
 if checked:
  assert all(q['unit']==uid for q in groups)
 u['open_issues']=u['open_issues'].replace('见 ISSUES.md','见 section-4/ISSUES.md')
 unit_list.append(u)
 report=[f"# {uid}　{u['title']}",'',f"{br} 第 {u['baseline_pages']} 页 → {pr} 第 {u['final_pages']} 页 · {u['status']}",'',
  f"[原文](../../base/source/{file}) · [定稿](../../final/source/{file}) · [校样](../../final/main.pdf#page={min(range_of(pages[uid]))}) · [逐段对照](paragraphs.csv)",'',
  f"## {u['task']}",'',u['result'],'',u['change_summary'],'',u['math'],'',visual,'']
 for a in matches:
  m=ordered[a];num='图 '+m['number'] if m['number'] else '图式'
  report.extend([f"- [{a}  {num}](../../final/source/{m['source']})　第 {m['final_page']} 页。{m['decision']}"])
 if u['candidate_assets']:report.extend(['',f"[另存候选图 {u['candidate_assets']}](../../CANDIDATES.md)，未采用。"])
 if checked:
  run=stats[uid]['run'];r=json.loads((N/run/'result.json').read_text())
  report.extend(['',f"[单元编译记录]({Path(run).name}/result.json) · [数学依据](../../MATH.md) · [整体验收](../../REPORT.md)",''])
  if r['alerts']:report.extend(['此中间版本在后续尚未编辑的页面有垂直疏松。合稿收束后重新验收，最终日志无此类提示。',''])
  report.extend(['## 段落处理','','|基线行|定稿行|操作|复核依据|','|---|---|---|---|'])
  for g in groups:report.append('|'+ '|'.join(str(g[k]).replace('|','&#124;') or '—' for k in ('old_lines','new_lines','action','reason'))+'|')
 if u['open_issues']:report.extend(['','[范围与疑点](../../ISSUES.md)　'+u['open_issues']])
 report.extend(['',f"当前源码 SHA-256 为 \x60{new_hash[file]}\x60。没有增加作者审阅标记。"])
 (d/'review.md').write_text('\n'.join(report)+'\n')
save(N/'units.csv',unit_list)
save(F/'paragraphs.csv',source_notes)
save(F/'section-comparison.csv',revised)
print('units',len(unit_list),'blocks',sum(u['paragraph_count'] for u in unit_list),'pairs',len(source_notes),len(revised),Counter(e['action'] for e in revised))
print('asset counts',Counter(e['status'] for e in ordered.values()),'numbered',sum(bool(a['number'])for a in ordered.values()))
citations=table(F/'citations.csv')
lit=table(A/'final/literature.csv')
for row in lit:
 k=row['key']
 vals=[z for z in citations if z['key']==k]
 assert vals and {z['number']for z in vals}=={row['number']}
 row['page']=vals[0]['page'];row['count']=len(vals)
 row['callers']=' · '.join((item_to_unit.get(z['file'],z['file'])+'@'+z['line']+' '+z['span']).strip() for z in vals)
 row['basis']=('本轮重新核对与第四节相关的引用位置，详见 SOURCES.md' if k in {'AbbondandoloMajer','Contreras','CO','Han','KKW','LiStaffa','LiuLiu','Whitney'} else '本轮复读 §7.2 既有疑点所涉片段，详见 ISSUES.md' if k in {'GR','Mamani'} else '保留上版的核查范围')+'。按 '+pr+' 更新页码和调用位置。'
assert len(lit)==40 and sum(r['count']for r in lit)==67
save(F/'literature.csv',lit)


review_by_page={
16:'支撑证明收束，节首目标与定理 1.3 的两个量词，第 4.1 节承上。',
17:'正频构造、引理 4.1 及流盒。三个时刻按方向选取，截断估计不越界。',
18:'归一化相位、解析逆与阶乘界，§4.2 的 xy 例子和返回定义。',
19:'度量对偶图及求值式，变时求导、行列式、乘子定义和图 9 的旋转模型限制。',
20:'稳定与不稳定子空间、定义 4.2、图 10 的截痕与回返，引理 4.3 陈述。',
21:'c₀ 显式逆、流饱和与时间方向。命题 4.4 陈述和两张流形上的常值性。',
22:'解析直化与不同的 qₙ，先定义 B 后排图 11。图中零点沿回返弧趋近稳定横轴。',
23:'横截切线、先除后极限、一元恒等定理、平移乘积最低项，过渡到寻找双曲轨道。',
24:'定义 4.5 两个条件与图 12 相邻。横截与存在分开。分类 I 包括负乘子。',
25:'分类 II(a) 与 II(b) 同页，定理 4.6、式 (4.1)、三次扭转及有理逼近。',
26:'共振圆切向退化，式 (4.2) 和图 13。引理 4.7 陈述、一步提升与余项。',
27:'矩阵积、式 (4.3)、角向闭合及 δ 的定义。圆盘上取原函数后沿图形积分。',
28:'图 14 直接接零均值公式。行列式和迹、整周期控制、§4.4.4 选取与流方向。',
29:'流向的商空间和最小周期。两支汇合。§4.5 的顺序、引理 4.8 及定向双覆盖。',
30:'在提升轨道上取同宿点。引理 4.9 及完整证明同页，两个固定横截面、负号与有限时间。核对命中时刻公式的句中逗号。',
31:'图 15 在引理 4.9 后、§4.5.3 前。三组标记、箭头和图注无裁切。解析逼近起始。',
32:'正定性、命题 4.11 和下降图。§4.5.5 的阈值与闭图论证。交集式完整居中。',
33:'页首四行结束定理 1.3，后接第 5 节开篇。引理 5.1 与定义 5.2 的首段。',
34:'定义 5.2 续，图 16 的理想端点及非定向情形的对合记号。§5.2 起始。',
35:'双曲线邻域、平行射线反证、积分估计及基本域的质量界。',
36:'式 (5.1)–(5.5) 的系数、长度界与命题 5.4 及证明开端。',
37:'图 17 两条短线与有序参数区间。截面交数和极限式 (5.6)。',
38:'径向辨认、重标度极限、式 (5.7) 与角模态消去。第 5 节结束。',
39:'第 6 节和 §6.1。引理 6.1 的两个代表元与图 18，扰动标签清楚。',
40:'覆盖距离、式 (6.1) 与 §6.2 选取命题的共形变分。页底对数式完整。',
41:'式 (6.2) 和图 19 的同一参数，弱极限与 Baire 论证，定理 1.4 证明起始。',
42:'定理 1.4 收束和 §6.3 两个证明。图 20 映射方向与拉回关系。初稿垂直疏松已消除。',
43:'第 7 节标题与 §7.1。推论 7.1、固定度量示例及 §7.2 商流的设定。',
44:'图 21 商流与纤维。拼接引用 [15] 和 [29] 并列，版本问题见 ISSUES.md。',
45:'轨道拼接极限与非定向情形收束。书目 [1]–[17] 的外链标注完整。',
46:'书目 [18]–[40] 的 DOI 与 arXiv 链接，无截断或孤立页。'}
previous_pages=table(A/'final/pages.csv')
p_metrics=table(F/'page-metrics.csv')
pc=[]
for i,(f,rm,st) in enumerate(zip(p_metrics,table(F/'remote-compare.csv'),table(F/'stock-compare.csv')),1):
 assert f['sha256']==rm['delivered']==rm['independent']==st['delivered']==st['independent']==h(F/'pages'/f'page-{i:02}.png')
 assert str(i)==rm['page']==st['page']==f['page']
 u=' '.join([k for k,s in pages.items() if i in range_of(s)])
 a=' '.join([k for k,v in ordered.items() if v['final_page']==str(i)])
 if i<=15:
  q=previous_pages[i-1]
  assert u==q['units'] and a==q['assets']
  if i!=1:assert f['sha256']==q['rendered']
  review=q['review']
 else:review=review_by_page[i]
 pc.append(dict(page=i,units=u,assets=a,review=review,rendered=f['sha256'],remote_match=True,stock_match=True))
assert len(pc)==46
save(F/'pages.csv',pc)
for q in [u for u in unit_list if u['id'] in keys]:
 print(q['id'],q['paragraph_count'],q['paragraph_changes'],q['comparison_groups'],q['final_pages'],q['figure_pages'])

