#!/usr/bin/env python3
"""Choose your identifier family, then generate the three-platform Xcode project."""
from pathlib import Path
import argparse
import re
import subprocess
import yaml

ROOT = Path(__file__).resolve().parents[1]


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--bundle-base')
    parser.add_argument('--team')
    parser.add_argument('--app-group', help='Explicit App Group identifier (defaults to group.<bundle-base>)')
    parser.add_argument('--disable-icloud', action='store_true', help='Strip iCloud entitlements and NSUbiquitousContainers from iOS target')
    parser.add_argument('--minimal-ios-extensions', action='store_true', help='Keep only ClashiOSExtension (Packet Tunnel) and omit Controls/Share extensions')
    parser.add_argument('--enable-increased-memory', action='store_true', help='Add com.apple.developer.kernel.increased-memory-limit to ClashiOSExtension')
    args = parser.parse_args()

    path = ROOT / 'apple/ClashClient/project.yml'
    project = yaml.safe_load(path.read_text())
    base = project['settings']['base']
    old = base['CLASH_BUNDLE_BASE']
    new = args.bundle_base or old
    if not re.fullmatch(r'[A-Za-z0-9]+(?:[.-][A-Za-z0-9]+)+', new):
        raise ValueError('Invalid bundle base')
    if args.team is not None:
        if not re.fullmatch(r'[A-Z0-9]{10}|', args.team):
            raise ValueError('Invalid team identifier')
        base['CLASH_DEVELOPMENT_TEAM'] = args.team

    base['CLASH_BUNDLE_BASE'] = new
    project['options']['bundleIdPrefix'] = new

    app_group = (args.app_group or '').strip()
    if app_group:
        if not re.fullmatch(r'group\.[A-Za-z0-9]+(?:[.-][A-Za-z0-9]+)+', app_group):
            raise ValueError('Invalid app group identifier')
        base['CLASH_APP_GROUP'] = app_group

    targets = project.get('targets', {})
    ios_target = targets.get('ClashiOS', {})
    ios_ext_target = targets.get('ClashiOSExtension', {})

    if args.disable_icloud:
        info_props = ios_target.get('info', {}).get('properties', {})
        info_props.pop('NSUbiquitousContainers', None)
        info_props['ClashICloudDisabled'] = True
        ent_props = ios_target.get('entitlements', {}).get('properties', {})
        for key in (
            'com.apple.developer.icloud-services',
            'com.apple.developer.icloud-container-identifiers',
            'com.apple.developer.ubiquity-container-identifiers',
        ):
            ent_props.pop(key, None)

    if args.minimal_ios_extensions:
        deps = ios_target.get('dependencies', [])
        ios_target['dependencies'] = [
            dep for dep in deps
            if dep.get('target') not in ('ClashControlsExtension', 'ClashShareExtension')
        ]

    if args.enable_increased_memory:
        ext_ent = ios_ext_target.get('entitlements', {}).get('properties', {})
        ext_ent['com.apple.developer.kernel.increased-memory-limit'] = True

    # Generated identifier files contain constants only, shared by all targets.
    identifiers = [
        'apple/ClashClient/Shared/ClashAppIdentifiers.swift',
        'apple/ClashClientKit/Sources/ClashClientKit/ClashClientKitIdentifiers.swift',
    ]
    for relative in identifiers:
        p = ROOT / relative
        text = p.read_text()
        if app_group:
            text = text.replace(f'group.{old}', app_group)
        text = text.replace(old, new)
        p.write_text(text)

    path.write_text(yaml.safe_dump(project, sort_keys=False, allow_unicode=True))
    subprocess.run(['xcodegen', 'generate', '--spec', str(path)], cwd=ROOT, check=True)
    from build_cli import build
    build(new)


if __name__ == '__main__':
    main()
