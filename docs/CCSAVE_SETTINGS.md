# CCSave2 / UniversalSynSaveInstance settings guide

## What this fork actually contains

The forked `saveinstance.luau` is a **loader**. It fetches the active implementation from `luau/UniversalSynSaveInstance`, with a Codeberg fallback. Editing this loader alone does not modify the serializer, terrain encoder or output format. Do not call this fork a patched whole-map exporter until the actual implementation is vendored, modified and tested.

## Recommended starting profile (proposed, not benchmarked)

```luau
local options = {
    mode = 'full',
    Decompile = false,
    ShowStatus = true,
}
```

- `mode = 'full'`: prefer broad export scope. It cannot recover unreplicated objects.
- `Decompile = false`: start with geometry-first saves to reduce decompilation work. Enable only when scripts are needed.
- `ShowStatus = true`: request status where supported.

**Terrain:** Do not assume a `SaveTerrain` key is supported in every upstream version. Confirm terrain support in the exact serializer version and validate exported terrain in Studio.

**File format:** `.rbxl` is binary; `.rbxlx` is XML. The rbxlx fork README lists binary format support as unfinished. Changing an extension does not convert the format.

## Options named in upstream project README

These are upstream-listed options or TODO targets, **not all verified implemented settings**:

| Name | Purpose / caution |
| --- | --- |
| `mode` | Export selection mode, e.g. full, scripts, optimized; verify accepted values in installed engine. |
| `Decompile` | Attempt accessible script decompilation. |
| `DecompileIgnore` | Exclude specified scripts from decompilation if supported. |
| `DecompileTimeout` | Timeout control if supported. |
| `ExtraInstances` | Additional instances if supported. |
| `FilePath` | Desired output path if supported. |
| `IgnoreDefaultProps` | Omit default properties if supported. |
| `IsolateStarterPlayer` | Special handling of StarterPlayer if supported. |
| `NilInstances` | Include accessible nil-parented instances if supported. |
| `Object` | Select root for model export if supported. |
| `RemovePlayerCharacters` | Exclude avatars if supported. |
| `SavePlayers` | Include player data if supported. |
| `ShowStatus` | Display status if supported. |
| `IsolatePlayerGui` | Handle local PlayerGui separately if supported. |
| `Callback` | Completion hook if supported. |
| `Binary` | Binary output listed as TODO in rbxlx fork, not verified supported. |

This is a guide to the options explicitly mentioned in the fork README, not a complete authoritative API reference. Before expanding this document to **all** settings, inspect the full implementation and its versioned API documentation.

## Large-map failure investigation

Two observed symptoms reported by the project owner: (A) exported place misses portions of the map, and (B) Roblox becomes unresponsive while exporting. Treat as separate bugs.

1. Test on an authorized place with a known Studio reference.
2. Record StreamingEnabled, approximate instance count, terrain bounds and export duration.
3. Compare exported hierarchy, landmarks and terrain to the Studio reference.
4. Instrument serialization stages and peak memory in the actual engine; do not add arbitrary UI delays and claim freezing is fixed.
5. Test bounded/chunked writes and yields only after confirming where the stall occurs.
6. Never mark a client export as a verified whole-map backup without server-side reference data.

## Attribution

Retain upstream LICENSE and required credit. Upstream: https://<scrubbed-url-domain>/rbxlx/UniversalSynSaveInstance
