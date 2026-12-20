from paper import *
from pypdf import PdfReader
def mismatches(d):
 r=PdfReader(d/'main.pdf')
 nd=r.named_destinations
 return {k:dict(recorded=v['page'],actual=page) for k,v in labels(d).items() if (page:=r.get_destination_page_number(nd[v['dest']])+1)!=v['page']}
if __name__=='__main__':
 path=N/'checks/history/preflight'
 print('Original preflight',mismatches(path))
 print('Current',mismatches(C))
 print('Changed images',[p.name for p in sorted((path/'pages').glob('page-*.png')) if h(p)!=h(C/p.name)])
 print('Layout text identical:',h(C/'text.txt')==h(path/'text.txt'))

