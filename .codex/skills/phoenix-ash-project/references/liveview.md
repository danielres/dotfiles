# LiveView Guidance

## Lifecycle And Hooks

1. `phx-mounted` runs when an element mounts; it does not rerun merely because assigns change.
2. If an element is conditionally rendered and mounts when needed, `phx-mounted` may be sufficient.
3. If an element remains in the DOM while server state changes its behavior or visibility, use a hook with the required `mounted()` and `updated()` callbacks.
4. Put hook code in the project’s JavaScript assets; never add inline `<script>` tags to HEEx.
5. Give hook roots stable DOM IDs when LiveView requires them. Do not infer that an element needs an ID merely because it is interactive.

## Focus And Modals

1. Scope focus queries to the modal root rather than a broad selector such as `"form"`.
2. Match focus behavior to whether the modal mounts conditionally or remains mounted.
3. Prefer explicit server state and stable selectors over assumptions about document-wide markup.

## LiveView Responsibility

1. Keep LiveViews responsible for LiveView lifecycle, event coordination, state assignment, and rendering.
2. Move domain transactions, persistence orchestration, and notification plumbing to their domain owner.
3. Extract form or interaction modules when a LiveView-specific flow becomes substantial enough to have a focused responsibility.
4. Keep event coordination and lower-level interaction behavior at distinct abstraction levels.

## Forms And HEEx

1. Use `<.form>` and `to_form(...)` for Phoenix forms.
2. Use correct HEEx attribute and block syntax.
3. Add a stable DOM ID only when a concrete production behavior requires it, such as a LiveView hook, stream container, JavaScript target, form association, or ARIA relationship. Do not add IDs preemptively.
4. Prefer `class={[...]}` for non-trivial class lists and group classes by purpose.
5. Use the project’s component system or theme as the styling baseline.
6. Order component attributes alphabetically when no stronger semantic grouping improves readability.

## Test Selectors

1. Use `data-testid` for elements selected by tests.
2. Never use an element's `id` as a test selector, even when that ID exists for production behavior.
3. Never add an `id` solely to make an element selectable in tests.
4. Keep responsibilities separate: `id` belongs to production behavior; `data-testid` belongs to tests.

## Assigns And Events

1. Rebind frequently used assigns such as `current_scope`, forms, or collections before the main branch or pipeline when it improves scanability. Bind independent reads from `socket.assigns` on separate lines.
2. Build several assign updates through a legible `socket =` pipeline, then return the simplest suitable tuple.
3. Keep each meaningful state change visible rather than compressing unrelated assigns into an inline return.
4. Derive secondary UI state from concrete assigns when practical instead of maintaining a parallel tagged state.
5. Do not add event-side authorization logic that merely duplicates a policy-backed domain action.

```elixir
# Avoid
%{scope: scope, page: page} = socket.assigns

# Prefer
scope = socket.assigns.scope
page = socket.assigns.page
```

## Collections

1. Use LiveView streams for dynamic collections.
2. Re-stream items when assign-dependent content inside streamed entries must change.
3. Track counts and empty-state signals outside the stream itself.

## Component Composition

1. Apply the general component and layout ownership rules from `engineering-philosophy` to function components and LiveComponents.
2. A component owning state or events does not by itself make that component the owner of contextual layout around it.
