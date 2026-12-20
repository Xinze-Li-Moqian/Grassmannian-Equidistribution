from config import *
D=W/'stage0'
assert tex(O)==tex(L)==tex(B)
seen=[]
a=flat(B,seen=seen)
assert sorted(seen)==sorted(tex(B))
write("inputs",[dict(file=f,sha256=tex(B)[f]) for f in seen],D)
units=read('units',W/'original')
assets=read('assets',W/'original')
results=[]
for u in units+assets:
 p=u['source']
 b=((W if p.startswith('candidates') else B)/p).read_bytes()
 if 'start' in u:
  lines=b.splitlines(True)
  end=int(u['end'])
  while end<len(lines) and not lines[end].strip():end+=1
  b=b''.join(lines[int(u['start'])-1:end])
 h=digest(b)[:12]
 results.append(dict(id=u['id'],original=u['snapshot_hash'],observed=h,same=h==u['snapshot_hash']))
write('hashes',results,D)
print([x for x in results if not x['same']])
refs=labels(D)
write('labels',[dict(label=k,number=n,page=p) for k,(n,p) in refs.items()],D)
print(len(refs),len(seen))
envs=[]
for u in units:
 t=''.join((B/u['source']).read_text().splitlines(True)[int(u['start'])-1:int(u['end'])])
 for m in re.finditer(r'\\begin\{(theorem|lemma|definition|proposition|corollary|remark|notation)\}.*?\\end\{\1\}',t,re.S):
  tag=re.search(r'\\label\{([^}]+)\}',m[0])[1]
  envs.append(dict(unit=u['id'],kind=m[1],label=tag,number=refs[tag][0],page=refs[tag][1],statement=m[0]))
write('statements',envs,D)
print(len(envs))
