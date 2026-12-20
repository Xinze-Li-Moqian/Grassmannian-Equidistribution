from config import *
assert tex(L)==tex(B) and not S.exists()
S.mkdir()
us=read('units',W/'original')
aa=read('assets',W/'original')
for a in aa:
 a.update(actual_file=a['proposed_file'] or a['source'],host='',other_refs='',decision='',evidence='')
 if a['proposed_file']:
  dst=S/a['proposed_file']
  dst.parent.mkdir(parents=True,exist_ok=True)
  shutil.copyfile(B/a['source'],dst)
  a['status']='migrated'
 else:a['decision']='待单元核查，未采纳'
def incl(f):return '\\input{'+str(f)[:-4]+'}'
main=(B/'main.tex').read_text()
for k,src in enumerate(sorted((B/'sections').glob('*.tex')),1):
 path=str(src.relative_to(B))
 directory=path[:-4]
 idx=directory+'/index.tex'
 main=main.replace(incl(path),incl(idx))
 (S/directory).mkdir(parents=True)
 l=src.read_text().splitlines(True)
 parts=[u for u in us if u['source']==path]
 starts=[i for i,s in enumerate(l) if s.startswith('\\subsection{')]
 if k!=7:starts.insert(0,2)
 assert len(starts)==len(parts)
 index=l[0]+l[1]
 if k==7: assert 'sec:conclusion' in index
 for u,i,j in zip(parts,starts,starts[1:]+[len(l)]):
  if k==1 and u['id']=='U002':index+=''.join(l[123:127])
  if k==1 and u['id']=='U001':j=123
  if k==1 and u['id']=='U003':j-=1
  t=''.join(l[i:j])
  for a in aa:
   if a['unit']==u['id'] and a['proposed_file']:
    assert t.count(incl(a['source']))==1
    t=t.replace(incl(a['source']),incl(a['proposed_file']))
  if u['id']=='U012':u['anchor']='sec:hyperbolic'
  if u['id']=='U023':u['anchor']='sec:reduction-main'
  u.update(actual_file=u['proposed_file'],index=idx,baseline_span=f'{i+1}-{j}',verified_hash='',final_pages='')
  (S/u['actual_file']).write_text(t)
  index+=incl(u['actual_file'])+'\n'
 if k==1:index=index[:-1]+l[-1]
 (S/idx).write_text(index)
(S/'main.tex').write_text(main)
for f in ['macros.tex','references.tex']:shutil.copyfile(B/f,S/f)
allin=[]
assert flat(S,seen=allin)==flat(B)
assert sorted(allin)==sorted(tex(S))
print('Expanded source byte-identical',len(allin))
for f in tex(B):
 if not (S/f).exists():
  assert (L/f).read_bytes()==(B/f).read_bytes()
  (L/f).unlink()
shutil.copytree(S,L,dirs_exist_ok=True)
assert tex(S)==tex(L)
snapshot(S,W/'stage1/source.zip')
write('assets',aa); write('units',us)
