"""Run python3 plates.py to rebuild the TikZ source for Figure 3."""
from model import *

def tube(cv,box,az,el,local=.81):
    s=Scene(cv,az,el)
    P=s.P
    outer=1.22
    low=-.83
    s.sheet('s',lambda t,h:P(t,low+(outer-low)*h,0),28,6,.56,True)
    s.sheet('u',lambda t,h:P(t,0,local*(2*h-1)),26,4,.49,True)
    cut(s,-.49,1.45,.94)
    s.fit(*box);s.render()
    s.track(lambda t:P(t,0,0),0,1,430,INK,1.41, (.31,.72),fade=.71)
    # Transverse contraction/expansion rather than gradient trajectories.
    def vec(fn,a,b,col):
        path=sample(fn,a,b,20)
        cv.stroke(path,WHITE,1.7,.83); cv.stroke(path,col,.85)
        cv.arrow(path[-4],path[-1],col,4.2)
    for t in [.55,.70]:
        vec(lambda u:P(t,u,0),1.12,.33,BLUE)
    for sign in (1,-1):
        vec(lambda v:P(az/360-.25,0,v),.13*sign,.69*sign,RED)
    cutlines(s,-.49,1.45,.94,[],local)
    return s

def cut(s,l,r,w,t=0):
    s.sheet('c',lambda a,b:s.P(t,l+(r-l)*a,w*(2*b-1)),4,4,.36,False,False)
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
        s.dot(P(t,u,0),1.83)
    s.label(P(t,r,w),r'\Sigma',5,5)
    s.label(P(t,0,0),'p',-7,6 if not names else -6,halo=not names)
    if ids:s.label(P(t,q0,0),'q',6,-6,halo=not names)
    if names:
        for i in ids[1:]:s.label(P(t,d(i),0),'q_%d'%i,7,-11 if i==2 else -7)

def face(cv,x,y,w,h):
    # Analytic coordinates x = u*(1+.17v+.11v^2), y = v.
    # The axis u=0 is the local unstable trace.
    def point(u,v):return x+w*u*(1+.17*v+.11*v*v)/q0,y+h*v
    a=point(-.49,0);b=point(1.86,0)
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
    for i in range(4):
        u=d(i)
        depth=height(u)
        cv.stroke(sample(lambda v:point(u,v),-depth,depth,70),RED,1)
        cv.dot(point(u,0))
        if i<3:
            cv.label(pt(point(u,0),4,-7),'q' if i==0 else 'q_%s'%i,'west',8.9)
    for sign in [-1,1]:
        a=point(q0,sign*.59);b=point(q0,sign*.115)
        cv.arrow(point(q0,sign*.17),b,RED,4.25)
        cv.dot(a,1.96,WHITE,INK,.69)
        cv.label(pt(a,6,sign*1),'B=0','west',8.8)

def stable_label(a):
    tip=a.P(.47,1.00,0)
    stem=pt(tip,-4,18)
    a.cv.leader(stem,tip)
    a.label(stem,r'W^s(\Gamma)',0,7)

def sector(cv,box):
    s=Scene(cv,-16,25)
    P=s.P
    low=-.39; outer=1.79; local=.73
    l=0;r=.124
    def tm(a):return l+(r-l)*a
    s.sheet('s',lambda a,h:P(tm(a),low+(outer-low)*h,0),8,8,.61)
    s.sheet('u',lambda a,h:P(tm(a),0,local*(2*h-1)),7,4,.46)
    for i in [0,1,2]:
        def band(a,h,i=i):
            t=tm(a);u=d(t+i)
            return P(t,u,height(u)*(2*h-1))
        s.sheet('r',band,7,4,.41)
    cut(s,low,outer,.84)
    s.fit(*box);s.render()
    s.track(lambda t:P(t,0,0),l,r,100,INK,1.3,(.101,),fade=.87)
    for i in [0,1,2]:
        s.track(lambda t:P(t,d(i+t),0),l,r,100,TRACK,1.25,(.044,) if not i else (),fade=.93)
    cutlines(s,low,outer,.84,[0,1,2],local,names=True)
    s.label(P(r,0,0),r'\Gamma',-7,0)
    s.callout(P(.098,d(.098),0),r'\mathcal H',34,40)
    return s

def buildB():
    cv=Canvas(452,303)
    cv.note('(a) Local stable and unstable manifolds, with the transverse disk.')
    a=tube(cv,(4,75,200,171),27,33)
    stable_label(a)
    a.callout(a.P(.215,0,.73),r'W^u(\Gamma)',21,15)
    a.label(a.P(.5,0,0),r'\Gamma',9,-4,halo=True)
    cv.note("(b) Three portions of one returning sheet cut by the same disk.")
    b=sector(cv,(192,139,251,159))
    cv.tag(102,79,r'(a) Hyperbolic periodic orbit')
    cv.tag(318,125,r'(b) Returning sheets near $\Sigma$')
    cv.note("(c) Straightened local curves. Open circles are points with y nonzero.")
    x0=b.P(0,0,0)[0]
    face(cv,x0,60,b.P(0,q0,0)[0]-x0,46)
    cv.label((278,84),r'W^u_{\mathrm{loc}}(p)','east',8.8)
    cv.label((326,94),r'q_n=(x_n,0)\to p',size=8.9)
    cv.label((327,26),r'B(x_n,0)=0',size=8.9)
    cv.tag(320,6,r'(c) Analytic coordinates on $\Sigma$')
    cv.save("B")

if __name__=='__main__':buildB()
