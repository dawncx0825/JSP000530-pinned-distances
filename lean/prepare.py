"""Fetch a pinned source dependency, with no changes to its Lean files."""
import hashlib
import json
from pathlib import Path
import subprocess

COMMIT = '3456562bf6997ea7fb9ecf439e1670c872ece665'
URL = 'https://github.com/1337isnot1337/solved-conjectures.git'
RECEIPT = 'results/erdos-general-position-pinned-distances/verification/complete/receipt.json'
base = Path(__file__).resolve().parent / '.lake' / 'upstream'

def git(*args):
    return subprocess.check_output(['git', *args], cwd=base, text=True).strip()

if not base.exists():
    base.mkdir(parents=True)
    git('init', '-q')
    git('remote', 'add', 'origin', URL)
    git('fetch', '--depth=1', '--filter=blob:none', 'origin', COMMIT)
    git('sparse-checkout', 'init', '--no-cone')
    git('sparse-checkout', 'set', '--no-cone', '/lean/Conjectures/ErdosPinned*.lean',
        '/' + RECEIPT)
    git('checkout', '--detach', COMMIT)
if git('rev-parse','HEAD') != COMMIT or git('remote','get-url','origin') != URL:
    raise RuntimeError('Unexpected checkout in .lake/upstream')
receipt = json.loads(git('show',COMMIT + ':' + RECEIPT))
hashes = receipt['source_sha256']
paths = {str(f.relative_to(base)) for f in (base/'lean/Conjectures').glob('*.lean')}
if len(hashes) != 150 or paths != set(hashes):
    raise RuntimeError('Unexpected proof module list')
for name, digest in hashes.items():
    if hashlib.sha256((base/name).read_bytes()).hexdigest() != digest:
        raise RuntimeError('Source mismatch: ' + name)
print('Verified',len(hashes),'Lean sources at', COMMIT)
