"""Build the sharp variant in isolation, outside the active library."""
from pathlib import Path
import os, tempfile, subprocess, time, resource
here=Path(__file__).resolve().parent
base=here.parents[1]/'formalization'
with tempfile.TemporaryDirectory() as tmp:
    env=dict(os.environ,LEAN_PATH=tmp+os.pathsep+os.environ.get('LEAN_PATH',''),LEAN_NUM_THREADS='2')
    def run(*args):
        out=subprocess.check_output(['lake','env','lean',*args],cwd=base,env=env,text=True)
        print(out,flush=True)
        assert 'sorryAx' not in out
    start=time.monotonic()
    run(f'--root={here}', '-o', Path(tmp)/'Sharp.olean',here/'Sharp.lean')
    print('seconds',time.monotonic()-start,'peakChildRSS',resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss)
    run(here/'Count.lean')
