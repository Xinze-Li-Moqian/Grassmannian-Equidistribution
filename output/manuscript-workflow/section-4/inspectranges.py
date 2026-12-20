from paper import *
import xml.etree.ElementTree as ET
def lines(v,it):
 tree=ET.fromstring(re.sub(r'[\x00-\x08\x0b\x0c\x0e-\x1f]','\ufffd',(N/v/'bbox.html').read_text()))
 pages=tree.findall('.//{*}page')
 for p,start,end in it:
  items=sorted([(float(w.attrib['yMin']),float(w.attrib['yMax']),float(w.attrib['xMin']),w.text or '') for w in pages[p-1].findall('.//{*}word') if start-1<=float(w.attrib['yMin'])<=end+2],key=lambda t:t[0])
  groups=[]
  for t in items:
   if not groups or t[0]-groups[-1][0]>5:groups.append([t[0],t[1],[]])
   groups[-1][1]=max(groups[-1][1],t[1])
   groups[-1][2].append(t[2:])
  print(v,p)
  for a,b,w in groups:
   s=' '.join(t[-1] for t in sorted(w))
   print(str(int(a))+'-'+str(int(b)),s[:21],s[-16:] if len(s)>38 else '')
if __name__=='__main__':
 lines('base',[(16,342,505),(17,646,720),(20,414,724),(22,600,688),(26,617,723),(29,112,201),(30,115,180)])
 lines('final',[(16,550,700),(18,443,500),(21,406,511),(23,450,599),(29,95,203),(33,65,150)])
