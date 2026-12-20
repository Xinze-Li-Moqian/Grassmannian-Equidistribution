from paper import *
P=N/'reports'
for f in (W/'notation/reports').glob('*.tex'):
 if f.name!='umath.tex':shutil.copy2(f,P/f.name)
def edit(name,changes):
 p=P/(name+'.tex'); t=p.read_text()
 for a,b in changes:
  assert a in t,(name,a)
  t=t.replace(a,b)
 p.write_text(t)
edit('report',[(r'\usepackage{tikz}',r'\usepackage{graphicx,tikz}'),('符号修订与验收','符号与返回模型图'),('符号修订}', '符号与返回模型图}'),(r'\texttt{ff02169}',r'\texttt{ff02169}\enspace$\longrightarrow$\enspace\texttt{6c32e7e}'),(r'\enspace 05',r'\enspace 06'),(r'\input{p4}',r'''\input{models}
\newpage
\input{p4}''')])
edit('p1',[('符号修订与验收','符号与返回模型图'),('英文论文共 42 页。四个主定理逐字保留，原有 127 个语义标签、编号和链接目标名全部保留。','英文论文共 43 页。原有 127 个语义标签全部保留。新增图 9 后，原图 9 至 19 依次顺延，定理和公式编号不变。'),('本轮按映射所作用的对象核对全文。','以符号修订前的稿件为原稿，按映射所作用的对象核对全文。'),('第 38 页，图 18','第 38、39 页，图 19'),('第 7、16、34 页','第 7、16、35 页'),('第 30 页，端点对','第 31 页，端点对'),('第 39 至 41 页','第 40 至 41 页'),('第 7、31、36 页','第 7、32、36 页'),('第 2 至 4 页对照原文和修订段落，第 5 页列出各单元的状态、验收证据及需作者判断的引文问题。','第 2、3、5 页对照原文和定稿，第 4 页核对新增图 9，第 6 页列出各单元的状态和引文疑点。')])
edit('p4',[('第 30 页，第 5.1 节','第 31 页，第 5.1 节'),('第 38 页，定理 1.2 的证明与图 18','第 38–39 页，定理 1.2 的证明与图 19'),('图 18 左图','图 19 左图'),('第 39 页，第 7.2 节与图 19','第 40 页，第 7.2 节与图 20'),('文献编号与定稿一致。','原稿和定稿各自沿用当时的图号。')])
edit('p5',[('25 个单元全部核完。','以下状态相对符号修订前的 8296035。'),('截面面积和乘子','截面面积与图 9'),('22--25','22--26'),('29--30','29--31'),('31--32','31--33'),('32--34','33--35'),('§6.3 & 38 &','§6.3 & 38--39 &'),('图 18 的点微分','图 19 的点微分'),('§7.2 & 39--41','§7.2 & 40--41'),('ff02169','6c32e7e'),('58 份 TeX','59 份 TeX'),('42 页渲染、212 个命名目标和 349 个链接区域','43 页渲染、214 个命名目标和 350 个链接区域'),('219 处内部引用','220 处内部引用'),('保留 19 幅编号图和 3 个原有图式，新增 1 个无编号图式。','保留原有 19 幅图和 3 个图式，新增接触形式图式和返回模型图。'),('第 18、30、34、40 页','第 18、31、34、40 页'),('建议先读接触形式的推导、对合的两个表示和缩放测度的弱极限。','建议先读接触形式与图 9、对合的两个表示及缩放测度的弱极限。')])
s=(W/'notation/paragraphs.py').read_text()
Path('blocks.py').write_text("from paper import *\nR=F/'source'\n"+s[s.index('def blocks('):s.index('def pair(')])
s=(W/'notation/snippets.py').read_text().replace("from paragraphs import *","from blocks import *\nS=N/'before/source'").replace("loc=labels(F)","loc=labels(F)\nloc_before=labels(B)").replace("loc[m[2]]['number']","(loc_before if d==S else loc)[m[2]]['number']")
Path('snippets.py').write_text(s)
exec(compile(s,'snippets.py','exec'))
assert table(F/'excerpts.csv')==table(W/'notation/final/excerpts.csv')
assert 'Figure~19(b)' in (P/'closing-new.tex').read_text()
assert 'Figure~20' in (P/'quotient-new.tex').read_text()
