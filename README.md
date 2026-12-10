# JUNGLE KING

African-inspired open-world survival and empire-building Roblox game by Liam Mkumbwa.

## Current status
Milestone 0 development foundation is connected to Roblox Studio through Rojo. Server execution, client execution, and live source synchronization have been validated. The repository contains the Rojo project layout and starter Luau scripts; Milestone 1 gameplay development has not begun.

## Stack
- Roblox Studio: game engine/editor
- Luau: gameplay programming
- Codex Desktop: AI development agent
- Rojo 7.7.1: filesystem-to-Studio synchronization
- Rokit: pinned toolchain manager
- Git: version control
- Blender: original 3D assets

## Quick start

1. Install Roblox Studio and sign in.
2. Install Git, Codex Desktop, and Blender.
3. Install Rokit using the official instructions: https://github.com/rojo-rbx/rokit
4. Open a terminal in this repository and run:
   - `rokit install`
   - `rojo --version`
   - `rojo plugin install`
   - `rojo serve default.project.json`
5. Open the tracked `JUNGLE KING.rbxl` place in Roblox Studio and install/enable the Rojo plugin if prompted.
6. In the Rojo Studio plugin, connect to `localhost:34872`.
7. Confirm that `JUNGLE_KING_SERVER_OK` and `JUNGLE_KING_SYNC_OK` appear in Studio's Output after synchronization.
8. In Studio, use Play and confirm that `JUNGLE_KING_CLIENT_OK` appears in Output.

If `rojo plugin install` cannot open Studio automatically, install the Rojo plugin from the Roblox Creator Store and then reconnect.

## Git workflow across Mac and Windows

On each Windows or macOS computer, install Git, Rokit, Rojo and Roblox Studio, then clone the private repository using an authenticated GitHub account:
```bash
git clone https://github.com/theonylivm/jungle_king.git
cd jungle_king
rokit install
```

Before switching computers, save and close the place in Studio, review the changes, then commit and push them:
```bash
git status
git add -A
git commit -m "describe your change"
git push origin main
```
On the other computer, close Studio and pull before opening the place:
```bash
git pull --ff-only origin main
```

The tracked `JUNGLE KING.rbxl` is the Studio-managed snapshot for terrain, models and scene assembly. It is binary and cannot be merged reliably: avoid simultaneous place edits, coordinate ownership, and resolve conflicts by choosing a known good copy in Studio. Keep backups outside the checkout. Source scripts remain authoritative in `src/` and sync through Rojo; do not use the place as the source of truth for those scripts. Commit intentional source and place changes together after reviewing `git status`. Studio lock files, generated builds, credentials and caches stay local. Do not commit Roblox credentials, API keys or private player data.

## Project structure

- `docs/`: design and production documents
- `assets/`: exported game assets
- `blender/`: Blender source projects
- `src/`: Rojo-managed Roblox scripts and modules
- `tests/`: test plans and future automated tests
- `default.project.json`: Rojo mapping
- `rokit.toml`: pinned development tools
- `AGENTS.md`: instructions for Codex

## Important production note
This project uses a **partially managed Rojo workflow**: scripts and configuration are managed in Git; visual world-building and imported assets can initially remain Studio-managed. This avoids forcing every terrain/model edit through source files while we establish the game.
