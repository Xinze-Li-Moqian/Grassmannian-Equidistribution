from pathlib import Path as P
import re,zipfile,hashlib
here=P.cwd()
src=P('../../overleaf')
def get(d):
 s=P('checks/'+d+'/main.aux').read_text()
 labels=re.findall(r'\\newlabel\{([^}]+)\}\{\{([^}]+)\}\{([^}]+)\}',s)
 assert len(labels)==len({k for k,n,p in labels})
 return {k:(n,p) for k,n,p in labels}
a,b,u=map(get,['base','exposition','unpacked'])
assert b==u
print(len(a),len(b),'lost',set(a)-set(b),'new',set(b)-set(a))
assert set(a)<=set(b)
def sources(path):
 with zipfile.ZipFile(path) as z:
  return {i:z.read(i) for i in z.namelist() if i.endswith('.tex')}
s,t=map(sources,['baseline/source.zip','source.zip'])
assert all((src/k).read_bytes()==v for k,v in t.items())
assert set(t)=={str(k.relative_to(src)) for k in src.rglob('*.tex')}
print('Source count',len(t),'figures',len([k for k in t if k.startswith('figures/')]))
print('Changes', [k for k in t if s.get(k)!=t[k]])
assert all(t[k]==v for k,v in s.items() if k.startswith('figures/'))
def statements(d):
 return re.findall(r'\\begin\{theorem\}.*?\\end\{theorem\}',d['sections/01-introduction.tex'].decode(),re.S)
assert len(statements(s))==4 and statements(s)==statements(t)
def persist(d):
 return re.search(r'\\begin\{lemma\}\[Persistence.*?\\end\{proof\}',d['sections/preliminaries/returns.tex'].decode(),re.S)[0]
assert persist(s)==persist(t)
print('All theorem statements, persistence and figures unchanged')
L=['# 编号对照','', '页码按两份完整论文的印刷页码。旧稿为本轮开始时的本地工作稿。表内「—」表示原来没有独立编号。','', '## 章节与内容迁移','','| 旧稿 | 新稿 | 内容 |','|---|---|---|','| §2.1 | §2.1 | 度量、共形商、Baire 性质与指定共形类 |','| §2.3 开头、§2.1 后半 | §2.2 | 先建立流和 Jacobi 方程，再处理共轭区域及度量分解 |','| §2.2 | §2.3 | 概率测度、弱收敛和前推 |','| §2.3 开头、§2.4 | §2.4 | 周期和射线丛置于轨道测度及变度量极限之前 |','| §2.3.1–2.3.2 | §2.5.1–2.5.3 | 回返映射、线性化、双曲与椭圆 |','| §2.3.3–2.3.4 | §2.5.4–2.5.7 | 非退化、孤立、持续存在和法向平行移动 |','| §2.5 | §2.6.1–2.6.4 | 循环与填充、扫掠、极小极大值和三条外部定理 |','', '§1、§§3–8 和附录的章节编号不变。下表按新版顺序列出全部一级章节、第二节各小节和编号对象。']
def block(title):
 L.extend(['','## '+title,'','| 对象 | 旧编号 · 页 | 新编号 · 页 | LaTeX 标签 |','|---|---|---|---|'])
def fmt(d,k,ss=''):
 if k not in d:return '—'
 n,p=d[k]
 return n+ss+' · '+p
def row(k,title,old=None,ss=''):
 L.append('| '+title+' | '+fmt(a,old or k,ss)+' | '+fmt(b,k)+' | '+chr(96)+k+chr(96)+' |')
block('章节起始页')
for k,(n,p) in b.items():
 if k.startswith('sec:') and ('.' not in n or n.startswith('2.')):row(k,'章节')
block('定义、引理、记号、注记与外部定理')
names='共形类 共形类的拓扑 Jacobi场 共轭区域 共轭区域的开放性及相对稠密性 弱收敛 弱紧性与前推 本原闭测地线 正射线丛上的识别 不变概率测度 轨道概率的投影 四种等分布 变度量弱极限 Poincaré回返映射 乘子、双曲性与椭圆性 标记周期处的非退化性 迭代与非退化性 标记周期处的孤立性 非退化周期轨道的持续存在 法向平行移动和退化 单侧闭测地线 p-扫掠 容许扫掠与宽度 宽度的连续性 闭测地线实现 Weyl定律'.split()
types=dict(def_='定义',lem='引理',rem='注记',not_='记号',thm='定理')
for k,(n,p) in b.items():
 if n.startswith('2.') and k.split(':')[0] in ('def','lem','rem','not','thm'):
  i=int(n.split('.')[1]);kind=k.split(':')[0]
  row(k,types.get(kind,types.get(kind+'_'))+' · '+names[i-1],'def:width' if i==22 else 'thm:widths' if i>=24 else None,{24:'(i)',25:'(ii)',26:'(iii)'}.get(i,''))
block('第二节公式')
row('eq:scalar-jacobi','标量 Jacobi 方程')
row('eq:weyl','曲面 Weyl 极限')
block('全文插图')
for k,(n,p) in b.items():
 if k.startswith('fig:'): row(k,'平坦环面 共形商空间 速度提升与反向 共形类内的度量分解 正射线丛 回返时间与迭代 双曲及椭圆模型 孤立性 顶点变分 临界值 法向扰动 凸分离 Poisson核 横截交点 端点 曲线缩短 测度比较 闭合 首次到达'.split()[int(n)-1])
L.extend(['','## 参考文献编号','','新增 Marques–Neves 的循环空间引文。按标签列出发生变化的条目。',''])
def cites(d):
 return dict(re.findall(r'\\bibcite\{(.*?)\}\{(\d+)\}',P('checks/'+d+'/main.aux').read_text()))
c=cites('base')
for k,n in cites('exposition').items():
 if c.get(k)!=n:L.append('- '+chr(96)+k+chr(96)+'　'+c.get(k,'新增')+' → '+n)
P('numbering.md').write_text('\n'.join(L)+'\n')
