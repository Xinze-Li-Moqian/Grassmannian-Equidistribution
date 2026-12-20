a=src0=t0.index(r'\begin{proof}',t0.index(r'\label{lem:persistence}'))
b=t0.index(r'\end{proof}',a)
c=t.index(r'\begin{proof}',t.index(r'\label{lem:persistence}'))
d=t.index(r'\end{proof}',c)
assert t[:c]==t0[:a] and t[d:]==t0[b:]
assert t[c:d].startswith(t0[a:t0.index(r'Since $D_z\Phi_g-I$',a)])
caption=(N/'supplied/sample.tex').read_text()
frame=caption[caption.index(r'\begin{figure}'):caption.index(r'\end{figure}')+len(r'\end{figure}')].replace(r'\input{10-crossing}',r'\input{'+model[:-4]+'}')
assert fig==frame and c<start<end<d
ph=t[c:d]
assert re.findall(r'\\ref\{fig:persistent-crossing\}\((.)\)',ph)==list('abc')
flatten=lambda s:' '.join(s.split())
phf=flatten(ph)
for tok in [r'\Phi_h(w)-w=0',r'D_z\Phi_g-I',r'z_h\to z',r'\Gamma_h\to\Gamma',r'B_{z,s}(T)<0',r'\Gamma_h\subset\mathcal K_h',r'\overline D\cap\Gamma=\varnothing',r'\ref{lem:local-curves}',r'$a_h(u)$ in $W^s(\Gamma_h)$',r'$b_h(v)$ in $W^u(\Gamma_h)$',r'a_h(u)-b_h(v)=0',r"a_g'(u_0)$ and $-b_g'(v_0)",r'q_h\notin\Gamma_h']:
 assert tok in phf,tok
assert phf.lower().count('implicit function theorem')==2 and 'continuous parameter' in phf
assert 'backward on the stable side and forward on the unstable side' in phf
def proofs(t):return re.findall(r'\\begin\{proof\}.*?\\end\{proof\}',t,re.S)
assert len(proofs(s))==len(proofs(s0))==28
assert sum(i!=j for i,j in zip(proofs(s),proofs(s0)))==1
assert {key for key in new if new[key]['number']!=old[key]['number']}==set()
from drawing import drawing
plate=drawing((R/model).read_text(),(S/model).read_text())
assert json.loads(json.dumps(plate))==json.loads((N/'checks/drawing.json').read_text())

