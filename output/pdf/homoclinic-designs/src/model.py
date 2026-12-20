"""An orthographic drawing of a hyperbolic tube. Coordinates are turns, s, u.
In the code u is the stable coordinate and v the unstable one.
The local flow advances t and multiplies (u,v) by (rho**t,rho**(-t)).
Only the incoming part of the returning sheet is represented.
"""
from vector import *
from collections import defaultdict
R=1.4
rho=.46
q0=1.48
def d(t): return q0*rho**t
def height(u): return .205+.305*u
def world(t,u,v):
    a=t*tau
    r=R+u+.10*v+.245*v*v
    z=v+.10*sin(2*a+.62)+(.075+.125*sin(2*a-.35))*u+.038*u*u
    return r*cos(a),r*sin(a),z
BLUE='285D8B'
RED='A64340'
SAGE='336C69'
TRACK='6C2325'
palette={
 's':('83BDE4','C4E1F6',BLUE),
 'u':('F18D82','FAD2C9',RED),
 'r':('F48C77','FAD0BE','AB4334'),
 'c':('88BBAB','D5EBE3',SAGE)}
class Hidden:
    """Spatial index of triangles for depth-testing mesh lines and rims.
    No rasterized layers. Only PDF curves are written to disk."""
    def __init__(self):self.cells=defaultdict(list)
    def tri(self,p,q,r,sid):
        x,y,z=p;a,b,c=q[0]-x,q[1]-y,q[2]-z;e,f,g=r[0]-x,r[1]-y,r[2]-z
        det=a*f-b*e
        if abs(det)<1e-8:return
        tri=(x,y,z,f/det,-e/det,-b/det,a/det,c,g,sid)
        for i in range(floor(min(x,q[0],r[0])/4),floor(max(x,q[0],r[0])/4)+1):
            for j in range(floor(min(y,q[1],r[1])/4),floor(max(y,q[1],r[1])/4)+1):
                self.cells[i,j].append(tri)
    def obscured(self,p):
        X,Y,Z=p; found=0
        for x,y,z,a,b,c,g,k,l,s in self.cells.get((floor(X/4),floor(Y/4)),[]):
            i=X-x;j=Y-y;u=a*i+b*j
            if u<0 or u>1:continue
            v=c*i+g*j
            if v>=0 and u+v<=1 and z+k*u+l*v>Z+.52:
                found|=s
        return found

