from paper import *
from pypdf import PdfReader
def git(d,*args):return subprocess.check_output(['git',*args],cwd=d).decode().strip()
def guard_root():
 assert git(O.parent,'rev-parse','HEAD')==(B/'github.txt').read_text().strip()
 assert not git(O.parent,'diff','--cached','--name-only')
def guard_original():
 guard_root()
 assert inventory(O)==json.loads((B/'local.json').read_text()),diff(inventory(O),json.loads((B/'local.json').read_text()))
def guard_release():
 assert tex(R)==tex(work)
 assert not warnings(F)
 assert len(changed_files)==12 and diff(source0,tex(R))==changed_files
 assert len(tex(R))==60 and inventory(R)==tex(R)
 d=labels(F)
 reader=PdfReader(F/'main.pdf');nd=reader.named_destinations
 assert len(d)==133 and all(x['page']==1+reader.get_destination_page_number(nd[x['dest']]) for x in d.values())
 assert len(list((F/'pages').glob('*.png')))==47==len(reader.pages)
 assert h(F/'main.pdf')==json.loads((F/'audit.json').read_text())['pdf_sha256']
def guard_origin():
 assert L!=O and L!=N and L!=R and git(L,'rev-parse','--show-toplevel')==str(L)
 assert git(L,'remote','get-url','origin')=='https://git@git.overleaf.com/6b1db90be7923ed7e3c571b0'
 assert git(L,'branch','--show-current')=='main'
def guard_baseline():
 guard_origin()
 assert git(L,'rev-parse','HEAD')==(B/'revision.txt').read_text().splitlines()[0]
 assert git(L,'rev-parse','HEAD^{tree}')==(B/'revision.txt').read_text().splitlines()[1]
 assert len(git(L,'ls-files').splitlines())==60
 assert all(not (L/q).is_symlink() for q in source0)
def list_files():
 print('\n'.join(sorted(changed_files)))
def stage_live():
 guard_original();guard_release();guard_baseline()
 assert not git(L,'status','--porcelain') and tex(L)==source0
 assert tex(R)==tex(work)
 for f in sorted(changed_files):
  assert h(L/f)==source0[f]
  shutil.copyfile(R/f,L/f)
 assert tex(L)==tex(R)
 assert set(git(L,'diff','--name-only').splitlines())==changed_files
 assert not git(L,'diff','--check')
 print(git(L,'diff','--stat'))
if __name__=='__main__':
 if sys.argv[1]=='stage':stage_live()
 if sys.argv[1]=='list':list_files()

