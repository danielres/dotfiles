# Implementation Style

## Directness And Readability

1. Prefer direct, explicit code over ceremony or cleverness.
2. Use a local variable when it unwraps a value from framework or container state, is reused, or names a meaningful intermediate concept. Keep a one-use shallow field access inline when naming it adds no meaning.
3. Prefer direct conditionals over negated forms when they express the important case more naturally.
4. Make state changes individually legible rather than compressing several effects into one expression.
5. Organize transformation-oriented code around its conceptual subject. Prefer pipelines that keep the subject visible on the left edge and show its progression downward.
6. A single-step pipeline is appropriate when it makes the subject immediately recognizable, keeps the flow consistent with surrounding code, or makes later transformations additive.
7. When a context, scope, tenant, aggregate, or primary record governs an operation, place it first and prefer piping it into the operation. This keeps ownership and scoping visible on the left edge, even for a single call.
8. Do not pipe merely to satisfy a syntax preference when there is no dominant subject or when piping obscures the roles of multiple inputs.
9. Separate meaningful value preparation from state mutation and return assembly. Compute derived values first, then let the final expression summarize how the subject is updated or returned.
10. Keep terminal subject pipelines focused on their state changes. Avoid embedding substantial computation inside assignments, struct construction, or return tuples when a named intermediate makes the phases easier to scan.
11. Comment non-obvious intent; do not narrate clear code.
12. Match input shape in clauses. Keep guards short and name multi-part decisions in the body.
13. Keep access paths inline when they clarify ownership. If they obscure the logic, extract the object and keep its field reads inline. Keep short decisions on one line.

For example:

```elixir
# Good: separates domain input from LiveView storage
space = socket.assigns.space
Page.ensure(space, title)

# Unnecessary: merely renames a shallow field access
space_id = space.id
Page.list!(space_id: space_id)

# Prefer
Page.list!(space_id: space.id)

# Prefer: makes the governing scope visible
pages = space |> list_pages(:last_updated_at, :desc)
page = space |> Page.fetch_by_slug(slug)
```

Keep framework state and processing subjects equally visible:

```elixir
form = creation_form(space, slug)

socket
|> delegate_assign(%{form: form, slug: slug})

form
|> AshPhoenix.Form.submit(params: params)
|> case do
  {:ok, record} -> ...
  {:error, form} -> ...
end
```

```elixir
# Avoid
space_id = scope.space.id
same_space? = membership.space_id == space_id

# Prefer
same_space? = membership.space_id == scope.space.id
```

```elixir
# Avoid
total = order.totals.subtotal + order.totals.tax

# Prefer
totals = order.totals
total = totals.subtotal + totals.tax
```

```elixir
# Avoid:
def refresh(current, updated)
    when updated.name != current.name or updated.status != current.status,
    do: apply_update(updated)

def refresh(current, _updated), do: current

# Prefer:
def refresh(current, updated) do
  changed? = updated.name != current.name or updated.status != current.status
  if changed?, do: apply_update(updated), else: current
end
```

## Extraction

1. Extract for a real responsibility, decision, or boundary. Keep independent decisions visible. Skip helpers that only bundle them.

   ```elixir
   # Avoid
   find_editable_item(items, id, scope)

   # Prefer
   item = find_item(items, id)
   can_edit? = Item.Access.can_edit?(scope, item)
   ```

2. Prefer a well-named local variable over a one-use helper that only relocates obvious code.
3. Prefer a few medium-sized helpers over one giant function or many tiny indirections.
4. Let the main function read as a small number of high-level steps.
5. Keep helpers local when their meaning is truly local.
6. Accept tiny duplication when it preserves locality and avoids a vague shared abstraction.
7. Do not generalize for hypothetical reuse before real pressure exists. Keep a single consumer's flow local when extraction adds an interface and removes no work.

   ```elixir
   # Avoid for one consumer
   watch(socket, topic, &matches_change?/1, &reload/1)

   # Prefer
   def handle_info(%Changed{}, socket), do: {:noreply, reload(socket)}
   ```

8. When understanding one flow requires many jumps, reconsider the extraction.
9. When in doubt, first test whether removing a layer makes ownership and flow clearer.
10. Put a predicate for a shared invariant on the type that owns the facts, such as a scope checking whether its membership is active and belongs to its user and space.
11. Extract a retry or recovery path when it buries the main flow. Give the helper a name tied to the operation it handles.

## Practical Flexibility

