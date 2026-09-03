#!/usr/bin/env python3

import json
import subprocess
import os

data = {}

# text to display current project:
project = ""
# directory to get markdown todos from
directory = "home/user/Documents"

try:
    os.path.isdir(directory)
except (KeyError, Exception):
    data['text'] = 'directory not found'

# todo: add extra case for done todos (- [x])
# find directory -type f -mtime -30 -not -path "*/.obsidian/*" -print0 | xargs -0 grep -Rhe "\\- \\[[x| ]\\]"
todos = subprocess.run(
    ['grep', '-Rhe', '- \\[[x| ]\\]', directory, '--exclude-dir=.obsidian'],
    capture_output=True,
    text=True
)

todo_arr = todos.stdout.splitlines()
todos = [x for x in todo_arr if "- [ ]" in x]
dones = [x for x in todo_arr if "- [x]" in x]

data['text'] = f"{project}: <span color='#83a598'>{len(todos)} ◌</span> / <span color='#fabd2f'>{len(dones)} ✓</span>"

print(json.dumps(data))