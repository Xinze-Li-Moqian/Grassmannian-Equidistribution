from cycle import *
F=W/'final'
ref='a6b36f18b8c02615cadf2fdd99a6623ebeff6154'
target='82960356bfc2f3bece24550aa5fa7a97b8588a78'
tree='7a21003f2aca173ab7f14ef78ee9f619722c97d6'
t0={r['file']:r['sha256'] for r in read('inputs',W/'stage0')}
t1={r['file']:r['sha256'] for r in read('inputs',F)}
def verify():
 assert O.is_dir() and L.is_dir() and (L/'.git').is_dir()
 assert tex(B)==tex(O)==t0 and len(t0)==32
 assert all((O/f).is_file() and not (O/f).is_symlink() for f in t0)
 assert all(not path.is_symlink() for path in O.rglob('*'))
 assert tex(L)==tex(F/'source')==t1 and len(t1)==57
 assert set(call('git','ls-files').splitlines())==set(t1)
 assert not call('git','status','--porcelain')
 assert call('git','rev-parse','HEAD').strip()==target
 assert call('git','rev-parse','HEAD^{tree}').strip()==tree
 assert call('git','merge-base',ref,target).strip()==ref
 assert call('git','remote','get-url','--push','origin').strip()=='https://git@git.overleaf.com/6b1db90be7923ed7e3c571b0'
 assert set(t1)&set(t0)=={'main.tex','macros.tex','references.tex'}
 assert [i for i in t1 if i in t0 and t1[i]!=t0[i]]==['main.tex']
 assert all(not (O/f).exists() for f in set(t1)-set(t0))
 assert not any(k in x for x in t1 for k in ('AGENTS','workflow','preview','candidate','..','\\'))
 assert [a['id'] for a in A if a['status']=='candidate']==['A018','A024']
 assert len(U)==25 and all(u['status']=='checked' for u in U)
 checkpoints()
 q=json.loads((F/'audit.json').read_text())
 assert q['pdf_sha256']==digest((F/'main.pdf').read_bytes())
 assert q['source_sha256']==digest((F/'source.zip').read_bytes())
 assert q['stable_aux_toc_out'] and q['equations_unchanged']==q['numbered_equations']==26
 assert not (q['final_warnings'] or q['missing_labels'] or q['unresolved_destinations'] or q['inconsistent_page_numbers'])
 assert len(read('pages',F))==q['pages']==41
 for i,v in enumerate(read('pages',F),1):
  assert v['result']=='通过' and v['final_sha256']==digest((F/f'pages/page-{i:02d}.png').read_bytes())
 assert all(i['equal']=='True' for i in read('page-compare',W/'stage1'))
 assert len(read('page-compare',W/'stage1'))==40
 print('baseline',ref,len(t0),'edit',target,len(t1),'tree',tree,'ready')
if __name__=='__main__':verify()
