#!/usr/bin/env python3
"""Build the pinned public SDK and materialize the pinned Adapter sources."""
from pathlib import Path
import argparse
import hashlib
import json
import os
import plistlib
import shutil
import subprocess

ROOT=Path(__file__).resolve().parents[1]

SLICE_PLATFORMS={
    'ios-device':{('ios','')},
    'ios-simulator':{('ios','simulator')},
    'ios':{('ios',''),('ios','simulator')},
    'macos':{('macos','')},
    'tvos-device':{('tvos','')},
    'tvos-simulator':{('tvos','simulator')},
    'tvos':{('tvos',''),('tvos','simulator')},
}

def expected_slices(slices_arg):
    if not slices_arg:
        return {('ios',''),('ios','simulator'),('tvos',''),('tvos','simulator'),('macos','')}
    out=set()
    for tok in slices_arg.split(','):
        tok=tok.strip()
        if not tok: continue
        if tok not in SLICE_PLATFORMS:
            raise ValueError(f'Unknown slice token: {tok}')
        out.update(SLICE_PLATFORMS[tok])
    return out

def run(*args, cwd=ROOT, env=None):
    subprocess.run(args,cwd=cwd,env=env,check=True)

def checkout(name, pin):
    path=ROOT/'.build/dependencies'/name
    if not path.exists():
        path.parent.mkdir(parents=True,exist_ok=True)
        run('git','clone',pin['repository'],str(path))
    remote=subprocess.check_output(['git','remote','get-url','origin'],cwd=path,text=True).strip()
    if remote!=pin['repository']: raise RuntimeError('Unexpected dependency origin')
    if subprocess.check_output(['git','status','--porcelain','--untracked-files=no'],cwd=path):
        raise RuntimeError('Dependency checkout contains changes')
    run('git','fetch','origin',pin['revision'],cwd=path)
    run('git','checkout','--detach',pin['revision'],cwd=path)
    return path

def inventory(path):
    return {str(p.relative_to(path)):('link:'+os.readlink(p) if p.is_symlink() else hashlib.sha256(p.read_bytes()).hexdigest())
            for p in sorted(path.rglob('*')) if p.is_file() or p.is_symlink()}

def verify_sdk(sdk, revision, want_slices):
    manifest=plistlib.loads((sdk/'Info.plist').read_bytes())
    slices=manifest['AvailableLibraries']
    actual={(x['SupportedPlatform'],x.get('SupportedPlatformVariant','')) for x in slices}
    if actual!=want_slices:
        raise RuntimeError(f'Expected Apple SDK slices {sorted(want_slices)}, got {sorted(actual)}')
    for entry in slices:
        resources=sdk/entry['LibraryIdentifier']/'Clash.framework/Versions/A/Resources'
        info_path=resources/'ClashBuildInfo.json'
        info=json.loads(info_path.read_text())
        if info['sourceRevision']!=revision or info['sourceDirty'] or info['internalDiagnostics'] or info['debugBuild']:
            raise RuntimeError('SDK provenance does not match public source build')

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--slices',default='',help='Optional Apple slice filter (e.g. ios-device, ios, macos)')
    args=parser.parse_args()
    want_slices=expected_slices(args.slices)

    lock=json.loads((ROOT/'Dependencies.lock.json').read_text())
    kernel=checkout('kernel',lock['kernel']);adapter=checkout('adapter',lock['adapter'])
    sdk=kernel/'Clash.xcframework';receipt=kernel.parent/'sdk-inventory.json'
    reuse=sdk.exists() and receipt.exists() and json.loads(receipt.read_text())==inventory(sdk)
    if not reuse:
        if sdk.exists(): shutil.rmtree(sdk)
        bins=ROOT/'.build/bin';bins.mkdir(parents=True,exist_ok=True)
        env=dict(os.environ,GOBIN=str(bins),PATH=str(bins)+os.pathsep+os.environ['PATH'])
        for tool in ('gomobile','gobind'): run('go','install',lock[tool],env=env)
        if args.slices:
            run('go','run','./cmd/build_libbox','-target','apple','-slices',args.slices,cwd=kernel,env=env)
        else:
            run('make','lib_apple',cwd=kernel,env=env)
        verify_sdk(sdk,lock['kernel']['revision'],want_slices)
        receipt.write_text(json.dumps(inventory(sdk),sort_keys=True))
    verify_sdk(sdk,lock['kernel']['revision'],want_slices)
    target=ROOT/'Clash.xcframework'
    if target.exists() or target.is_symlink():
        if not target.is_symlink() or target.resolve()!=sdk.resolve(): raise RuntimeError('Refusing to replace SDK')
    else: target.symlink_to(sdk.relative_to(ROOT),target_is_directory=True)
    vendor=ROOT/'Vendor/ClashAdapter/Sources/ClashAdapter';vendor.mkdir(parents=True,exist_ok=True)
    for source in (adapter/'Sources/ClashAdapter').glob('*.swift'):
        dest=vendor/source.name
        if dest.exists() and dest.read_bytes()!=source.read_bytes(): raise RuntimeError('Adapter has local modifications')
        shutil.copyfile(source,dest)
    shutil.copyfile(adapter/'LICENSE',vendor.parent.parent/'LICENSE')
    print('Public dependencies verified. Run python3 scripts/configure.py, then build an app scheme.')

if __name__=='__main__':main()
