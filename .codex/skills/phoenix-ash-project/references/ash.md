# Ash Guidance

## Establish The Call Contract

1. Identify the resource action.
2. Identify the domain and any `define` code interface wrapping the action.
3. Determine whether the caller uses the action directly, a code interface, or `AshPhoenix.Form`.
4. Match the call site to the exact positional arguments, accepted attributes, action arguments, and options.
5. Check whether the operation expects `scope`, `actor`, `tenant`, or a form-backed submission path.
6. Do not repeat `domain:` when a resource declares its domain and generic Ash operations can infer it. Pass it only to select or override a domain deliberately.

## Forms And Calls

1. Prefer `AshPhoenix.Form` for ordinary create and update UI flows that map cleanly to an action.
2. Use direct domain or resource calls for unusual, multi-step, or non-form-shaped workflows.
3. Prefer `scope: scope` when that is the project’s established actor-and-tenant context.
4. Keep related Ash-facing collaborators consistent when they form one flow family.
5. Confirm that every step in a multi-step write actually persists; an in-memory transformation is not a write.

## Actor, Tenant, And Relationships

1. For tenant-aware resources, trace the tenant through the exact API used by the write.
2. Trace the actor or scope into changes such as `relate_actor(...)`.
3. Inspect multitenancy configuration rather than assuming a tenant is inferred.
4. When debugging create or update actions, inspect:
   4.1. `accept [...]`
   4.2. action `argument` declarations
   4.3. relationship changes
   4.4. multitenancy configuration
   4.5. policy and authorization context

## Validation And Guards

1. Treat Ash actions, types, constraints, and changes as the validation boundary for domain input.
2. Do not duplicate Ash type validation with repetitive guards on domain facade functions.
3. Use guards for meaningful clause selection, unsafe work that occurs before Ash receives the value, or invariants Ash does not enforce.
4. Remove guards such as `when is_binary(id)` when the value passes directly into an Ash operation that owns the type contract and removal improves the error path.
5. Parse transport-specific input at the transport boundary, then let the action validate the parsed value.
6. Do not hide structured Ash errors behind matches such as `{:ok, value} = ...` when failure is an expected outcome.

## Authorization

1. Let policy-backed actions remain the authority for writes.
2. Do not add LiveView-side authorization prechecks solely to reject forged or unreachable events when the action already enforces its policy.
3. Use `Ash.can?` for real capability questions, such as conditional UI or orchestration that must choose whether to attempt an action.
4. Prefer handling allowed, forbidden, and genuine failure outcomes from the action over duplicating its policy in the caller.
5. Make the default read action and ordinary relationship loads enforce the intended visibility. Put actor, row, and tenant restrictions in Ash. Audit lists, direct ID lookups, and relationship loads affected by a change, including the read action each path actually uses and how actor and tenant reach it.
6. When callers want a resource's related records, prefer loading the relationship with its secure default. Use a separate policy-backed action for a genuinely different access contract, such as a self-service read across tenants when the default resource read is tenant-scoped.
7. Add broader access for a concrete caller. Name the constraint being widened and preserve the rest. For example, an explicit option to include inactive records can widen the status filter while preserving ownership and tenant isolation. Cover both the newly allowed cases and the cases that remain denied, including cross-actor and cross-tenant access where applicable.

## Queries

1. Express stable sorting, filtering, relationship loading, and read-model shaping with Ash queries, preparations, and read actions when practical.
2. Treat `Enum.sort_by/2`, `Enum.filter/2`, and similar processing after an Ash read as a prompt to check whether the query should own it.
3. Use in-memory processing when it has a concrete justification, not merely because it is immediately convenient.

## Migrations

1. For Ash-managed schema changes, edit only the Ash resource DSL. It is the sole schema artifact the agent may change.
2. Never generate migrations or resource snapshots. Do not run `ash_postgres.generate_migrations`, including dry-run or check modes that are part of the migration-generation workflow.
3. Never hand-write, edit, delete, or otherwise manage migration or resource snapshot files.
4. Never run migrations, seeds, SQL writes, database setup, create, drop, reset, restore, database-backed tests, or any other command that mutates a database.
5. These operations belong exclusively to the user. A request to implement a feature, change a resource, or implement a plan does not authorize them.
6. After completing the resource and application changes, state which migration, database, or database-backed test work remains for the user without running it.
7. Read-only inspection of existing migrations, snapshots, schemas, and database state is allowed when needed to understand the codebase.

## Frequent Failure Modes

1. Positional arguments and options are shifted into the wrong code-interface slots.
2. The actor never reaches a relationship change.
3. A required tenant is absent from the write path.
4. A helper changes data in memory but never persists it.
5. A match crashes before a useful validation or authorization error can be handled.
