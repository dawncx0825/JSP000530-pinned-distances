"""Index the actual imports of the two Lean targets and test the paper map."""
from pathlib import Path
import hashlib
import re
from graphlib import TopologicalSorter

root = Path(__file__).resolve().parents[1]
lib = root/'lean'
sources = {'.'.join(f.relative_to(lib).with_suffix('').parts): f for f in
           list(lib.glob('*.lean'))+list((lib/'Conjectures').glob('*.lean'))}
graph = {}
for name, path in sources.items():
    imports = re.findall(r'^import (\S+)',path.read_text(),re.M)
    graph[name] = {m for m in imports if m in sources}
    for m in set(imports) - graph[name]:
        if m.split('.')[0] != 'Mathlib':
            raise ValueError(f'unexpected external import {m} in {path.name}')

def closure(*modules):
    seen = set()
    stack = list(modules)
    while stack:
        m = stack.pop()
        if m not in seen:
            stack.extend(graph[m])
            seen.add(m)
    return seen

included = closure('Solution')
if len(included) != 152 or closure('Audit','CheckBoth') != set(sources):
    raise ValueError('unexpected import closure')
rows = ['module\tfile\trole\tlines\tsha256\tproject_imports']
for m in TopologicalSorter({k:sorted(graph[k]) for k in sorted(graph)}).static_order():
    p = sources[m]
    role = 'Solved Conjectures' if m.startswith('Conjectures.') else (
        'local proof' if m in included else 'local check')
    rows.append('\t'.join([m,str(p.relative_to(root)),role,str(len(p.read_text().splitlines())),
        hashlib.sha256(p.read_bytes()).hexdigest(),','.join(sorted(graph[m])) or '-']))
(root/'paper/Dependencies.tsv').write_text('\n'.join(rows)+'\n')
doc=root/'paper/ProofMap.md'
anchors=0
for label,file,num in re.findall(r'\[([^\]]+)\]\(([^()]+\.lean)#L(\d+)',doc.read_text()):
    line=(doc.parent/file).read_text().splitlines()[int(num)-1]
    if not re.search(r'\b(?:def|theorem|lemma)\s+(?:\w+\.)*'+re.escape(label.split()[0])+r'\b',line):
        raise ValueError((label,file,num,line))
    anchors+=1
print('Solution closure:',len(included),'project modules')
print('Audit and CheckBoth closure:',len(sources),'project modules')
print('Checked proof-map declaration anchors:',anchors)