1. At a natural extension point, when concrete cases differ only by data shape or key, prefer one shape-driven mechanism over case-specific implementations.
2. Let data select the specific behavior while each consumer retains ownership of its validation and domain meaning.
3. Generalize only the mechanism that is already shared; do not add registries, frameworks, or type hierarchies for hypothetical variation.
4. Prefer the smallest flexible contract that removes known case-specific coupling and remains direct to read.

## Naming

1. Name functions after their real contract: what they return, change, or perform.
2. Prefer verb-led names for actions.
3. Use noun or transformation names when they are the clearest natural reading.
4. Prefer `x_to_y` for transformations when it is shorter and clearer than `y_from_x`.
5. Prefer object-first names when they make related operations group and scan more clearly.
6. Match names to the actual input shape and do not imply hidden preconditions.
7. Let namespaces communicate ownership; do not repeat a subject already present in the namespace.
8. Include the subject when the containing namespace is too broad for the shorter name to be clear.
9. Apply the same “namespace once” rule to events and messages.
10. Keep operation names stable across parallel layers when they represent the same conceptual action. Sibling resources that offer the same capability should use the same name, argument order, and return shape, with each resource owning its policy.
11. Prefer qualified names when qualification materially clarifies ownership at the call site.
12. When several collaborators share an application namespace, alias the nearest meaningful parent and qualify its children through it.
13. Make policy and capability names reveal whether their scope is request-, tenant-, or record-specific.
14. When a codebase distinguishes result-returning and fallback lookups, preserve its established naming convention, such as `get_*` versus `load_*`.
15. Name data and loaders by what they return. Name access rules by who they authorize.

## Stable Organization

1. Keep file paths and module or namespace names symmetrical by default.
2. Prefer alphabetical ordering for list-like declarations when no stronger semantic order exists.
3. Apply stable ordering especially to imports, aliases, attributes, props, and component attributes.
4. Use semantic grouping when it communicates more than alphabetical order.
5. Keep imports and exports explicit and public surfaces small.
6. Avoid hidden barrel modules and unnecessary index files that obscure the real owner or import path.
7. In Elixir, put each aliased module on its own line. Write separate declarations such as `alias MyApp.Accounts.Member` and `alias MyApp.Accounts.Space`. Avoid brace-grouped alias declarations.
8. In Elixir, use explicit `def` for forwarding functions so LSP navigation works. Group them near the top of the module after the aliases. For a pure forwarder, use `do:` and pass arguments directly in signature order, as in `def transition(socket, next), do: Editing.transition(socket, next)`. Use a normal function body when the wrapper adds behavior.

## Defensive Code And Fallbacks

1. Validate external input, third-party responses, persisted legacy data, and distributed-system messages at their boundaries.
2. Once owned data has been normalized, code directly to the intended internal shape.
3. Do not add branches for alternate internal shapes unless they are genuinely supported states.
4. Keep fallback behavior at the boundary that needs it rather than weakening a core contract.
5. Treat fallback and compatibility paths as suspect after architecture changes.
6. Prefer structured validation errors over incidental crashes caused by guards or pattern matches.
7. Use guards for meaningful clause selection, safety before validation, or invariants not enforced elsewhere—not as repetitive validation.
8. Fail gracefully at external boundaries when a useful recovery exists; do not add broad catch-all handling that hides defects.
9. Translate generic lookup results into named domain outcomes at the boundary that knows their meaning. For example, an active-scope lookup can return `:inactive` when the user has no active membership, and propagate storage errors separately.

## UI Class Composition

1. Let the active design system or theme provide the baseline when one exists.
2. Add utility classes only for structure or refinement the baseline does not express.
3. Avoid bespoke styling that duplicates a component system’s established behavior.
4. For non-trivial class lists, group related classes into short chunks that communicate purpose, such as positioning, sizing, interaction, and visual state.
5. Do not fragment a short class value merely to satisfy a formatting pattern.
6. For a small, fixed set of presentation variants, prefer explicit conditional markup at the render site over helper-function dispatch that only maps state to labels and classes. Extract the mapping when it carries substantial behavior, is reused, or is clearer as genuinely data-driven presentation.

## Review Questions

1. Where is the primary truth stored?
2. Who owns this behavior and is the caller using that owner’s public API?
3. Does the name reveal the real contract and scope?
4. Is an abstraction carrying responsibility or only adding navigation?
5. Is a fallback protecting a real boundary or concealing an invalid internal state?
6. Did the change leave old and new conventions side by side?
7. Which existing functions had to learn about the new capability? If a generic resolver names a feature-specific grant or a shared workflow branches on its callers, keep the rule in its owning resource or catalog and review the full flow before handoff.
