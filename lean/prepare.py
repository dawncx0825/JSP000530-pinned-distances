"""Verify the complete, bundled Solved Conjectures dependency without networking."""
from pathlib import Path
import hashlib

COMMIT = '3456562bf6997ea7fb9ecf439e1670c872ece665'
HERE = Path(__file__).resolve().parent
root = HERE.parent
lines = (HERE / 'upstream.sha256').read_text().splitlines()
paths = {str(f.relative_to(root)) for f in (HERE / 'Conjectures').glob('*.lean')}
listed = {name: digest for digest, name in (s.split('  ',1) for s in lines)}
if len(paths) != 150 or len(lines) != 152 or set(listed) != paths | {
        'paper/sources/LICENSE', 'paper/sources/ARBITRARY-COLLINEARITIES.md'}:
    raise RuntimeError('Unexpected source list')
for name, digest in listed.items():
    if hashlib.sha256((root/name).read_bytes()).hexdigest() != digest:
        raise RuntimeError('Source mismatch: ' + name)
print('Verified 150 Lean modules, manuscript and license from', COMMIT)
