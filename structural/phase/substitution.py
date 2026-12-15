"""Run from any directory inside the independent checkout, after building dependencies."""
from pathlib import Path
import os
import resource
import subprocess
import tempfile
import time

src = Path(__file__).resolve().parent
root = src.parents[1] / 'formalization'
env = dict(os.environ, LEAN_NUM_THREADS='1')
with tempfile.TemporaryDirectory() as output:
    env['LEAN_PATH'] = output + os.pathsep + env.get('LEAN_PATH','')
    for module in ('Phase', 'Decay', 'Substitution', 'Summation', 'Integrated'):
        start = time.monotonic()
        subprocess.run(['lake','env','lean',f'--root={src}', '-o', f'{output}/{module}.olean',
                        str(src/f'{module}.lean')],cwd=root,env=env,check=True)
        peak = resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss
        print(f'{module}: elapsed={time.monotonic()-start:.2f}s peakChildRSS_so_far={peak}',flush=True)
    subprocess.run(['lake','env','lean',str(src/'SubstitutionCheck.lean')],cwd=root,env=env,check=True)
