"""Run the previous independent counter with the seven active signatures."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'research'))
import independent
independent.INPUTS[:] = [n for n in independent.INPUTS if not n.endswith(('externalSingularSupport','externalUniqueContinuation'))]
independent.main()
