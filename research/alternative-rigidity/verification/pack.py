"""Prepare source packages and test the manuscript after unpacking. No network needed."""
import argparse,hashlib,json,os,re,shutil,subprocess,tempfile,zipfile
from pathlib import Path
v=Path(__file__).resolve().parent
a=v.parent
f=a.parents[1]/'formalization'
ap=argparse.ArgumentParser()
ap.add_argument('--staging',type=Path,required=True,help='path used with compile-candidate.py --keep')
ap.add_argument('--artifacts',type=Path,default=a)
ap.add_argument('--out',type=Path,default=v/'packages')
ap.add_argument('--package-only',action='store_true',help='Use existing verified PDFs without another TeX pass.')
args=ap.parse_args()
stage=args.staging.resolve()
dest=args.artifacts.resolve()
out=args.out.resolve()
out.mkdir(parents=True,exist_ok=True)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def payload(q):return q.read_bytes() if isinstance(q,Path) else q.encode()
def create(filename,basedir,files):
    path=dest/filename
    with zipfile.ZipFile(path,'w',zipfile.ZIP_DEFLATED,compresslevel=8) as zipf:
        for k,p in sorted(files.items()):
            assert '..' not in Path(k).parts and not Path(k).is_absolute()
            info=zipfile.ZipInfo(basedir+'/'+k)
            info.compress_type=zipfile.ZIP_DEFLATED
            info.external_attr=0o100644<<16
            zipf.writestr(info,payload(p))
    with zipfile.ZipFile(path) as z:
        assert z.testzip() is None
        for k,p in files.items():assert z.read(basedir+'/'+k)==payload(p)
    print(filename,len(files),'files',sha(path),flush=True)
    return dict(file=filename,sha256=sha(path),items=len(files),size=path.stat().st_size)

paper={}
def add(p):
    assert p.is_file() and stage in p.resolve().parents,p
    key=str(p.relative_to(stage))
    if key in paper:return
    paper[key]=p
    text=re.sub(r'(?m)(?<!\\)%[^\n]*','',p.read_text())
    for n in re.findall(r'\\(?:input|include)\{([^}]+)\}',text):add(stage/(n if n.endswith('.tex') else n+'.tex'))
add(stage/'candidate-full.tex')
add(stage/'reading-copy.tex')
assert sha(paper['section4-alternative.tex'])==sha(a/'section4-alternative.tex')
assert all('04-rigidity/' not in p for p in paper)
paper['companion.aux']=stage/'companion.aux'
paper['local-first-integrals.tex']=a/'local-first-integrals.tex'
paper['report.tex']=out.parent/'report'/'report.tex'
paper['研究报告.md']=a/'研究报告.md'
paper['研究报告.pdf']=dest/'研究报告.pdf'
for name in ['candidate-full','section4-alternative','local-first-integrals']:
    paper[name+'.pdf']=dest/(name+'.pdf')
paper['README.md']="""# Research copies

Compile candidate-full.tex for the integrated manuscript with the sequence proof.
Two transitions in Sections 1 and 3 were adjusted. The bibliography omits
four entries cited only by the original Section 4.
Compile reading-copy.tex for the short version. Its external references use
companion.aux from this build and point to candidate-full.pdf. Keep both PDFs
together. The reading copy is distributed as section4-alternative.pdf.

Compile local-first-integrals.tex for the separate proof via simultaneous
trajectories. That note uses its own numbering. Its Corollary 5.1 is Theorem
1.3 of the manuscript. It needs no equidistribution existence theorem.

Use pdfLaTeX with restricted shell escape until references stabilize.
The Chinese report is supplied as Markdown and as report.tex. Compile the
latter with XeLaTeX, xeCJK and the Fandol fonts. Its PDF is 研究报告.pdf.
This is an isolated research proposal. The project manuscript is unchanged.
"""
pstats=create('paper-source.zip','manuscript',paper)
leanfiles=[*sorted((f/'Grassmannian').rglob('*.lean')),f/'Grassmannian.lean',
         f/'lean-toolchain',f/'lake-manifest.json',f/'lakefile.toml',f/'README.md',
         f/'tools/verify.py',f/'tools/Graph.lean',f/'tools/Statements.lean']
