# Continuous Maintenance

## Goal

1. Keep the codebase clean as work proceeds so small debts do not accumulate into large refactors.
2. Optimize for long-term whole-codebase simplicity in projects primarily owned by the user.
3. Finish changes in a coherent state rather than knowingly leaving temporary structure to harden into convention.

## Clean The Active Area

1. Remove debt exposed or introduced by the current work while the context is fresh.
2. Update the directly affected concept or module family when consistency is necessary for an honest final design.
3. Re-audit nearby helpers, wrappers, fallbacks, and modules after a structural change.
4. Delete transitional abstractions once their architectural reason disappears.
5. Do not preserve compatibility paths for internal code that can be updated safely and coherently.
6. Do not stop at “cleaner than before” when the active area can already support the intended final shape.

## Control The Radius

1. Cleanup should be connected to the active change or to a boundary the change directly exposes.
2. Do not redesign unrelated areas merely because they could also be improved.
3. Expand through affected callers when leaving them unchanged would preserve the same debt, create two conventions, or make the new design dishonest.
4. When a valuable cleanup would materially enlarge the requested task, surface it instead of silently absorbing it.
5. Prefer a series of coherent, completed improvements over one indefinite transformation.

## Personal And Shared Projects

1. In a primarily owned project:
   1.1. favor simplicity over weak convention
   1.2. accept a larger local refactor when it removes debt across the affected concept
   1.3. correct weak names and boundaries before they gain more callers
2. In a shared project:
   2.1. account for coordination, review scope, compatibility, and established expectations
   2.2. follow sound local conventions unless changing them is within the agreed scope
   2.3. explain architectural debt rather than normalizing it silently
3. Project convention is evidence, not proof that the convention is good.

## Completion Check

1. Is the active area easier to understand than before?
2. Is there one clear convention rather than old and new paths side by side?
3. Did the work leave temporary helpers, aliases, action variants, fallbacks, or compatibility branches behind?
4. Can primary truth, responsibility, and public API be identified without reconstructing implementation history?
5. Did cleanup remain connected to the requested work?
