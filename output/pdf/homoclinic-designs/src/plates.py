"""Run python3 plates.py to rebuild the two independent vector plates."""
from model import *
import subprocess as sp
import sys

def tube(cv,box,az,el,returning=False,local=.81,section=False):
    s=Scene(cv,az,el)
    P=s.P
    outer=1.84 if returning else 1.22
    low=-.72 if returning else -.83
    s.sheet('s',lambda t,h:P(t,low+(outer-low)*h,0),32,6,.51,True)
    s.sheet('u',lambda t,h:P(t,0,local*(2*h-1)),28,4,.43 if not returning else .36,True)
    if section:cut(s,-.49,1.45,.94)
    if returning:
        t0=-.13;t1=2.045
        def branch(a,h):
            t=t0+(t1-t0)*a
            return P(t,d(t),height(d(t))*(2*h-1))
        s.sheet('r',branch,60,2,.47,False,2)
        cut(s,-.48,1.77,.94)
    s.fit(*box);s.render()
    s.track(lambda t:P(t,0,0),0,1,430,INK,1.41, (.31,.72) if not returning else (.38,),fade=.71)
    if not returning:
        # Transverse contraction/expansion rather than gradient trajectories.
        def vec(fn,a,b,col):
            path=sample(fn,a,b,20)
            cv.stroke(path,WHITE,1.7,.83); cv.stroke(path,col,.85)
            cv.arrow(path[-4],path[-1],col,4.2)
        for t in ([.55,.70] if section else [.55,.94]):
            vec(lambda u:P(t,u,0),1.12,.33,BLUE)
        for sign in (1,-1):
            vec(lambda v:P(az/360-.25,0,v),.13*sign,.69*sign,RED)
        if section:cutlines(s,-.49,1.45,.94,[],local)
        else:
            s.dot(P(0,0,0));s.label(P(0,0,0),'p',7,-6)
    else:
        s.track(lambda t:P(t,d(t),0),t0,t1,970,TRACK,1.09,(.14,.41,.81,1.19,1.68),fade=.78)
        cutlines(s,-.48,1.77,.94,[0,1,2],local)
    return s

def cut(s,l,r,w,t=0):
    s.sheet('c',lambda a,b:s.P(t,l+(r-l)*a,w*(2*b-1)),4,4,.46,False,False)
def cutlines(s,l,r,w,ids,local,t=0,names=False):
    P=s.P;cv=s.cv
    for u in [l,r]:
        cv.stroke(sample(lambda v:P(t,u,v),-w,w,32),SAGE,.65,.96)
    for v in [-w,w]:
        cv.stroke(sample(lambda u:P(t,u,v),l,r,60),SAGE,.61,.94)
    cv.stroke(sample(lambda u:P(t,u,0),l,r,60),BLUE,1.02)
    for i in [None]+ids:
        u=d(i) if i!=None else 0
        h=height(u) if i!=None else local
        if i is None:cv.stroke(sample(lambda v:P(t,u,v),-h,h,44),WHITE,1.1,.8)
        cv.stroke(sample(lambda v:P(t,u,v),-h,h,44),RED,.94,1,(2.7,1.45) if i is None else None)
        s.dot(P(t,u,0),1.56)
    if ids and not names:
        s.callout(P(t,r,-w*.65),r'\Sigma',16,-9)
    else:
        s.label(P(t,r,w),r'\Sigma',5,5)
    s.label(P(t,0,0),'p',-7,6 if not names else -6,halo=not names)
    if ids:s.label(P(t,q0,0),'q',6,-6,halo=not names)
    if names:
        for i in ids[1:]:s.label(P(t,d(i),0),'q_%d'%i,7,-7)