lean={str(q.relative_to(f)):q for q in leanfiles}
for q in ['CheckAlternative.lean','StatementAudit.lean','PureReplay.lean','Replay.lean',
          'NoWidth.lean','Downstream.lean','LocalIntegralAudit.lean','GeodesicSourceTranslation.lean','DistributionAudit.lean','LowModeAudit.lean']:
    lean['audit/'+q]=v/q
lean['ALTERNATIVE.md']="""# Theorem 1.3

The retained README describes the historical entries. The new unconditional
entry is Grassmannian.theorem13_alternative. With the pinned dependencies
available, run the following in this directory.

    lake build
    lake env lean audit/CheckAlternative.lean
    lake env lean audit/StatementAudit.lean
    lake env lean audit/PureReplay.lean
    lake env lean audit/LocalIntegralAudit.lean
    lake env lean audit/DistributionAudit.lean
    lake env lean audit/LowModeAudit.lean
    python3 tools/verify.py --no-build --out /tmp/grassmannian-verify

The repository verifier still reports on the old four declarations. The
original theorem13 has eight open literature inputs. The short
theorem13_via_liStaffa has one. Both theorem13_alternative and the independent
deduction theorem13_via_distributions use only the standard foundation. They
share the local rigidity theorem. The second proof also treats arbitrary
common projected probabilities on orientable and nonorientable surfaces.
LowModeAudit checks a separate proof of the two-sided, complex regularity
statement on connected surfaces against the original wider registration.
The dependency lock and source are included. Upstream caches are not included.
"""
lstats=create('lean-sources.zip','formalization',lean)
def text(p):
    return subprocess.check_output(['pdftotext','-layout',str(p),'-'])
tests=[]
if args.package_only:
    (out/'results.json').write_text(json.dumps(dict(paper=pstats,lean=lstats,check=tests,
        note="Bundled from current build logs. No second TeX pass."),indent=2)+'\n')
    raise SystemExit(0)
with tempfile.TemporaryDirectory(prefix='paper-bundle-') as folder:
    with zipfile.ZipFile(dest/'paper-source.zip') as z:z.extractall(folder)
    work=Path(folder)/'manuscript'
    for name in ['candidate-full','reading-copy','local-first-integrals','report']:
        engine='xelatex' if name=='report' else 'pdflatex'
        env=dict(os.environ)
        if engine=='xelatex':env.update(XDG_CACHE_HOME=str(work), TEXMFVAR=str(work/'texmf-var'))
        old=None
        for n in range(1,7):
            p=subprocess.run([engine,'-interaction=nonstopmode','-halt-on-error','-file-line-error',
                '-shell-restricted',name+'.tex'],cwd=work,env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
            shutil.copyfile(work/(name+'.log'),out/(name+'.log'))
            if p.returncode:raise RuntimeError(p.stdout.decode(errors='replace')[-1200:])
            new=tuple(sha(work/(name+'.'+ext)) for ext in ['aux','out','toc'] if (work/(name+'.'+ext)).is_file())
            if new==old:break
            old=new
        else:raise RuntimeError(name+' did not stabilize')
        log=(out/(name+'.log')).read_text(errors='replace')
        assert not re.findall(r'(?m)^.*(?:Warning:|Overfull |Underfull |Missing character:|multiply defined|undefined references|^! ).*$',log)
        slug={'reading-copy':'section4-alternative','report':'研究报告'}.get(name,name)
        raw=text(work/(name+'.pdf'))
        assert raw==text(dest/(slug+'.pdf')),name
        tests.append(dict(source=name,pdf=slug,pages=raw.count(b'\x0c'),passes=n,text=hashlib.sha256(raw).hexdigest()))
        print('Unpacked build matches',slug,flush=True)
(out/'results.json').write_text(json.dumps(dict(paper=pstats,lean=lstats,check=tests),indent=2)+'\n')

