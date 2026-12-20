from paper import *
import xml.etree.ElementTree as ET
def lines(v,it):
 tree=ET.fromstring(re.sub(r'[\x00-\x08\x0b\x0c\x0e-\x1f]','\ufffd',(N/v/'bbox.html').read_text()))
 pages=tree.findall('.//{*}page')
 for p in it:
  items=sorted([(float(w.attrib['yMin']),float(w.attrib['yMax']),float(w.attrib['xMin']),w.text or '') for w in pages[p-1].findall('.//{*}word') if 62<=float(w.attrib['yMin'])<=720],key=lambda t:t[0])
  groups=[]
  for t in items:
   if not groups or t[0]-groups[-1][0]>6:groups.append([t[0],t[1],[]])
   groups[-1][1]=max(groups[-1][1],t[1])
   groups[-1][2].append(t[2:])
  print(v,p)
  print('\n'.join(str(int(a))+'-'+str(int(b)+1)+' '+' '.join(t[-1] for t in sorted(w))[:25] for a,b,w in groups))
if __name__=='__main__':
 for d in ('base','final'):lines(d,map(int,sys.argv[1:]))

