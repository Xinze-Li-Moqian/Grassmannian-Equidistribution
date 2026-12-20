from printcheck import *
sp=(N/'checks/spacing/source'/unit).read_text()
spacers=sp[sp.index(r'\begingroup'):sp.index('For a double cover the two')]
bare=spacers[spacers.index(r'\setlength'):]
def opt(t,s):
 return t.replace('For a double cover the two',s+'For a double cover the two')
solo=opt(fav,bare)
group=fav.replace(r'\begin{proposition}\label{prop:density}',spacers+r'\begin{proposition}\label{prop:density}')+r'\endgroup'+'\n'
solo2=opt(fav,bare.replace('3pt plus 2pt minus 1pt','4pt plus 2pt minus 2pt')).replace('To pass from density',bare.replace('3pt plus 2pt minus 1pt','4pt plus 2pt minus 2pt')+'To pass from density')
if __name__=='__main__':
 run([('solo',solo),('group',group),('local',solo2)])
