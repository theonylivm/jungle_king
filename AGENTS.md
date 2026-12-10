# Codex instructions — JUNGLE KING

You are working in the JUNGLE KING (JK) Roblox project.

## Before changing anything
- Read `README.md` and the relevant documents in `docs/`.
- Inspect the existing files and current Git diff.
- Preserve working behaviour; do not overwrite unrelated work.
- Ask before changing the project architecture or introducing dependencies.
- Treat `JUNGLE KING.rbxl` as Studio-owned: do not edit, replace, rename, or generate a place file unless the user explicitly asks.
- Preserve `default.project.json`, its corrected Rojo mapping, and the existing source-folder layout unless a change is explicitly approved.

## Project identity and validation
- Use `JUNGLE KING` for player-facing names and `JUNGLE_KING` for machine-readable identifiers. Do not reintroduce superseded project names or markers.
- Bootstrap markers are `JUNGLE_KING_SERVER_OK`, `JUNGLE_KING_CLIENT_OK`, and `JUNGLE_KING_SYNC_OK`.
- For source changes, validate the Rojo project with `rojo sourcemap default.project.json --output sourcemap.json`; remove only the generated sourcemap after inspection.
- Record meaningful completed work, validation, and remaining manual Studio checks in the relevant documentation or milestone report.

## Engineering standards
- Write idiomatic, typed Luau where practical.
- Keep server-authoritative gameplay logic under `src/ServerScriptService`.
- Keep shared, non-secret constants and types under `src/ReplicatedStorage`.
- Keep client input, camera and presentation under `src/StarterPlayer`.
- Never trust client-supplied currency, damage, ownership, inventory, cooldown or progression values.
- Validate every RemoteEvent/RemoteFunction request on the server.
- Do not invent Roblox asset IDs or claim an asset exists unless verified.
- Keep configuration separate from behaviour.
- Avoid giant scripts and hidden cross-system dependencies.
- Add or update tests and documentation for meaningful changes.
- Do not claim a feature is tested unless it was actually run in Roblox Studio or a documented test harness.

## Milestone discipline
Only implement the milestone explicitly requested. Do not jump ahead into full survival, combat, wildlife, magic, raids or persistence until their milestone is approved.

## Cross-platform
The project must work from Windows and macOS. Prefer portable paths and documented commands. Do not commit machine-specific absolute paths.
