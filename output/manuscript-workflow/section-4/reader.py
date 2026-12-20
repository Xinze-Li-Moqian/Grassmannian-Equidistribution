from paper import *
import base64
from pypdf import PdfReader
data=json.loads((N/'checks/ranges.json').read_text())
def enc(path,mime):
 return 'data:'+mime+';base64,'+base64.b64encode(path.read_bytes()).decode()
def png(path):return enc(path,'image/png')
def pdf(path):return enc(path,'application/pdf')
names=[
 '从唯一性推出均布|充分判据的证明路线|在任一非空开集中构造',
 '支撑包含给出的信息|正频和与零模|为什么要先求正则性|引理 4.1 的估计目标|流盒中的两个横向变量|相位与角导数|按方向选取时刻|仅控制有限阶的截断|归一化相位与解析逆|阶乘界和 Fourier 反演',
 '双曲轨道与同宿点|局部解析不变量 xy|截面、返回时间和返回映射|度量对偶与截面面积形式|链式法则及乘子的定义|图 9 · 两个线性模型|双曲分裂和渐近轨道|定义 4.2 · 弱流形|局部支与回返弧|图 10 · 双曲返回|解析性与连续依赖的用途|引理 4.3 · 趋零序列的线性逆|解析图像与逆返回|由局部曲线得到弱流形',
 '刚性判据|一个同宿轨道的多次回返|命题 4.4 · 解析代表|两张弱流形上的常数|将目标缩到横截盘|同时直化两条局部曲线|得到趋于 p 的不同点|提取横向最低次项|图 11 · 回返与解析因子|由切平面得到不同切线|沿弧除法与恒等定理|在分布意义下旋转测试|有限平移与最低频率|可达性和零模|判据的全部假设',
 '寻找双曲周期轨道|从周期性到双曲性|为什么要取两个剩余集|定义 4.5 与图 12|相交存在与横截性|实乘子、有理和无理椭圆型|定理 4.6 · 泛型扭转|Birkhoff 正规形|给定映射的三次项|截断共振圆及其退化性|式 (4.2) 的 q 步角增量|图 13 · 固定尺度的环带|角向闭合与径向位移|引理 4.7 · 一次返回的余项|全部中间点留在条带内|导数矩阵与迭代误差|角向闭合的唯一解|圆盘恰当性与位移的零均值|图 14 · 穿越方向|简单零点与迹的符号|整个周期落入给定邻域|§4.4.4 · 在开集中选取度量|保留双曲轨道或选取截面|流向商空间与周期倍次|两种情形的汇合',
 '同宿交点与解析逼近|还要取得的两项性质|定向双覆盖|同宿存在与 KS(ii)|同宿轨道的两端|引理 4.8 · 提升 KS 条件|在选定提升上取得同宿点|两个方程在不同的盘上|引理 4.9 · 度量与返回映射|在 Σ 上延续不动点|图 15 · 两次延续与输运|在 D 上延续横截交点|解析逼近|逼近度量需要保留什么|引理 4.10 · 解析系数逼近|刚性度量的稠密性|命题 4.11 · 前移选轨论证|先在底面进行解析逼近|唯一性降回底面|§4.5.5 · 泛性与定理 1.3']
titles=[q for g in names for q in g.split('|')]
assert len(data)==len(titles)==87
unitnames=['节首','§4.1','§4.2','§4.3','§4.4','§4.5']
sections=['目标与路线','正频分布的解析性','返回映射与双曲轨道','横截同宿与局部刚性','寻找双曲周期轨道','同宿点、逼近与泛性']
# TeX attributes the last part of a file to the parent input in some paragraphs.
# Coordinates below are measured against the actual Poppler bounding boxes.
adjust={
 '10-1':dict(before=[[16,330,433]]),
 '10-3':dict(after=[[16,584,660]]),
 '11-1':dict(before=[[16,442,506]]),
 '12-14':dict(before=[[20,410,486]],after=[[21,410,484]]),
 '13-3':dict(before=[[20,511,671],[20,698,724]]),
 '13-15':dict(after=[[23,525,574]]),
 '14-25':dict(after=[[29,126,176]]),
 '15-20':dict(before=[[29,666,723],[30,73,138]],after=[[32,513,723],[33,74,125]])}
