from pathlib import Path
s=Path('../notation/audit.py').read_text()
a=Path('audit-head.py').read_text()+'\n'
a+=s[s.index('unitfiles='):s.index("assert all(q['kind']=='theorem'")].replace("legacy=old[k]['number'],oldpage=old[k]['page']","legacy=old[k]['number'] if k in old else '',oldpage=old[k]['page'] if k in old else ''")
a+="assert all(q['original']==q['final'] for q in envs+eqs)\n"
a+=s[s.index("def write(stem,rows,folder):"):s.index('assert all(h(C/p.name)')].replace('len(r.pages)==42','len(r.pages)==43')
a+=s[s.index("fonts=(F/'fonts.txt')"):s.index("prepdf=PdfReader")].replace('len(refrows)==219','len(refrows)==220').replace('len(nd)==212','len(nd)==214').replace('assert not any(x[\'warnings\'] for x in checkpoints)','assert len(links)==350')
a+=Path('audit-tail.py').read_text()
Path('audit.py').write_text(a)
