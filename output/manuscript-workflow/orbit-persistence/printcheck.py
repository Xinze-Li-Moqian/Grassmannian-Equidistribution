from alternates import *
fav=linked.replace(r'\Phi_h(w)-w=0 .',r'\Phi_h(w)-w=0.').replace(r'At $(h,w)=(g,z)$ the derivative in $w$ is $D_z\Phi_g-I$,',r'At $(h,w)=(g,z)$ the derivative in $w$ is $D_z\Phi_g-I$,').replace('On $D$ the intersection equation becomes','In these coordinates the intersection equation is').replace('function theorem with continuous parameter $h$ gives a solution $(u_h,v_h)\\to(u_0,v_0)$.','function theorem with continuous parameter $h$ gives a solution\n$(u_h,v_h)\\to(u_0,v_0)$.').replace('Fix a second disk','Choose a second disk')
if __name__=='__main__':
 art=us['U017']['source']
 s=(S/art).read_text()
 # Proof of concept only: prevent an intervening float between the formula and its reason.
 ds=[]
 for n,change_ in [('together',lambda s:s.replace(r'If $w_n\widehat',r'\begin{samepage}If $w_n\widehat').replace('$-invariant. The endpoint','$-invariant.\\end{samepage} The endpoint')),('stick',lambda s:s.replace(' =\\frac{w_n}{2}',r' =\frac{w_n}{2}').replace('\nsince $J\\alpha$', '\n\\nopagebreak\nsince $J\\alpha$'))]:
  d=setup(n,fav);(d/'source'/art).write_text(change_(s));ds.append(d)
 t=fav.replace('compactness on the fixed bundle','compactness on the fixed bundle').replace('For a double cover the two implications',r'''\begingroup
\setlength{\abovedisplayskip}{3pt plus 2pt minus 1pt}
\setlength{\belowdisplayskip}{3pt plus 2pt minus 1pt}
\setlength{\belowdisplayshortskip}{3pt plus 2pt minus 1pt}
For a double cover the two implications''')+r'\endgroup'+'\n'
 ds.append(setup('spacing',t))
 with ThreadPoolExecutor(max_workers=3) as p:list(p.map(compile_one,ds))
