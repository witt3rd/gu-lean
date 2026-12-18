#!/usr/bin/env python3
"""Validate GU provenance and list registered consequences, never inferred verdicts."""
import argparse
import json
import os
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[1]
LAYERS = {
    'Foundations': {'Foundations'},
    'Sources': {'Foundations', 'Sources'},
    'Audits': {'Foundations', 'Sources', 'Audits'},
    'Reconstructions': {'Foundations', 'Sources', 'Reconstructions'},
    'Extensions': {'Foundations', 'Sources', 'Reconstructions', 'Extensions'},
}
LAYERS['Correspondence'] = set(LAYERS) | {'Correspondence'}


def require(ok, message):
    if not ok:
        sys.exit(message)


def check_imports(branches):
    for path in Path('GUCore').rglob('*.lean'):
        if path.parent == Path('GUCore'):
            continue  # compatibility facades at the root
        layer = path.parts[1]
        require(layer in LAYERS, f'unknown provenance layer: {path}')
        if layer == 'Reconstructions':
            require(path.parts[2] in branches, f'unregistered variant: {path}')
        for name in re.findall(r'^\s*(?:public\s+)?import\s+(GUCore[.\w]*)', path.read_text(), re.M):
            parts = name.split('.')
            require(len(parts) >= 3 and parts[1] in LAYERS[layer], f'{path}: invalid import {name}')
            if layer in {'Sources', 'Reconstructions'} and parts[1] == layer:
                require(parts[2] == path.parts[2], f'{path}: cross-branch import {name}')


def main():
    os.chdir(ROOT)
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('id', nargs='?', help='finding or claim ID for impact trace')
    args = parser.parse_args()
    reg = json.loads(Path('registry/provenance.json').read_text())
    text = Path('docs/CORRESPONDENCE_REGISTER.md').read_text()
    findings, claims = reg['findings'], reg['claims']
    require(set(re.findall(r'^### ([A-Z]+-\d+(?:-R\d+)?) ', text, re.M)) == set(findings),
            'register IDs do not match the index')
    edges = {key: [] for key in [*claims, *findings]}
    branches = set()
    for key, (source, locator) in claims.items():
        require(source in reg['sources'] and locator, f'unknown source or locator: {key}')
    for key, finding in findings.items():
        require(finding['claims'] and set(finding['claims']) <= claims.keys(), f'bad claims: {key}')
        require(finding['classification'] in {'reconstruction-failure', 'argument-failure', 'conclusion-refuted'}, key)
        require(finding['review'] and finding['evidence'], f'missing evidence or review: {key}')
        if 'parent' in finding:
            parent = finding['parent']
            require(parent in findings and key.startswith(parent + '-R'), f'bad parent: {key}')
            branches.add(finding['branch'])
            edges[parent].append((key, 'variant', 'alternative, not a source correction'))
        edges[key].extend((c, 'scope', 'claim under review') for c in finding['claims'])
    for start, end, kind, reason in reg['dependencies']:
        require(start in edges and end in edges and kind and reason, f'bad edge {start} -> {end}')
        edges[start].append((end, kind, reason))
    check_imports(branches)
    print(f'{len(claims)} claims, {len(findings)} register entries; index and layered imports OK')
    if args.id:
        require(args.id in edges, f'unknown ID: {args.id}')
        print('Review paths only; not automatic invalidations.')
        todo, seen = [args.id], set()
        while todo:
            key = todo.pop()
            if key in seen:
                continue
            seen.add(key)
            for target, kind, why in edges[key]:
                print(f'{key} -> {target} [{kind}] {why}')
                todo.append(target)


if __name__ == '__main__':
    main()
