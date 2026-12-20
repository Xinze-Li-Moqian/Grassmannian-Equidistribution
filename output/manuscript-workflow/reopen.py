from cycle import *
uid=U[int(sys.argv[1])-1]; k=uid['id']
assert not any(u['status']=='editing' for u in U)
checkpoints()
assert uid['status'] in ('checked','unchanged-checked')
path=W/'units'/k
dest=W/'checks/history'/k
dest.mkdir(exist_ok=True,parents=True)
n=len(list(dest.iterdir()))+1
dest=dest/str(n)
shutil.copytree(path,dest)
write('unit-before',[uid],dest)
write('assets-before',[a for a in A if a['unit']==k],dest) if any(a['unit']==k for a in A) else None
assert (dest/'style.sha256').read_text()==digest((W/'STYLE.md').read_bytes())
uid['verified_hash']=''
uid['status']='editing'
write('units',U)
s=file(uid).read_text()
j=json.loads((path/'context.json').read_text())
j['references']=re.findall(r'\\(?:eq)?ref\{([^}]+)\}',s)
j['callers']={tag:[v['id'] for v in U if ('ref{'+tag+'}') in file(v).read_text()] for tag in re.findall(r'\\label\{([^}]+)\}',s)}
j['priority']=sys.argv[2]
(path/'context.json').write_text(json.dumps(j,indent=2,ensure_ascii=False))
log(f"- {k} · 因{sys.argv[2]}重开。已保留上次记录和源树 {dest.relative_to(W)}。")
print(j)