focus=['10-1','11-2','12-4','13-11','14-6','14-9','14-16','14-18','14-20','14-24','15-7','15-10','15-11','15-12','15-20']
units={u['id']:u for u in table(N/'units.csv')}
head=[dict(section=unitnames[i],name=sections[i],number=uid,topic=units[uid]['title'],goal=units[uid]['task'],pages=units[uid]['final_pages'],old=units[uid]['baseline_pages'],product=units[uid]['result'],change=units[uid]['change_summary']) for i,uid in enumerate(keys)]
idx=[]
def printloc(g):return ' · '.join(f'{i} ({u:.1f}–{w:.1f})' for i,u,w in g)
for j,d in enumerate(data):
 d['name']=titles[j];d['focus']=d['id'] in focus
 d['section']=unitnames[keys.index(d['unit'])]
 for k,v in adjust.get(d['id'],{}).items():d[k]=v
 d['oldSection']=unitnames[list(paths.values()).index(d['old_source'])]
 d['reason']=d['reason'].replace('U013 的证明首段','命题 4.4 的证明首段').replace('原 U015 第 21 块','原命题 4.11 开头').replace('U014 第 32–36 块','§4.4.4').replace('仍按','仍按')
 d['reason']=re.sub(r'原 U015 第 2[2-4] 块。','原在命题 4.11 中。',d['reason'])
 d['reason']=d['reason'].replace('K_g','𝒦_g')
 assert bool(d['before'])==bool(d['old']) and d['after']
 assert (d['action'] in ('保留','图位'))==(d['old']==d['new'])
 for group in (d['before'],d['after']):
  assert all(16<=p<=33 and 55<lo<hi<730 for p,lo,hi in group)
 idx.append(dict(id=d['id'],unit=d['unit'],topic=d['name'],operation=d['action'],old_source=d['old_source'] if d['old'] else '',old_lines=d['old_lines'],old_page_y_bp=printloc(d['before']),new_source=d['source'],new_lines=d['new_lines'],new_page_y_bp=printloc(d['after']),reason=d['reason'],before=d['old'],after=d['new']))
save(F/'reading-index.csv',idx)
views={k:{str(i):png((B if k=='before' else F)/'pages'/f'page-{i:02d}.png') for i in range(16,stop+1)} for k,stop in [('before',30),('after',33)]}
figs={x['number']:x for x in table(N/'assets.csv') if x['number']}
figgroups=['12-6','12-10','13-9','14-4','14-12','14-19','15-11']
figtitles=['双曲与椭圆的线性模型','稳定曲线与回返弧','横截同宿与局部刚性','Kupka–Smale 条件','截断扭转与伸缩','闭合后如何选取双曲点','周期轨道与横截交点的延续']
art=[dict(n=i,page=figs[str(i)]['final_page'],old=figs[str(i)]['baseline_page'],text=figs[str(i)]['decision'],label=figs[str(i)]['label'],group=figgroups[i-9],name=figtitles[i-9],img=png(F/f'figure-{i}.png'),pdf=pdf(F/f'figure-{i}.pdf')) for i in range(9,16)]
docs={k:pdf(p) for k,p in {'base':B/'main.pdf','paper':F/'main.pdf','report':F/'report.pdf'}.items()}
docs['tex']=enc(F/'source.zip','application/zip')
docs['pairs']=enc(F/'reading-index.csv','text/csv')
docs['symbols']=enc(F/'notation-delta.csv','text/csv')
docs['style']=enc(N/'STYLE.md','text/markdown')
obj=dict(markers=focus,heads=head,rows=data,art=art,views=views,docs=docs,unitnames=unitnames)
tpl=(N/'reader.tpl').read_text()
html=tpl.replace('@@CSS@@',(N/'reader.css').read_text()).replace('@@JS@@',(N/'reader.js').read_text()).replace('@@JSON@@',json.dumps(obj,ensure_ascii=False,separators=(',',':')).replace('<',r'\u003c'))
assert '@@' not in html
(F/'review.html').write_text(html)
print('Standalone reader',len(idx),'pairs',len(art),'figures',sum(len(v) for v in views.values()),'page images',len(html.encode()))

