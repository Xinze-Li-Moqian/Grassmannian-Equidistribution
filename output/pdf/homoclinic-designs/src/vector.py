"""Small vector backend. Geometry goes to PDF paths, labels to a TikZ overlay."""
from math import *
import zlib
from pathlib import Path
from functools import lru_cache

def rgb(h):
    if isinstance(h, tuple): return h
    return tuple(int(h[i:i+2],16)/255 for i in (0,2,4))
def mix(a,b,w):
    return tuple(x+(y-x)*w for x,y in zip(rgb(a),rgb(b)))
def n(v):
    return ('%.4f'%v).rstrip('0').rstrip('.') or '0'
def ns(*v):
    return ' '.join(map(n,v))
def col(h):
    return ns(*rgb(h))
def path(p,close=False):
    return ' m '.join((ns(*p[0][:2]),' l '.join(ns(*q[:2]) for q in p[1:])))+' l'+(' h' if close else '')
def grid(a,b,N):
    return (a+(b-a)*i/N for i in range(N+1))
def sample(fn,a,b,N):
    return [fn(t) for t in grid(a,b,N)]
def pt(p,x=0,y=0):
    return p[0]+x,p[1]+y
def polar(p,r,angle):
    return pt(p,r*cos(angle),r*sin(angle))
INK='161719'
WHITE='FFFFFF'
class Canvas:
    def __init__(self,w,h):
        self.w=w;self.h=h
        self.commands=['1 J 1 j']; self.labels=[];self.gs={};self.sh={}
    def alpha(self,a):
        a=round(a,2)
        return self.gs.setdefault(a,'/G%d'%len(self.gs))+' gs'
    def stroke(self,p,color=INK,width=.6,alpha=1,dash=None):
        if len(p)<2:return
        d=('['+ns(*dash)+'] 0 d ') if dash else ''
        self.commands.append('q %s %s RG %s w %s%s S Q'%(self.alpha(alpha),col(color),n(width),d,path(p)))
    def fill(self,p,color,alpha=1):
        self.commands.append('q %s %s rg %s f Q'%(self.alpha(alpha),col(color),path(p,True)))
    def wash(self,p,axis,c1,c2,opacity=1):
        key=(ns(*axis),col(c1),col(c2))
        tag=self.sh.setdefault(key,'/S%d'%len(self.sh))
        self.commands.append('q %s %s W n %s sh Q'%(self.alpha(opacity),path(p,True),tag))
    def dot(self,p,r=1.65,color=INK,border=WHITE,lw=.42):
        x,y=p[:2];u=r*.55228475
        pts=[(x+r,y+u,x+u,y+r,x,y+r),(x-u,y+r,x-r,y+u,x-r,y),(x-r,y-u,x-u,y-r,x,y-r),(x+u,y-r,x+r,y-u,x+r,y)]
        self.commands.append('q %s rg %s RG %s w %s m %s B Q'%(col(color),col(border),n(lw),ns(x+r,y),' '.join(ns(*q)+' c' for q in pts)))
    def arrow(self,a,b,color=INK,size=4,width=.37,alpha=1):
        d=atan2(a[1]-b[1],a[0]-b[0])
        self.fill([b,polar(b,size,d-width),polar(b,.77*size,d),polar(b,size,d+width)],color,alpha)
    def label(self,p,tex,anchor='center',size=9.3,math=True,halo=False):
        tex=('$'+tex+'$') if math else tex
        style=',fill=white,fill opacity=.89,text opacity=1,inner sep=1.0bp' if halo else ''
        self.labels.append(r'\node[inner sep=0pt,anchor=%s,font=\fontsize{%s}{%s}\selectfont%s] at (%s,%s) {%s};'%(anchor,n(size),n(size*1.19),style,n(p[0]),n(p[1]),tex))
    def tag(self,x,y,t):
        self.label((x,y),t,'base',9.2,False)
    def leader(self,at,elbow,tip=None):
        self.stroke([at,elbow]+([tip] if tip else []),'454545',.42)
    def save(self,base):
        data=zlib.compress(('\n'.join(self.commands)).encode('ascii'),9)
        gs=' '.join(k+' << /Type /ExtGState /CA '+n(a)+' /ca '+n(a)+' >>' for a,k in self.gs.items())
        sh=' '.join(k+' << /ShadingType 2 /ColorSpace /DeviceRGB /Coords ['+axis+'] /Function << /FunctionType 2 /Domain [0 1] /C0 ['+c1+'] /C1 ['+c2+'] /N 1 >> /Extend [true true] >>' for (axis,c1,c2),k in self.sh.items())
        obj=['<< /Type /Catalog /Pages 2 0 R >>','<< /Type /Pages /Kids [3 0 R] /Count 1 >>',
             '<< /Type /Page /Parent 2 0 R /MediaBox [0 0 '+ns(self.w,self.h)+'] /Resources << /ExtGState << '+gs+' >> /Shading << '+sh+' >> >> /Contents 4 0 R >>',
             ('<< /Filter /FlateDecode /Length %d >>\nstream\n'%len(data)).encode()+data+b'\nendstream']
        out=b'%PDF-1.5\n%\x80\x81\x82\x83\n'; pos=[]
        for i,x in enumerate(obj):
            pos.append(len(out))
            out+=('%s 0 obj\n'%(i+1)).encode()+(x.encode() if isinstance(x,str) else x)+b'\nendobj\n'
        xref=len(out)
        out+=b'xref\n0 5\n0000000000 65535 f \n'+b''.join(('%010d 00000 n \n'%p).encode() for p in pos)
        out+=('trailer\n<< /Size 5 /Root 1 0 R >>\nstartxref\n%d\n%%%%EOF\n'%xref).encode()
        Path(base+'-geometry.pdf').write_bytes(out)
        Path(base+'-figure.tex').write_text(r'''\begin{tikzpicture}[x=1bp,y=1bp]
\node[inner sep=0pt,anchor=south west] at (0,0) {\includegraphics[width=%sbp]{%s-geometry.pdf}};
%s
\end{tikzpicture}
'''%(self.w,base,'\n'.join(self.labels)))
        Path(base+'.tex').write_text(r'''\documentclass[border=6bp]{standalone}
\usepackage[T1]{fontenc}
\usepackage{lmodern,amsmath,amssymb,graphicx,tikz}
\begin{document}
\begin{minipage}{452bp}
\centering
\input{%s-figure}\par
\vspace{5bp}
\fontsize{9.2}{11.6}\selectfont
\leftskip=3bp\rightskip=3bp\parfillskip=0pt plus 1fil
\noindent\input{%s-caption}\par
\end{minipage}
\end{document}
'''%(base,base))
