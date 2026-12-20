from summary import *
from html import escape
from base64 import b64encode
from collections import Counter
import functools
def as_b64(p):return b64encode(p.read_bytes()).decode('ascii')
def srcmsg(src):
 t=escape(src).replace("$x$","<i>x</i>")
 t=t.replace(r"$C^\infty$",'<i>C</i><sup>∞</sup>').replace(r'$sp,sq$','<i>sp, sq</i>').replace('$sp$','<i>sp</i>').replace('$sq$','<i>sq</i>').replace(r'$0\leq p,q\leq1$','<i>0 ≤ p,q ≤ 1</i>')
 t=t.replace(r'$\zeta=pv-qw+O(s)$','<i>ζ = pv − qw + O(s)</i>').replace(r'\[ pv \qquad\text{and}\qquad \zeta+qw+O(s), \]', '<i>pv</i> and <i>ζ + qw + O(s),</i>')
 t=t.replace(r'$Q_n(t_n)\ge Q_n(0)\to0$','<i>Q<sub>n</sub>(t<sub>n</sub>) ≥ Q<sub>n</sub>(0) → 0</i>').replace(r'$0\le-|a|^2$','<i>0 ≤ −|a|²</i>')
 t=t.replace(r'$Q_n(0)\leq Q_n(t_n)$','<i>Q<sub>n</sub>(0) ≤ Q<sub>n</sub>(t<sub>n</sub>)</i>')
 t=t.replace(r'\[ 0\leq\Len{g_a}(C_g)-\int_M e^{a\cdot f}\,\dd\Ar{g}-|a|^2 \leq -|a|^2. \]','<span class="math">0 ≤ L<sub>g<sub>a</sub></sub>(C<sub>g</sub>) − ∫<sub>M</sub> e<sup>a·f</sup> dA<sub>g</sub> − |a|² ≤ −|a|².</span>')
 assert '\\' not in t and '$' not in t,t
 return t
def pagehead(i):
 return '<div class="running"><span>论文修订　/　验收报告</span><span>2026.12.18　 ·　8296035</span></div>' if i!=1 else '<div class="running"><span>英文数学论文　/　定稿复核</span><span>2026.12.18　 ·　8296035</span></div>'
def foot(i):
 return '<footer><span>Xinze Li and Yangyang Li　 ·　 Closing lemma and equidistribution</span><span>0'+str(i)+'　/　03</span></footer>'
def jump(uid):return f'<button class="jump" data-goto="{uid}" aria-label="查看 {uid} 原稿与修订稿">{uid}</button>'
def exlink(ln,t):return f'<a href="{escape(ln,quote=True)}" rel="noopener noreferrer" target="_blank">{t}</a>'
abstract=(B/'main.tex').read_text()
article=(F/'source/main.tex').read_text()
abstractpart=lambda v:re.search(r'\\begin\{abstract\}\n(.*?)\n\\end\{abstract\}',v,re.S)[1]
def tokenise(s):return re.findall(r'\\[A-Za-z]+|\\[^\n]|[A-Za-z]+(?:[-’\'][A-Za-z]+)*|[0-9]+|\s+|.',s)
def compare(a,b):
 left,right=tokenise(a),tokenise(b)
 canon=lambda arr:[' ' if x.isspace() else x for x in arr]
 diff=difflib.SequenceMatcher(a=canon(left),b=canon(right),autojunk=False)
 def tone(t,op):
  return '<mark>'+escape(t)+'</mark>' if t.strip() and op!='equal' else escape(t)
 aa='';bb=''
 for tag,i,j,m,n in diff.get_opcodes():
  aa+=tone(''.join(left[i:j]),tag)
  bb+=tone(''.join(right[m:n]),tag)
 assert aa.replace('<mark>','').replace('</mark>','')==escape(a)
 assert bb.replace('<mark>','').replace('</mark>','')==escape(b)
 return aa,bb
P=read('paragraphs',F)
assert len(P)==274
multiplicity=Counter((r['unit'],p) for r in P for p in r['old_paragraph'].split(','))
origin=abstractpart(abstract)
revised=abstractpart(article)
def bounds(t,x):
 start=t[:t.index(x)].count('\n')+1
 return str(start)+'–'+str(start+x.count('\n'))
