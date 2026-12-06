# Architecture And Ownership

## Progressive Disclosure

1. Let readers understand the broad picture before implementation detail.
2. Make top-level modules maps of the feature or flow.
3. Put focused detail in modules with meaningful responsibility boundaries.
4. Keep one abstraction level per file where practical.
5. Do not fragment the filesystem when local code is already clearer.

## Orchestrators And Doers

1. Keep one clear orchestration point for a flow.
2. Let orchestrators sequence high-level work and let doers own focused detail.
3. Do not spread one flow across several thin wrappers.
4. Reuse an operation from its most specific existing owner instead of rebuilding it in a higher layer.
5. Prefer data-oriented inputs over framework objects unless the collaborator is genuinely framework-specific.
6. Pass the inputs the function actually needs. Treat required context as a direct dependency.

   ```elixir
   # Avoid
   version_path(assigns)

   # Prefer
   Path.to(scope, document, number)
   ```

7. Prefer normal arguments over an options collection when callers must always provide a value.
8. Adapt values at the boundary that requires the different shape.

## Public Boundaries And Facades

1. Let callers depend on the nearest meaningful public owner rather than nested implementation modules.
2. Choose facade boundaries in context. Forward when it gives callers a clearer, more stable interface.

   ```elixir
   # Avoid when callers already work with history
   Editor.reload_history(socket)

   # Prefer in that context
   History.reload(socket)
   ```

3. Use a child concept as a public sub-facade when it has a stable identity and substantial behavior, state, queries, or lifecycle.
4. Let a public sub-facade own the complete concept-specific operation, including validation and related orchestration.
5. Do not promote a child only because its parent file has become long.
6. Keep root-facade operations for the root concept or genuine coordination across sibling concepts.
7. Use the shortest unambiguous qualification at call sites.

## Component And Layout Ownership

1. These rules apply across component and templating systems, including HEEx, React, Svelte, and Vue.
2. The consuming context owns how a child sits relative to its surroundings:
   2.1. wrappers around siblings
   2.2. grid and flex composition
   2.3. sibling order and alignment
   2.4. gaps, contextual margins, and width constraints
   2.5. responsive placement relative to surrounding content
3. A child owns its intrinsic rendering and behavior:
   3.1. internal structure required for it to function
   3.2. internal spacing and typography
   3.3. visual and interactive states
   3.4. behavior valid wherever the component is placed
4. Do not move contextual layout into a child merely because the child owns related state or events.
5. Move layout into the child only when it is an invariant part of every valid use.
6. Use this test:
   6.1. “Where does this sit relative to siblings?” belongs to the parent
   6.2. “What does this intrinsically contain or require?” belongs to the child
7. Before finishing a component extraction or layout refactor, read the parent template on its own:
   7.1. Check that the parent shows the layout it owns, including section wrappers, heading hierarchy, sibling alignment, spacing, dividers, and section visibility.
   7.2. Put each visibility condition on the outermost wrapper that should disappear. Check that the hidden state leaves no empty layout, spacing, or divider.
   7.3. Check that the child can render in another valid context without carrying the original parent's layout or heading hierarchy. Keep wrappers and styles that are intrinsic to the child.
   7.4. Prefer an explicit wrapper in the parent when it makes layout ownership clearer than passing contextual classes into the child.

## State And Locality

1. Store primary facts and derive secondary state when practical.
2. Avoid parallel tagged or proxy state when concrete data already expresses the truth.
3. Resolve from the closest available truth before querying or deriving again.
4. Pass small stable identifiers across trust boundaries and resolve richer objects with the owning authority.
5. Keep UI and behavior local to the state where they are valid.
6. Avoid globally rendered structures that require compensating logic elsewhere.
7. Cache derived state only when justified; give the cache a clear owner and invalidation rule.

## Contracts And Invariants

1. Make one public action express one honest contract.
2. Do not combine persistence-shaped and UI-shaped inputs unless both are genuine consumers of the same action.
3. Keep storage fields private when they are not caller-facing concepts.
4. Use separate actions only for genuinely separate entry points or responsibilities.
5. Enforce invalid states with schemas, types, constraints, and validators at the strongest appropriate boundary.
6. Normalize untrusted or transport-specific input at the boundary, then rely on the normalized internal shape.
7. Fail clearly when code under our control violates an internal invariant; do not silently coerce it into a fallback.

## Framework And Domain Boundaries

1. Keep framework-specific adaptation at the framework boundary.
2. Do not make domains depend on UI or form abstractions merely to thin a controller or component.
3. Do not make UI layers own backend transactions, persistence orchestration, or notifier plumbing.
4. Move orchestration to its true owner rather than leaking one layer into another.
5. Let the domain remain the authority for domain validation and authorization.
6. Add UI capability checks when they improve legitimate-user experience, not as a substitute for domain enforcement.
7. Make presented actions honest: omit or disable options that are not valid in the current state when that improves the user's understanding.

## Query Shaping

1. Push stable sorting, filtering, and shaping into the query or data source when it can express them cleanly.
2. Treat application-side post-processing as a decision that needs justification, not the automatic convenience path.
3. Encode stable read models through queries, relationship loads, preparations, scopes, or equivalent mechanisms.
