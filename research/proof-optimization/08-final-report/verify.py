"""Check the independent release from a clean directory. No writes to the official manuscript."""
from pathlib import Path
import subprocess as sp
import tempfile, zipfile, hashlib, shutil, json, re, sys, collections
report=Path(__file__).resolve().parent
root=report.parent
paper=root/"07-optimized-manuscript"
frozen=root/"00-baseline"
archive=report/"optimized-source.zip"
sources=[f for f in sorted(paper.rglob('*')) if f.is_file() and f.suffix in ('.sty','.tex','.md') and 'build' not in f.parts]
assert all(f.is_relative_to(paper) and not f.is_symlink() for f in sources)
def digest(b): return hashlib.sha256(b).hexdigest()
def cmd(args,folder):
    r=sp.run(args,cwd=folder,stderr=sp.STDOUT,stdout=sp.PIPE)
    if r.returncode: raise RuntimeError(r.stdout.decode(errors="replace")[-1900:])
    return r.stdout
def texcount(folder,f):
    s=cmd(['texcount','-inc','-sum','-total',f],folder).decode()
    return {k:int(v) for k,v in re.findall(r'^(.+?): (\d+)$',s,re.M)}
def words(path):
    return texcount(path.parent,path.name)
def norm(t):return t.replace('\r','')
def inspect(folder,stem):
    log=(folder/'build'/(stem+'.log')).read_text(errors='replace')
    aux=(folder/'build'/(stem+'.aux')).read_text()
    labels=re.findall(r'\\newlabel\{([^}]+)\}',aux)
    bib=re.findall(r'\\bibcite\{([^}]+)\}',aux)
    cites={x for k in re.findall(r'\\citation\{([^}]+)\}',aux) for x in k.split(',')}
    dup=lambda lst:sorted(x for x,n in collections.Counter(lst).items() if n>1)
    return {'warnings':[s for s in log.splitlines() if re.search(r'Warning|Overfull|Underfull|^!|^.+\.tex:\d+: ',s)],
        'label_count':len(labels),'duplicate_labels':dup(labels),'references':len(bib),
        'duplicate_keys':dup(bib),'unused':sorted(set(bib)-cites),'missing':sorted(cites-set(bib)),
        'keys':sorted(bib)}
def text(pdf):
    return cmd(['pdftotext','-layout',str(pdf),'-'],pdf.parent)
def pages(pdf):
    return int(re.search(rb'Pages:\s*(\d+)',cmd(['pdfinfo',str(pdf)],pdf.parent)).group(1))
def section_stats(folder,stem):
    # Measure the sources loaded by each section, including nested inputs.
    parts=collections.defaultdict(list)
    for name in re.findall(r'\\input\{(sections/(\d+)[^}]+)\}',(folder/(stem+'.tex')).read_text()):
        parts[name[1]].append(name[0])
    result={}
    for n,files in parts.items():
        tex='\n'.join('\\input{'+f+'}' for f in files)
        (folder/'measure-part.tex').write_text(tex+'\n')
        result[n]=texcount(folder,'measure-part.tex').get('Words in text')
    return result
def check_one(folder,stem,external,is_old=False):
    print('Compiling',folder.name,stem,flush=True)
    transcript=cmd(['latexmk','-pdf','-halt-on-error','-file-line-error','-interaction=nonstopmode','-outdir=build',stem+'.tex'],folder)
    pdf=folder/'build'/(stem+'.pdf')
    checked=inspect(folder,stem)
    checked.update({'pages':pages(pdf),'texcount':texcount(folder,stem+'.tex'),
                    'section_words':section_stats(folder,stem),'text_sha256':digest(text(pdf))})
    if not is_old:
        for field in ['warnings','duplicate_labels','duplicate_keys','unused','missing']:
            assert not checked[field], (stem,field,checked[field])
        built=external/'build'/(stem+'.pdf')
        assert digest(text(built))==checked['text_sha256'],stem
        final=external/(stem+'.pdf')
        shutil.copyfile(built,final)
    else:final=frozen/'reading-copy.pdf'
    assert digest(text(final))==checked['text_sha256'],stem
    checked['pdf_sha256']=digest(final.read_bytes())
    print(stem,checked['pages'],checked['texcount'].get('Words in text'),checked['references'],'OK',flush=True)
    return checked

cmd([sys.executable,str(frozen/'check_snapshot.py')],root)
with zipfile.ZipFile(archive,'w',compression=zipfile.ZIP_DEFLATED) as z:
    for f in sources:z.write(f,str(f.relative_to(paper)))
with tempfile.TemporaryDirectory(prefix='proof-check-',dir='/private/tmp') as tmp:
    t=Path(tmp)
    with zipfile.ZipFile(archive) as z:
        assert z.testzip() is None
        z.extractall(t/'full')
    with zipfile.ZipFile(frozen/'sources-and-history.zip') as z:
        for f in z.namelist():
            if f.startswith('overleaf/') and f.endswith('.tex') and '..' not in Path(f).parts:
                z.extract(f,t)
    old=check_one(t/'overleaf','main',None,True)
    answer={'source_count':len(sources),'archive_sha256':digest(archive.read_bytes()),
      'baseline':old,'full':check_one(t/'full','main',paper),
      'compact':check_one(t/'full/compact','main',paper/'compact')}
    for s in ['angles','distinct','strips']:
        answer[s]=check_one(t/'full/supplements',s,paper/'supplements')
    for key in ('full','compact'):
        row=answer[key]
        row['added_bibliography_keys']=sorted(set(row['keys'])-set(old['keys']))
        row['omitted_bibliography_keys']=sorted(set(old['keys'])-set(row['keys']))
        row['section_word_sum']=sum(row['section_words'].values())
    (report/'checks.json').write_text(json.dumps(answer,ensure_ascii=False,indent=2)+'\n')
files=[archive,report/'checks.json']+[p for p in sorted(paper.rglob('*.pdf')) if 'build' not in p.parts]
(report/'delivery.sha256').write_text(''.join(digest(f.read_bytes())+'  '+str(f.relative_to(root))+'\n' for f in files))
