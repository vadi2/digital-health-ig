import sys, xml.etree.ElementTree as ET, collections
ns={'f':'http://hl7.org/fhir'}
t=ET.parse(sys.argv[1]); rows=[]
for oo in t.getroot().iterfind('.//f:OperationOutcome',ns):
    fe=oo.find("f:extension[@url='http://hl7.org/fhir/StructureDefinition/operationoutcome-file']/f:valueString",ns)
    fn=fe.get('value') if fe is not None else ''
    for i in oo.iterfind('f:issue',ns):
        sev=i.find('f:severity',ns).get('value')
        mid=i.find("f:extension[@url='http://hl7.org/fhir/StructureDefinition/operationoutcome-message-id']/f:valueCode",ns)
        ex=i.find('f:expression',ns); tx=i.find('f:details/f:text',ns)
        rows.append((sev,fn,ex.get('value') if ex is not None else '',mid.get('value') if mid is not None else '',(tx.get('value') if tx is not None else '').replace('\n',' ')))
print(collections.Counter(r[0] for r in rows), file=sys.stderr)
order={'fatal':0,'error':1,'warning':2,'information':3}
for r in sorted(rows,key=lambda r:(order.get(r[0],9),r[1],r[2],r[4])):
    if r[0] in sys.argv[2].split(','): print('\t'.join(r))
