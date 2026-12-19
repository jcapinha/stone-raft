---
name: workbench
description: Open this instrument's page in the local daisy-workbench (3D model, next Linear tasks, parts list), starting its server if needed. Use when João types /workbench or asks to open the workbench.
---

Run this and tell João the line it prints:

```bash
bash "$CLAUDE_PROJECT_DIR/.claude/hooks/open-workbench.sh" --force
```

It is the same script as the SessionStart hook in `.claude/settings.json`. It finds daisy-workbench (`$DAISY_WORKBENCH_DIR`, then `../daisy-workbench`, then `~/audio_experiments/daisy-workbench`), starts `serve.py` on 127.0.0.1:8484 if it isn't running, and opens the page in the browser (the Windows browser under WSL).

If it says the workbench was not found, tell João to clone `jcapinha/daisy-workbench` next to this repo, or set `DAISY_WORKBENCH_DIR` in `~/.bashrc`. If serve.py did not start, show him the last lines of the log it names.