class Scene:
    def __init__(self,cv,az,el):
        self.cv=cv; self.az=radians(az); self.el=radians(el)
        self.sheets=[];self.hidden=Hidden(); self.scale=1; self.x=0;self.y=0
    def P(self,t,u,v):
        X,Y,Z=world(t,u,v);a=self.az;b=self.el
        A=X*cos(a)+Y*sin(a);B=-X*sin(a)+Y*cos(a)
        return (self.x+self.scale*A,self.y+self.scale*(B*sin(b)+Z*cos(b)),
                self.scale*(-B*cos(b)+Z*sin(b)))
    def sheet(self,kind,F,nt,nv,opacity,loops=False,ribs=True):
        self.sheets.append((kind,F,nt,nv,opacity,loops,ribs))
    def fit(self,x,y,w,h):
        pp=[F(i,j) for _,F,nt,nv,*_ in self.sheets for i in grid(0,1,nt*5) for j in grid(0,1,7)]
        xs,ys,zs=zip(*pp)
        self.scale=min(w/(max(xs)-min(xs)),h/(max(ys)-min(ys)))
        self.x=x+w/2-.5*(max(xs)+min(xs))*self.scale
        self.y=y+h/2-.5*(max(ys)+min(ys))*self.scale
    def line(self,p,clr,w,alpha=1,fade=.4,dash=None,halo=0):
        def paint(pts,occ):
            if len(pts)<2:return
            a=1 if not occ else (fade**min(2,occ.bit_count()))
            if halo:self.cv.stroke(pts,WHITE,w+halo,.85*a)
            self.cv.stroke(pts,clr,w,alpha*a,dash)
        prev=self.hidden.obscured(p[0]);i=0
        for j in range(1,len(p)):
            o=self.hidden.obscured(p[j])
            if o!=prev:
                paint(p[i:j+1],prev);prev=o;i=j
        paint(p[i:],prev)
    def render(self):
        patches=[]
        for idx,(k,F,nt,nv,op,loop,ribs) in enumerate(self.sheets):
            # Triangles are used for visibility only. Curvilinear patches are
            # clipped vector shadings, meeting exactly on the ruled grid.
            n1=nt*(8 if k!='c' else 2); n2=nv*4
            pts=[[F(i,j) for j in grid(0,1,n2)] for i in grid(0,1,n1)]
            for i in range(n1):
                for j in range(n2):
                    p,q,r,s=pts[i][j],pts[i+1][j],pts[i+1][j+1],pts[i][j+1]
                    self.hidden.tri(p,q,r,1<<idx);self.hidden.tri(p,s,r,1<<idx)
            dark,light,clr=palette[k]
            for i in range(nt):
                for j in range(nv):
                    a,b=i/nt,(i+1)/nt;c,e=j/nv,(j+1)/nv
                    poly=(sample(lambda t:F(t,c),a,b,8)+sample(lambda h:F(b,h),c,e,4)[1:]
                         +sample(lambda t:F(t,e),b,a,8)[1:]+sample(lambda h:F(a,h),e,c,4)[1:])
                    m=(a+b)/2;v=(c+e)/2
                    def tone(h):
                        p=F(m-.0001,h); q=F(m+.0001,h)
                        z=(q[2]-p[2])/max(1e-8,dist(p,q))
                        if k=='s':return .74-.48*h+.17*z
                        if k=='c':return .15+.65*h
                        return .12+.57*sin(pi*h)+.22*z
                    l,r=F(m,c),F(m,e)
                    patches.append((F(m,v)[2],poly,(*l[:2],*r[:2]),mix(dark,light,tone(c)),mix(dark,light,tone(e)),op))
        for z,poly,ax,c1,c2,op in sorted(patches,key=lambda r:r[0]):
            self.cv.wash(poly,ax,c1,c2,op)
        for k,F,nt,nv,op,loop,ribs in self.sheets:
            clr=palette[k][2]
            if k=='c':continue
            for i in range(0 if loop else 1,nt):
                if not ribs or (isinstance(ribs,int) and i%ribs!=0):continue
                self.line(sample(lambda v:F(i/nt,v),0,1,nv*11),clr,.26,.59,.38)
            for j in range(1,nv):
                if j==nv/2 or k=='r' or not ribs:continue
                self.line(sample(lambda t:F(t,j/nv),0,1,nt*16),clr,.25,.55,.43)
            for v in (0,1):
                self.line(sample(lambda t:F(t,v),0,1,nt*16),clr,.65,.98,.44)
            if not loop:
                for t in (0,1):
                    self.line(sample(lambda v:F(t,v),0,1,nv*15),clr,.57,.91,.51)
    def track(self,fn,t0,t1,N,clr=INK,w=1.15,arrows=(),alpha=1,fade=.68):
        pts=sample(fn,t0,t1,N)
        self.cv.stroke(pts,WHITE,w+.84,.72)
        self.line(pts,clr,w,alpha,fade)
        for t in arrows:
            p=fn(t)
            self.cv.arrow(fn(t-.004),p,clr,5,.36,1 if not self.hidden.obscured(p) else .8)
    def dot(self,p,r=1.7):self.cv.dot(p,r)
    def label(self,p,s,dx=0,dy=0,anchor='center',size=9.4,halo=False):
        self.cv.label(pt(p,dx,dy),s,anchor,size,True,halo)
    def callout(self,p,s,dx,dy,size=9.2):
        t=pt(p,dx,dy);l=1 if dx>0 else -1
        self.cv.leader(t,pt(t,-l*abs(dx)*.35,0),p)
        self.label(t,s,3*l,0,'west' if l==1 else 'east',size)
