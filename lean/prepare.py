"""Verify the complete, bundled Solved Conjectures dependency without networking."""
from pathlib import Path
import hashlib, json
edits = json.loads((Path(__file__).parent/"module-edits.json").read_text())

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
    data = (root/name).read_bytes()
    if name.endswith('.lean'):
        lines = data.decode().splitlines(True)
        for start, new, old in reversed(edits.get(Path(name).name, [])):
            if lines[start:start+len(new)] != new:
                raise RuntimeError('Module edit mismatch: ' + name)
            if old:
                if [s.removeprefix('private ') for s in old] != new:
                    raise RuntimeError('Unexpected visibility edit')
            elif not all(s.startswith('public import Mathlib.') for s in new):
                raise RuntimeError('Unexpected import')
            lines[start:start+len(new)] = old
        data = ''.join(lines).encode()
        if not data.startswith(b'module\n') or data.count(b'\n\n@[expose] public section\n') != 1:
            raise RuntimeError('Unexpected module port: ' + name)
        imports, body = data[7:].split(b'\n\n@[expose] public section\n', 1)
        data = imports.replace(b'public import ', b'import ') + body
    if hashlib.sha256(data).hexdigest() != digest:
        raise RuntimeError('Source mismatch: ' + name)
print('Verified 150 Lean modules after reversing the module header edits, manuscript and license from', COMMIT)