def face(cv,x,y,w,h,expanded=True):
    # Analytic coordinates x = u*(1+.17v+.11v^2), y = v.
    # The axis u=0 is the local unstable trace.
    def point(u,v):return x+w*u*(1+.17*v+.11*v*v)/q0,y+h*v
    a=point(-.44 if expanded else -.49,0);b=point(1.86,0)
    cv.stroke([a,b],BLUE,1.20)
    cv.arrow(a,b,BLUE,4.2)
    cv.label(pt(b,5,0),'x')
    cv.label(pt(a,2,7),'y=0','west',8.8)
    cv.stroke([point(0,-.84),point(0,.84)],RED,1.15,1,(3,2))
    cv.stroke([point(0,.84),point(0,1)],INK,.5)
    cv.arrow(point(0,.9),point(0,1),INK,3.7)
    cv.label(pt(point(0,1),0,6),'y')
    cv.label(pt(point(0,0),-4,-8),'p=(0,0)','east',8.8)
    cv.dot(point(0,0))
    for i in range(5 if expanded else 4):
        u=d(i)
        depth=height(u)
        cv.stroke(sample(lambda v:point(u,v),-depth,depth,70),RED,1)
        cv.dot(point(u,0))
        if i<3:
            cv.label(pt(point(u,0),4,-7),'q' if i==0 else 'q_%s'%i,'west',8.9)
    for sign in [-1,1]:
        a=point(q0,sign*.55);b=point(q0,sign*.113)
        cv.arrow(point(q0,sign*.17),b,RED,4.25)
        cv.dot(a,1.96,WHITE,INK,.69)
        cv.label(pt(a,-6,sign*2) if expanded else pt(a,6,sign*1),'B=0','east' if expanded else 'west',8.8)
    if expanded:
        cv.label(pt(point(0,.57),-5,0),r'W^u_{\mathrm{loc}}(p)','east',8.8)
        cv.label(pt(point(.62,0),-3,30),r'q_n=(x_n,0)\longrightarrow p',size=9.1)
        cv.label(pt(point(.62,0),-3,-31),r'B(x_n,0)=0',size=9.1)

def stable_label(a):
    tip=a.P(.47,1.00,0)
    stem=pt(tip,-4,18)
    a.cv.leader(stem,tip)
    a.label(stem,r'W^s(\Gamma)',0,7)

def buildA():
    cv=Canvas(452,315)
    a=tube(cv,(5,152,190,144),23,26)
    stable_label(a)
    a.callout(a.P(.205,0,.74),r'W^u(\Gamma)',21,15)
    a.label(a.P(.5,0,0),r'\Gamma',9,-4,halo=True)
    b=tube(cv,(207,150,237,157),37,39,True,.52)
    b.label(b.P(.51,0,0),r'\Gamma',10,-5,halo=True)
    b.callout(b.P(.704,d(.704),0),r'\mathcal H',-28,-25)
    cv.tag(99,135,r'(a) Hyperbolic periodic orbit')
    cv.tag(328,135,r'(b) Transverse homoclinic intersection')
    face(cv,113,66,207,45)
    cv.tag(222,8,r'(c) The Poincar\'e section')
    cv.save("A")

def sector(cv,box):
    s=Scene(cv,-15,25)
    P=s.P
    low=-.39; outer=1.79; local=.73
    l=0;r=.137
    def tm(a):return l+(r-l)*a
    s.sheet('s',lambda a,h:P(tm(a),low+(outer-low)*h,0),9,8,.56)
    s.sheet('u',lambda a,h:P(tm(a),0,local*(2*h-1)),9,4,.41)
    for i in [0,1,2]:
        def band(a,h,i=i):
            t=tm(a);u=d(t+i)
            return P(t,u,height(u)*(2*h-1))
        s.sheet('r',band,9,4,.39)
    cut(s,low,outer,.84)
    s.fit(*box);s.render()
    s.track(lambda t:P(t,0,0),l,r,100,INK,1.3,(.085,),fade=.82)
    for i in [0,1,2]:
        s.track(lambda t:P(t,d(i+t),0),l,r,100,TRACK,1.15,(.081,),fade=.81)
    cutlines(s,low,outer,.84,[0,1,2],local,names=True)
    s.label(P(r,0,0),r'\Gamma',-7,0)
    s.callout(P(.105,d(.105),0),r'\mathcal H',36,38)
    return s

def buildB():
    cv=Canvas(452,303)
    a=tube(cv,(4,78,195,165),29,31,section=True)
    stable_label(a)
    a.callout(a.P(.205,0,.74),r'W^u(\Gamma)',21,15)
    a.label(a.P(.5,0,0),r'\Gamma',9,-4,halo=True)
    b=sector(cv,(192,139,251,159))
    cv.tag(99,82,r'(a) Hyperbolic periodic orbit')
    cv.tag(318,125,r'(b) Returning sheets near $\Sigma$')
    face(cv,285,60,88,42,False)
    cv.label((279,84),r'W^u_{\mathrm{loc}}(p)','east',8.8)
    cv.label((328,92),r'q_n=(x_n,0)\to p',size=8.9)
    cv.label((326,28),r'B(x_n,0)=0',size=8.9)
    cv.tag(320,6,r'(c) Analytic coordinates on $\Sigma$')
    cv.save("B")

if __name__=='__main__':
    for name in sys.argv[1:] or ['A','B']:
        globals()['build'+name]()
        sp.run(['pdflatex','-halt-on-error','-interaction=batchmode',name+'.tex'],check=True)
