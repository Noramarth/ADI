#!/usr/bin/env python3
"""Verify ADI P0-R1 package and key safety paths without running code from imported projects."""
from pathlib import Path
from collections import defaultdict
import json,csv,hashlib,sys
base=Path(__file__).resolve().parent
# Can also be copied to repo root for validation after overlay
root=base/'docs'/'adi' if (base/'docs'/'adi').exists() else Path.cwd()/'docs'/'adi'
issues=[]
m=json.loads((root/'MANIFEST.json').read_text())
for i in m['items']:
 p=root/i['file']
 if not p.is_file() or len(p.read_bytes())!=i['bytes'] or hashlib.sha256(p.read_bytes()).hexdigest()!=i['sha256']:
  issues.append('manifest '+i['file'])
j=json.loads((root/'ADI_Implementation_DAG_v1.0.json').read_text()); ns={n['id']:n for n in j['nodes']};assert len(ns)==49
if any(any(d not in ns for d in n['depends_on']) for n in ns.values()):issues.append('missing dependency')
def prerequisites(node):
 seen=set(); todo=list(ns[node]['depends_on'])
 while todo:
  d=todo.pop()
  if d in seen:continue
  seen.add(d);todo+=ns[d]['depends_on']
 return seen
for name,needed in {'W031':['W030','W033'],'W017':['W015','W016'],'W040':['W037'],'W041':['W037'],'W043':['W037'],'W034':['W030','W033','W024']}.items():
 for d in needed:
  if d not in prerequisites(name):issues.append(f'{name} missing transitive gate {d}')
if 'W030' in prerequisites('W028') or 'W033' in prerequisites('W028'):
 issues.append('suspected early ACP gate path')
for n in ns:
 if n in prerequisites(n):issues.append('cycle at '+n)
with (root/'ADI_Traceability_v1.0.csv').open(newline='') as f:r=list(csv.DictReader(f))
if len(r)!=201:issues.append('traceability row count')
print('nodes',len(ns),'edges',sum(len(x['depends_on']) for x in ns.values()),'csv',len(r),'manifest',len(m['items']))
if issues:print('FAILED: '+', '.join(issues));sys.exit(1)
print('PASS: deterministic package and prerequisite checks. NOT a P0/P1 authorization.')
