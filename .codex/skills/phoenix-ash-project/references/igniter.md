# Igniter Guidance

## When To Use It

1. In Ash projects, expect Igniter to be available unless project inspection shows otherwise.
2. Prefer `mix igniter.install` when adding dependencies that may provide installers.
3. Prefer `mix igniter.upgrade` over raw dependency updates when package upgrade tasks may be required.
4. Prefer `mix igniter.refactor.rename_function` before manually renaming a function across a project.
5. Check `mix help` for the installed task’s current arguments and options rather than relying on a copied command catalog.

## Install And Upgrade

1. Use the project-local toolchain and the appropriate `MIX_ENV` for environment-limited dependencies.
2. Use dry-run or review-oriented options when available before applying a broad transformation.
3. Remember that a target dependency version must remain compile-compatible with the current code while upgrade tasks run.
4. If Igniter or its dependencies are upgraded, follow any instruction to apply remaining upgrades in a subsequent command.
5. Treat options involving Git history or automatic confirmation as behavior to review, not harmless formatting flags.

## Function Renaming

1. Use `mix igniter.refactor.rename_function OldModule.old_fun NewModule.new_fun` as the starting point.
2. Include arity when the rename must target a specific function arity.
3. Igniter can update definitions, calls, and references and can move a function to another module.
4. Inspect dynamic calls such as `apply/3` manually because static refactoring cannot reliably discover them.
5. Review the produced changes and search for the old name before considering the rename complete.

## Module Refactoring

1. Do not assume a dedicated module-renaming task exists.
2. Use function-moving support where useful, then handle module definitions and remaining module-name references deliberately.
3. Treat Igniter as partial automation for a module-level refactor, not as proof that every reference was updated.