P.insert(0,dict(unit='abstract',old_source='main.tex',new_source='main.tex',old_paragraph='1',new_paragraph='1',old_text=origin,new_text=revised,comparison='有差异',judgment='摘要',old_lines=bounds(abstract,origin),new_lines=bounds(article,revised),reason='写明单位初值保持、所有底面均布序列的适用范围、几何相异和单条对称化概率。'))
Uread=[dict(id='abstract',title='Abstract',short='摘要、主结论与量词',place='摘要',task='何时是所有序列，何时选取一列？',result='保留两个开集上的不同结论。',source='main.tex',baseline_source='main.tex',final_pages='1',anchor='')]+U
for u in Uread:
 u['old_page']=next((v['oldpage'] for v in H if v['label']==u['anchor']),None)
 if not u['old_page']:
  u['old_page']=next((x['oldpage'] for x in H if x['owner']==u['id'] and x['oldpage']),'')
 if not u['old_page']:
  titles=[(t['bookmark'],t['title']) for t in read('headings',F) if u['anchor'] in t['labels'].split()]
  if titles:
   l=next(c for c in (W/'stage0/main.toc').read_text().splitlines() if '{'+titles[0][0]+'}%' in c)
   u['old_page']=re.search(r'\}\{([0-9]+)\}\{[^}]+\}%',l)[1]
 if u['id']=='abstract':u['old_page']='1'
 if u['id']!='abstract':
  dest=next(x['bookmark'] for x in read('headings',F) if u['anchor'] in x['labels'].split())
  t=next(c for c in (W/'stage0/main.toc').read_text().splitlines() if '{'+dest+'}%' in c)
  u['old_page']=re.search(r'\}\{([0-9]+)\}\{[^}]+\}%',t)[1]
 assert u['old_page']
 u['review']=(W/'units'/u['id']/'review.md').read_text().split('## 逐段判断及数学核查\n\n')[-1].split('\n\n## 图与版面')[0] if u['id']!='abstract' else (W/'checks/front/review.md').read_text().split('\n\n')[1]
for row in P:
 repeated=any(multiplicity[row['unit'],v]>1 for v in row['old_paragraph'].split(','))
 multi=',' in row['old_paragraph']
 row['mapping']='拆分，原段与其他段共用' if repeated else ('合并多个原段' if multi else '')
 orig,now=row.pop('old_text'),row.pop('new_text')
 if not repeated and not multi and row['comparison']=='有差异':row['left'],row['right']=compare(orig,now)
 else:row['left'],row['right']=escape(orig),escape(now)
 row['plain']=' '.join([row['unit'],orig,now,row['reason'],row['judgment']]).lower()
raw={'units':Uread,'paras':P,'assets':A,'labels':H,'issues':priorities,'bib':read('literature',F)}
for a in A:
 if a['status']=='candidate':a['img']='data:image/png;base64,'+as_b64(W/('checks/previews/'+a['id']+'.png'))
pdfdata={'old':as_b64(W/'stage0/main.pdf'),'new':as_b64(F/'main.pdf')}
report=f"""
<section class="paper first">{pagehead(1)}
<h1>论文修订验收报告</h1>
<p class="name">{full_name.replace("C∞","C<sup>∞</sup>")}</p>
<p class="byline">Xinze Li and Yangyang Li</p>
<p class="lead">25 个单元均通过本轮编辑检查，未留阻塞项。四个主定理的表述保持不变。{exlink(project,'Overleaf')} 已更新至 <code>8296035</code>，从线上回读源码后在空目录重编，41 页逐页一致。</p>
<div class="webonly buttons"><button data-pdf="new" data-page="1" class="primary">读定稿 · 41 页</button><button data-pdf="old" data-page="1">读原稿 · 40 页</button><button data-goto="abstract">对照摘要</button></div>
<p class="focus">修订以原稿 §4 的行文为准。支集证明中补足了复分布的正频投影为何连续。角向刚性证明中分开处理起时矩形与切平面上的差集。变分选取中写明同一参数怎样同时控制多项积分。</p>
<h2>请作者优先核对</h2>
<aside class="alert"><div class="mini">§7.2　/　第 39–40 页　 ·　周期拼接的出处</div>
<p>{exlink(mamani,'Mamani v2 的引理 6.2')} 从近回归推出时间很短，却未给时间加上界。取周期点及其正周期的大倍数，返回距离为零而时间可任意大。引理 6.3 的证明用到它。仅凭此点不能否定定理 6.1。</p>
<p>在本文无焦点情形，{exlink(gr,'Gelfert–Ruggiero 推论 6.4')} 及其{exlink(grdef,'时间约定')} 给出所需的周期拼接。已增列直接出处，保留原引文和证明。建议作者判断是否只留直接出处。四个主定理均不依赖 §7。</p><button data-goto="U025" class="webonly textbutton">对照 §7.2 的原文与定稿 ↗</button></aside>
<div class="prior">"""
for uid,pp,hd,tx in priorities[1:]:
 report+=f'<div><span class="marker">第 {pp} 页</span><div><strong>{hd}</strong>　{tx}</div><button data-goto="{uid}" class="webonly textbutton" aria-label="对照{hd}">对照</button></div>'
