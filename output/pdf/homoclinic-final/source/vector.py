"""Export native TikZ with cubic Bezier approximations of projected curves."""
from math import *
from pathlib import Path

INK='black'
WHITE='white'
def grid(a,b,N): return (a+(b-a)*i/N for i in range(N+1))
def sample(fn,a,b,N): return [fn(t) for t in grid(a,b,N)]
def pt(p,x=0,y=0): return p[0]+x,p[1]+y
def polar(p,r,angle): return pt(p,r*cos(angle),r*sin(angle))
def num(v): return ('%.2f'%v).rstrip('0').rstrip('.') or '0'
def xy(p):return '('+num(p[0])+','+num(p[1])+')'

def curve(p):
    # Interpolate values at thirds. Bisect until projected error < .04 bp.
    n=len(p)-1
    if n<=0:return ''
    def blend(k):return tuple((1-k)*p[0][j]+k*p[-1][j] for j in (0,1))
    if n<3 or max(dist(blend(i/n),q[:2]) for i,q in enumerate(p))<.025:
        return ''.join(' -- '+xy(q) for q in (p[1:] if n<3 else [p[-1]]))
    def third(i):
        t=i*n/3
        a=floor(t);f=t-a
        return [(1-f)*p[a][j]+f*p[a+1][j] for j in (0,1)]
    a=third(1);b=third(2)
    def control(i):return tuple((-5*p[0][j]+18*a[j]-9*b[j]+2*p[-1][j])/6 if i==1 else
                    (2*p[0][j]-9*a[j]+18*b[j]-5*p[-1][j])/6 for j in (0,1))
    c=control(1);d=control(2)
    def bez(t):return tuple((1-t)**3*p[0][j]+3*t*(1-t)**2*c[j]+3*t*t*(1-t)*d[j]+t**3*p[-1][j] for j in (0,1))
    if max(dist(bez(i/n),q[:2]) for i,q in enumerate(p))>.04:
        return curve(p[:n//2+1])+curve(p[n//2:])
    return ' .. controls '+xy(c)+' and '+xy(d)+' .. '+xy(p[-1])

def opacity(a):return '' if a>=.995 else ',opacity='+num(a)
class Canvas:
    def __init__(self,w,h):
        self.labels=[]
        self.draw=[r"""% Transverse homoclinic returns. All coordinates are in bp.
% The blue annulus and the red collar meet along the periodic orbit.
% Clipping the returning sheet at three successive turns gives panel (b).
\begingroup
\definecolor{Stable}{HTML}{265A86}
\definecolor{Unstable}{HTML}{AA433B}
\definecolor{Section}{HTML}{316D65}
\definecolor{Orbit}{HTML}{621920}
\definecolor{Sheet}{HTML}{A54035}
\definecolor{Cool}{HTML}{75B4E4}
\definecolor{Warm}{HTML}{F18070}
\definecolor{Mint}{HTML}{8BBEAE}
\begin{tikzpicture}[x=1bp,y=1bp,line cap=round,line join=round,
    inner sep=0pt,font=\footnotesize,
    annulus/.style={top color=Cool!46,bottom color=Cool!95},
    collar/.style={top color=Warm!95,middle color=Warm!38,bottom color=Warm!82},
    disk/.style={top color=Mint!35,bottom color=Mint!88},
    halo/.style={fill=white,fill opacity=.83,text opacity=1,inner sep=.65bp}]"""]
    def note(self,txt):self.draw.append('\n% '+txt)
    def wash(self,k,F,a,b,op):
        N=160 if b-a>.45 else 32
        seg=[sample(lambda t:F(t,0),a,b,N),sample(lambda h:F(b,h),0,1,24),
             sample(lambda t:F(t,1),b,a,N),sample(lambda h:F(a,h),1,0,24)]
        sty={'s':'annulus','u':'collar','r':'collar','c':'disk'}[k]
        self.draw.append(r'\shade['+sty+opacity(op)+'] '+xy(seg[0][0])+''.join('\n  '+curve(pts).strip() for pts in seg)+' -- cycle;')
    def stroke(self,p,color=INK,width=.6,alpha=1,dash=None):
        if len(p)<2 or dist(p[0][:2],p[-1][:2])<.05 and len(p)<4:return
        style=color+',line width='+num(width)+'bp'+opacity(alpha)
        if dash:style+=',dash pattern=on %sbp off %sbp'%dash
        self.draw.append(r'\draw['+style+'] '+xy(p[0])+curve(p)+';')
    def arrow(self,a,b,color=INK,size=4,width=.37,alpha=1):
        d=atan2(a[1]-b[1],a[0]-b[0])
        self.draw.append(r'\fill['+color+opacity(alpha)+'] '+' -- '.join(xy(q) for q in [b,polar(b,size,d-width),polar(b,.77*size,d),polar(b,size,d+width)])+' -- cycle;')
    def dot(self,p,r=1.75,color=INK,border=WHITE,lw=.42):
        self.draw.append(r'\filldraw[fill=%s,draw=%s,line width=%sbp] %s circle[radius=%sbp];'%(color,border,num(lw),xy(p),num(r)))
    def label(self,p,tex,anchor='center',size=9.3,math=True,halo=False):
        tex=('$'+tex+'$') if math else tex
        style=('anchor='+anchor if anchor!='center' else '')+(',halo' if halo else '')
        self.labels.append(r'\node'+('['+style.strip(',')+']' if style else '')+' at '+xy(p)+' {'+tex+'};')
    def tag(self,x,y,t): self.label((x,y),t,'base',9.2,False)
    def leader(self,at,elbow,tip=None):
        self.stroke([at,elbow]+([tip] if tip else []),'black!74',.45)
    def save(self,base):
        Path('homoclinic.tex').write_text('\n'.join(self.draw+['','% Labels']+self.labels+[r'\end{tikzpicture}%',r'\endgroup','']))
