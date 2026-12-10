# Technical Architecture

## Workflow
Partially managed Rojo: source code/configuration in Git; initial terrain, models and visual scene assembly can be edited in Roblox Studio.

## Ownership
- Server: authoritative gameplay, validation, resources, combat, ownership, NPC decisions and persistence.
- Client: input, camera, UI, local presentation and previews.
- Shared: constants, types and safe configuration only.

## Planned services (implement incrementally)
PlayerService, CharacterService, SurvivalService, ResourceService, InventoryService, CraftingService, BuildingService, CombatService, WildlifeService, NPCService, MagicService, ArmyService, TerritoryService, FactionService, RaidService, PersistenceService.

## Security
Never accept client authority for currency, inventory, damage, cooldowns, ownership, territory or progression. Validate request type, distance, rate, state and ownership on the server.

## Performance
Use streaming, distance-aware NPC simulation, bounded spawn counts, efficient update intervals, optimised meshes and mobile testing from the first playable build.
