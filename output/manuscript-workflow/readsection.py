from config import *
n=int(sys.argv[1])
f=next((L/'sections').glob(f'{n:02d}-*/index.tex'))
t=flat(L,str(f.relative_to(L)),fig=False)
(W/f'checks/section-{n}.tex').write_text(t)
v=re.sub(r'\\(?:label)\{[^}]+\}', '', t)
v=re.sub(r'\\\[.*?\\\]|\\begin\{(equation|align\*)\}.*?\\end\{\1\}', ' ⟨⋯⟩ ',v,flags=re.S)
v=re.sub(r'\\(?:begin|end)\{(?:samepage|figure|proof)\}(\[!.*?\])?','',v)
print('\n'.join(' '.join(p.split()) for p in v.split('\n\n') if p.strip()))
