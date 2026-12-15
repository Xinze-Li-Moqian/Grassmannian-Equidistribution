import numpy as np
# I_eps for two great-circle segments on the unit sphere crossing transversally at angle alpha
def rot(axis, ang):
    axis = axis/np.linalg.norm(axis)
    K = np.array([[0,-axis[2],axis[1]],[axis[2],0,-axis[0]],[-axis[1],axis[0],0]])
    return np.eye(3)+np.sin(ang)*K+(1-np.cos(ang))*K@K
def I_eps(alpha, eps, s=0.3, t0=0.11, a0=0.17, n=1500):
    p = np.array([0,0,1.0]); e1=np.array([1.0,0,0]); e2=np.array([0,1.0,0])
    v = e1; w = np.cos(alpha)*e1+np.sin(alpha)*e2
    # geodesics through p at parameters t0 and a0
    ts = (np.arange(n)+0.5)/n*s - t0
    as_ = (np.arange(n)+0.5)/n*s - a0
    X = np.cos(ts)[:,None]*p + np.sin(ts)[:,None]*v      # points
    Xd = -np.sin(ts)[:,None]*p + np.cos(ts)[:,None]*v    # tangents
    Y = np.cos(as_)[:,None]*p + np.sin(as_)[:,None]*w
    Yd = -np.sin(as_)[:,None]*p + np.cos(as_)[:,None]*w
    total = 0.0
    dt = s/n
    # restrict to pairs near crossing
    it = np.where(np.abs(ts) < 3*eps/abs(np.sin(alpha))+3*eps)[0]
    ia = np.where(np.abs(as_) < 3*eps/abs(np.sin(alpha))+3*eps)[0]
    for i in it:
        x = X[i]; xd = Xd[i]
        d = np.arccos(np.clip(Y[ia]@x, -1, 1))
        mask = d < eps
        for j in ia[mask]:
            y = Y[j]; yd = Yd[j]
            ax = np.cross(y, x)
            if np.linalg.norm(ax) < 1e-14:
                Pyd = yd
            else:
                ang = np.arccos(np.clip(y@x, -1, 1))
                Pyd = rot(ax, ang)@yd
            c = np.clip(xd@Pyd, -1, 1)
            total += np.sqrt(1-c*c)
    return total*dt*dt/(np.pi*eps**2)
for alpha in [np.pi/2, 1.0, 0.4, 0.15]:
    for eps in [0.02, 0.01, 0.005]:
        print(f"alpha={alpha:.3f} eps={eps}: I_eps={I_eps(alpha, eps, n=3000):.4f}")
