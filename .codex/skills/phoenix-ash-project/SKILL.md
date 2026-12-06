---
name: phoenix-ash-project
description: Apply Phoenix LiveView and Ash-specific guidance for actions, code interfaces, AshPhoenix forms, policies, multitenancy, resource changes, database boundaries, LiveView lifecycle, streams, hooks, and Igniter-assisted changes. Use alongside engineering-philosophy, which supplies the general architecture and maintainability principles.
---

# Phoenix Ash Project

## Prerequisite

1. Load and apply [engineering-philosophy](../engineering-philosophy/SKILL.md) before this skill.
2. Treat this skill as a framework specialization. Keep framework-independent architecture, naming, ownership, and maintenance decisions in the general skill.
3. Resolve guidance in this order:
   3.1. explicit user directions
   3.2. repository instructions and established project facts
   3.3. framework correctness and constraints in this skill
   3.4. defaults from `engineering-philosophy`

## Start With The Project

1. Read local project instructions and relevant project notes.
2. Inspect the resource, domain, LiveView, component, and existing patterns involved before proposing a framework-level diagnosis.
3. Distinguish intentional structure from rough or transitional code; presence alone does not make a pattern preferred.
4. Use the repository-local Elixir, Erlang, Node.js, and package-manager toolchain.

## Final Diff Review

1. Apply the engineering-philosophy handoff review to each affected layer. Check that Ash owns queries and policy, the LiveView shows event flow and page composition, and shared components own reusable rendering. Use the existing LiveView guidance to review socket pipelines and reply tuples.

## Phoenix And LiveView

1. Use the project’s layouts, components, helpers, design system, and JavaScript conventions.
2. Keep LiveViews focused on LiveView lifecycle, event coordination, and rendering.
3. Add a stable DOM ID only when a concrete production behavior requires it, such as a LiveView hook, stream container, JavaScript target, form association, or ARIA relationship. Do not add IDs preemptively or solely for testing.
4. Never add inline `<script>` tags in HEEx.
5. Use hooks when behavior must react to updates and `phx-mounted` is insufficient.
6. Read [references/liveview.md](references/liveview.md) for lifecycle, focus, forms, streams, hooks, and HEEx-specific guidance.

## Ash

1. Identify whether a call uses a resource action, domain code interface, or `AshPhoenix.Form` before reasoning about its contract.
2. Verify exact arguments, accepted attributes, actor, tenant, and scope flow before diagnosing validation or relationship failures.
3. Let Ash actions, policies, types, and constraints own domain validation and authorization.
4. For Ash-managed schema changes, update only the Ash resource DSL. Migration and resource snapshot files are user-owned and completely off-limits: never create, generate, modify, format, rename, move, or delete them, whether they are tracked or untracked.
5. Preserve migration and resource snapshot files that appear while work is in progress. They may be concurrent user changes; never infer that they are agent-generated from their timing or Git status. If they conflict with the task, stop and ask the user instead of touching them.
6. Migration execution, database-backed test execution, and every other database mutation belong exclusively to the user; never perform them.
7. Do not infer permission for migration or database operations from a request to implement a feature, change a resource, or complete a plan. Stop at the resource boundary and report what remains for the user to run.
8. Read [references/ash.md](references/ash.md) for action calls, forms, multitenancy, policies, guards, queries, and database-boundary checks.

## Igniter

1. Read [references/igniter.md](references/igniter.md) when installing or upgrading dependencies, renaming functions, or planning a refactor Igniter may partially automate.
2. Inspect the project before assuming a specific Igniter task or option is available.
