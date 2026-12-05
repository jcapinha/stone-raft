# Claude instructions

## Shared breadboard (`hardware/`)

`hardware/` is a git submodule: [jcapinha/daisy-breadboard](https://github.com/jcapinha/daisy-breadboard). It holds the Fritzing sketch of the one physical Daisy Seed 3 breadboard shared by stone-raft, 100-solitudes and seeing-pedal. `hardware/fritzing/stone-raft-breadboard.fzz` is the source of truth for what is wired.

- Clone with submodules: `git clone --recursive https://github.com/jcapinha/stone-raft.git`. In an existing clone, run `git submodule update --init`. If `hardware/` is empty, the submodule is not checked out: run that before reading or editing anything there.
- Any change to the breadboard (a part added, removed, moved, rewired or changed in value) must be reflected in the Fritzing sketch in `hardware/`, as part of the same work as the firmware or docs change that needs it. Don't leave the sketch out of date.
- To change it: commit and push inside `hardware/` first (it is its own repo, on `main`), then commit the new `hardware` pointer here. Tell the user that 100-solitudes and seeing-pedal need `git submodule update --remote hardware` and a pointer commit to pick it up.
- Pin-level docs in this repo (`host-daisy/BOM.md`, the WireViz diagram `host-daisy/hardware/breadboard.yml`, `host-daisy/docs/`) must match the sketch. When they disagree, the sketch wins: fix the docs or ask the user.