report+=f"""</div>
<h2>核查边界</h2>
<p>本轮由定理 1.1–1.4 反查证明，再与基线复读，未发现必须改动主结论、假设或核心证明的缺口。编译和编辑核查不构成形式化证明认证，也未新增作者的人工审读标记。</p>
<p>40 条文献均有正文调用。Anosov、Yau、Flaminio 的相关原页未直接取得。Pugh 依据俄译本及后文，Almgren 核开篇，Pitts 与 Schoen–Simon 核提要或条目及后文。Rifford 底点公式疑有排印误，本文独立给出拉回构造。</p>
{foot(1)}</section>
<section class="paper second">{pagehead(2)}
<h2 class="pagehead">逐单元验收</h2><p class="soft">页码为定稿正文范围，跨页浮动图另按实际落页登记。“通过”表示已完成数学审读、语言和图件检查、主文件编译及相关页复看。<span class="webonly">选择单元号可查看修订前后全文。</span></p>
<table class="unitlist"><thead><tr><th>单元</th><th>章节</th><th>页码</th><th>结果</th><th>核查重点</th></tr></thead><tbody>"""
for u in U:
 report+=f"""<tr><td>{jump(u['id'])}</td><td>{u['where']}</td><td>{u['final_pages']}</td><td class="ok">通过</td><td>{escape(u['short'])}</td></tr>"""
report+=f"""</tbody></table>
<p class="smallnote">摘要和参考文献另行复核。§7 节首仅有标题和原标签，已核对两小节的输入顺序。图 5 和图 6 分别排在第 10、11 页，均在首次引用的下一页。共 19 幅编号图、3 个嵌入图式，均有唯一归属。</p>
{foot(2)}</section>
<section class="paper third">{pagehead(3)}
<h2 class="pagehead">原稿与定稿</h2>
<p class="soft">选取摘要及两段校准样本。以下保留英文原句，重排公式和换行。逐段记录覆盖原稿 258 个正文块和定稿 274 个正文块，另有六处跨节抽样。<span class="webonly">点击标题旁的“全文”可查看原始 TeX。</span></p>
"""
for uid,p,hd,orig,now,why in examples:
 dest='abstract' if p=='1' else uid
 report+=f"""<section class="case"><h3>{hd} <span>第 {p} 页</span> <button data-goto="{dest}" class="webonly textbutton">全文 ↗</button></h3><div class="pair"><div><b>原稿</b><div lang="en">{srcmsg(orig)}</div></div><div><b>定稿</b><div lang="en">{srcmsg(now)}</div></div></div><p>{why}</p></section>"""
report+=f"""<h2>编号、图件与版面</h2>
<p>纯迁移版 40 页与原稿图像和文字相同。114 个原标签全部保留，增补 13 个。原交数约定单列为定义 5.2，原引理 5.2、命题 5.3 顺延为 5.3、5.4。26 个编号公式除空白与定位标签外均相同。原有宏、书目、绿色来源说明和唯一人工审读标志保留。</p>
<p>两件候选图均未入稿。A018 建议只把扇形反证的几何部分并入图 14。A024 建议重画，表示最后一个跟踪区间可能跨过周期终点。两份替代图均有本地预览。<button class="webonly textbutton" data-goto="figures">查看预览 ↗</button></p>
<p>57 份 TeX 在交付版、回读版和本地正式源码中完全一致。终版日志无警告，39 项书签、211 个命名目标和 348 个链接区域通过核查。组合数学符号的复制顺序仍依赖阅读器，精确引用请用源码。GitHub 主仓库未暂存、提交或推送。</p>
{foot(3)}</section>"""
if __name__=='__main__':
 style=(W/'reader.css').read_text()
 ui=(W/'reader.tpl').read_text()
 js=(W/'reader.js').read_text()
 safe=lambda data:json.dumps(data,ensure_ascii=False,separators=(',',':')).replace('<',r'\u003c').replace('>',r'\u003e').replace('&',r'\u0026')
 out=ui.replace('_CSS_',style).replace('_REPORT_',report).replace('_JS_',js).replace('_DATA_',safe(raw)).replace('_PDF_',safe(pdfdata))
 assert all(v not in out for v in ('_CSS_','_JS_','_DATA_','_REPORT_','_PDF_','/Users/','/private/tmp/'))
 (F/'review.html').write_text(out)
 print('reader bytes',(F/'review.html').stat().st_size)

