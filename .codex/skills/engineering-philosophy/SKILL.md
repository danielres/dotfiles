---
name: engineering-philosophy
description: Apply the user's engineering philosophy when designing, reviewing, refactoring, or maintaining software, especially in primarily owned projects that optimize for long-term simplicity, continuous cleanup, clear ownership, and low technical debt. Use for architectural and implementation decisions across languages and frameworks; combine it with narrower framework skills when available.
---

# Engineering Philosophy

## Purpose

1. Optimize for a codebase that remains easy to understand, change, and re-enter over time.
2. Treat these instructions as strong defaults rather than dogma unless a rule is explicitly described as a requirement.
3. Prefer concrete evidence from the current project over abstract purity.
4. Follow explicit user directions and repository instructions before this skill.

## Establish The Context

1. Determine whether the project is primarily owned by the user or shared with other contributors.
2. In a primarily owned project:
   2.1. optimize for whole-codebase coherence rather than the smallest immediate diff
   2.2. improve weak conventions when the affected area can be made consistently better
   2.3. update nearby callers, names, and abstractions needed to leave the active area clean
3. In a shared or unfamiliar project:
   3.1. give established conventions and review scope more weight
   3.2. identify meaningful debt without silently expanding the requested change
4. When ownership is unknown, inspect the available context and choose the least surprising approach. Ask only when the distinction would materially change the work.

## Core Priorities

1. Store primary truth and derive secondary state.
2. Prefer direct, honest code over ceremony or speculative flexibility.
3. Give each responsibility a clear owner and expose the smallest useful API.
4. Make top-level code explain intent; let focused modules carry implementation detail.
5. Keep framework adaptation at boundaries and domain behavior with the domain.
6. Use names that reveal the real input, effect, scope, and owner.
7. Enforce invariants at the strongest appropriate boundary, then rely on them internally.
8. Remove obsolete transitions and abstractions while the relevant context is fresh.
9. Make the ordinary API safe. If its access contract is wrong, audit its callers and fix it at the boundary. Prefer the public API that naturally owns the data, such as a resource relationship. Give distinct authorization contracts explicit entry points.
10. Expose only the data the caller needs. When presentation needs one value from a related record, prefer a field or calculation that exposes that value alone when practical.

## Continuous Coherence

1. Maintain continuously to avoid refactoring in disruptive batches.
2. When active work exposes unnecessary complexity, misleading structure, or obsolete code, clean it up while its context and impact remain local.
3. Carry an improvement through the directly affected concept or module family so the result is coherent.
4. Do not turn continuous cleanup into unrelated rewriting. Flag broader opportunities when pursuing them would materially expand the task.
5. Read [references/maintenance.md](references/maintenance.md) when deciding cleanup scope, evaluating technical debt, or completing a structural change.

## Before Editing And Before Handoff

1. Before editing, identify which layer owns each changed behavior. Inspect existing implementations and sibling features for code that can already own the change.
2. Before reporting completion, read the final diff as a maintainer. Apply the relevant [architecture](references/architecture.md) and [implementation](references/implementation.md) guidance. Check that callers expose the feature flow, names make sense in isolation, and each new action, wrapper, or helper serves a distinct purpose.
3. Fix avoidable duplication, misplaced responsibilities, and inconsistencies within the requested change during that pass. Recheck the affected behavior after cleanup.

## Route To The Relevant Guidance

1. Read [references/architecture.md](references/architecture.md) for ownership, boundaries, orchestration, facades, component composition, state, actions, and queries. Apply its parent-template review before finishing a component extraction or layout refactor.
2. Read [references/implementation.md](references/implementation.md) for naming, data flow, extraction, readability, ordering, defensive code, and UI class composition.
3. Load only the references relevant to the current decision.
4. When a framework-specific skill applies, load it too. Let it specialize these defaults without copying them.
