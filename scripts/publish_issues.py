"""Publish reviewed backlog entries; dry-run unless --apply is passed."""
import argparse, json, subprocess
from pathlib import Path
p=argparse.ArgumentParser(); p.add_argument('--repo',required=True); p.add_argument('--apply',action='store_true'); a=p.parse_args()
items=json.loads((Path(__file__).resolve().parents[1]/'docs/issues.json').read_text())
for item in items:
    body=f"Area: `{item['path']}`\n\nAcceptance criteria: {item['criteria']}\n\nVerify current behavior before making changes."
    print(item['title'], flush=True)
    if a.apply:
        subprocess.run(['gh','issue','create','--repo',a.repo,'--title',item['title'],'--body',body,'--label',item['label']],check=True)
