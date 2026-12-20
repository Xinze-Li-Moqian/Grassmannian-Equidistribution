from paper import *
import xml.etree.ElementTree as ET
for d,nums in [(B,[7,10,17,18,30,33,38]),(F,[6,7,10,18,30,34,38,39])]:
 tt=ET.fromstring(re.sub(r'[\x00-\x08\x0b\x0c\x0e-\x1f]','\ufffd',(d/'bbox.html').read_text()))
 for i in nums:
  p=tt.findall('.//{*}page')[i-1]
  words=sorted((float(w.get('yMin')),float(w.get('xMin')),w.text or '') for w in p.findall('.//{*}word'))
  lines=[]
  for y,x,t in words:
   if not lines or y>lines[-1][0]+5:lines.append([round(y),[]])
   lines[-1][1].append((x,t))
  print(d.name,i)
  print('/'.join(str(y)+' '+v[:32] for y,a in lines if len(re.sub('[^a-z]','',' '.join(t for _,t in a)))>8 and (v:=' '.join(t for _,t in sorted(a))) and (i not in (17,18,7,6,33,34,38,39) or (i in (17,7,6,39) and y>434 or i in (18,34) and y<(200 if d==B or i==34 else 605) or i==33 and y>300 or i==38 and (y>505 if d==F else y>60))) ))

