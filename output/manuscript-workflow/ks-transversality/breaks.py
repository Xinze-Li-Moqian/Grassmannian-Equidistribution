from paper import *
from pypdf import PdfReader
for n in sys.argv[1:]:
 d=N/'checks'/n
 if not (d/'text.txt').is_file():continue
 tr=PdfReader(d/'main.pdf');nd=tr.named_destinations
 print(n,len(tr.pages),warnings(d)[:1],'label mismatch',[(k,v['page'],tr.get_destination_page_number(nd[v['dest']])+1) for k,v in labels(d).items() if v['page']!=tr.get_destination_page_number(nd[v['dest']])+1])
 other=(N/'checks/group/text.txt').read_text().split('\f')
 for i,s in enumerate((d/'text.txt').read_text().split('\f'),1):
  if i not in [25,26,27,28,29,30,31,33,35,37,38,39,40,41,42,43]:continue
  if s==other[i-1]:continue
  ls=' '.join(' '.join(s.strip().splitlines()[1:]).split())
  print('%s %s ... %s'%(i,ls[:15],ls[-40:]))
