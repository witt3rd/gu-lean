#!/usr/bin/env python3
"""One-time GUCore migration check. Compare named source blocks; emit Lean API probes.

Run on the migration revision with its Git history. This intentionally recognizes
only the simple single-namespace module format of the pinned sources. It is not a
Lean parser or kernel. Compare the probes on both builds as a separate check.
"""
import argparse
import json
import os
from pathlib import Path
import re
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
FACADES = ['ObserverseSignature', 'Spin77Branching', 'ShiabAudit', 'SteelmanAudit']


def blocks(src):
    src = re.sub(r'/-.*?-/', '', src, flags=re.S)
    starts = re.findall(r'^namespace (\S+)$', src, re.M)
    if not starts:
        if re.search(r'^(?:private )?(def|theorem|structure) ', src, re.M):
            sys.exit('unexpected unnamespaced declaration')
        return
    ns, = starts
    body = src.split('namespace ' + ns + '\n')[1].split('\nend ' + ns)[0]
    for chunk in re.split(r'(?=^(?:private )?(?:def|theorem|structure) )', body, flags=re.M):
        m = re.match(r'(private )?(def|theorem|structure) ([\w.]+)', chunk)
        if m:
            yield ns + '.' + m[3], (m[1], m[2], chunk.strip())


def main():
    os.chdir(ROOT)
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--probes', type=Path, help='new output directory for Lean checks')
    args = parser.parse_args()
    pin = json.loads(Path('registry/provenance.json').read_text())['migration_parent']
    before, after = {}, {}
    for facade in FACADES:
        src = subprocess.check_output(['git', 'show', f'{pin}:GUCore/{facade}.lean']).decode()
        before.update(blocks(src))
    for p in Path('GUCore').rglob('*.lean'):
        for name, decl in blocks(p.read_text()):
            if name in after:
                sys.exit('duplicate: ' + name)
            after[name] = decl
    changed = sorted(k for k in before.keys() | after.keys() if before.get(k) != after.get(k))
    if changed:
        sys.exit('Changed declaration blocks: ' + ', '.join(changed))
    print(f'{len(before)} named source blocks match {pin[:7]} (excluding block comments)')
    if args.probes:
        args.probes.mkdir(parents=True, exist_ok=False)
        for facade in FACADES:
            lines = ['import GUCore.' + facade, 'set_option pp.fullNames true', 'set_option pp.universes true']
            for name, (private, kind, _) in sorted(before.items()):
                if not private and name.startswith('GUCore.' + facade + '.'):
                    lines.append('#check ' + name)
                    if kind == 'theorem':
                        lines.append('#print axioms ' + name)
            (args.probes / (facade + '.lean')).write_text('\n'.join(lines) + '\n')


if __name__ == '__main__':
    main()
