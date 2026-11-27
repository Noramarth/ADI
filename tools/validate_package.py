#!/usr/bin/env python3
"""Offline ADI P0 source-package sanity checks; never changes files."""
from pathlib import Path
import csv, hashlib, json, sys
root=Path(__file__).resolve().parent.parent
docs=root/'docs'/'adi'
issues=[]
manifest=json.loads((docs/'MANIFEST.json').read_text(encoding='utf-8'))
for item in manifest['items']:
    p=docs/item['file']
    if not p.is_file():
        issues.append(f"MISSING: {p.name}")
        continue
    data=p.read_bytes()
    if len(data)!=item['bytes'] or hashlib.sha256(data).hexdigest()!=item['sha256']:
        issues.append(f"BAD SHA / SIZE: {p.name}")
print(f"Manifest: {len(manifest['items'])} items checked")
dag=json.loads((docs/'ADI_Implementation_DAG_v1.0.json').read_text(encoding='utf-8'))
nodes=dag['nodes']; ids={n['id'] for n in nodes}
if len(ids)!=len(nodes): issues.append('DAG duplicate node IDs')
for n in nodes:
    for dep in n.get('depends_on', []):
        if dep not in ids: issues.append(f"DAG {n['id']} unknown dependency: {dep}")
byid={n['id']:n for n in nodes}
seen=set(); active=set()
def visit(x):
    if x in active:
        issues.append('DAG cycle at '+x); return
    if x in seen: return
    active.add(x)
    for d in byid[x].get('depends_on', []):
        if d in byid: visit(d)
    active.remove(x); seen.add(x)
for x in ids: visit(x)
if len(nodes)!=49: issues.append(f'DAG expected 49 nodes, observed {len(nodes)}')
print(f'DAG: {len(nodes)} nodes; {sum(len(x.get("depends_on", [])) for x in nodes)} edges; cycle checks complete')
with (docs/'ADI_Traceability_v1.0.csv').open(newline='',encoding='utf-8') as f: rows=list(csv.DictReader(f))
if len(rows)!=201: issues.append(f'Traceability expected 201 rows, observed {len(rows)}')
print(f'Traceability: {len(rows)} data rows')
text=(docs/'ADI_Master_Architecture_Execution_Spec_v1.0.md').read_text(encoding='utf-8')
for token in ('ADI-T014','ADI-T015','W049','ARCHITECTURE_FREEZE_REVIEW'):
    if token not in text: issues.append('Missing master token '+token)
print('Audit warning: Markdown conversion may contain residual LaTeX tokens; review with Codex during P0.')
if issues:
    for issue in issues: print('ERROR: '+issue, file=sys.stderr)
    sys.exit(1)
print('PASS: deterministic package integrity checks only (NOT an architecture certification).')
