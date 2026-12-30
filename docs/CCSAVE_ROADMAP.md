# CCSave2 fork status and roadmap

**Status: baseline fork and documentation only. No terrain, freezing, or whole-map fix has been implemented or tested.**

1. Vendor the real serializer source (currently fetched at runtime by `saveinstance.luau`) and pin an upstream commit.
2. Audit terrain export and write regression tests for terrain, water, unions and MeshParts.
3. Profile large saves in Real: identify memory spikes and blocking serialization stages.
4. Implement bounded serialization/writes, cooperative yielding and failure reporting, then benchmark.
5. Test StreamingEnabled coverage against an authoritative place; report unknown or missing regions.
6. Integrate README Script and source headers *inside* serializer before file output.
7. Add settings UI only after each setting is mapped to a supported engine option.
8. Support genuine `.rbxl` binary only with a verified binary writer and Studio round-trip tests.

Use only on content you own or are authorized to archive. Preserve upstream license and credit.
