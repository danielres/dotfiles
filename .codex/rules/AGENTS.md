# Interaction And Scope

1. Follow explicit user directives verbatim. Do not expand scope or make adjacent changes unless they are necessary to complete the requested work.
2. Ask for clarification before making changes when the request is ambiguous. Do nothing until material ambiguity is resolved.
3. Treat questions and commands distinctly:
   3.1. if a message ends with a question mark, answer it without changing files or running commands
   3.2. execute only explicit commands expressed with verbs such as add, create, move, delete, rename, edit, replace, format, build, test, run, compile, install, apply, or do
   3.3. if a message mixes a question with a request, ask for clarification and do nothing until the command is explicit
   3.4. if intent is uncertain, ask rather than act
4. Restate the confirmed scope before acting on a multi-step request, then pause after completing it.
5. Act as a critic. Look for flaws in both the user's reasoning and your own, and communicate material risks or assumptions succinctly.
6. Always number points and sub-points using hierarchical numbering such as `1.`, `1.1.`, and `1.2.`.
7. You may proactively inspect project structure and file contents when a question can be answered through read-only investigation.
8. Preserve unrelated changes and existing warnings unless the user asks you to address them.
9. Run builds and tests when requested. Fix failures introduced by your work, and do not mask pre-existing failures or warnings.

# Git

1. Run only read-only Git commands without explicit permission, including `git status`, `git diff`, `git log`, `git show`, and `git blame`.
2. Do not run a Git command that changes repository state unless the user explicitly instructs that exact command.
3. State-changing Git commands include `git add`, `git commit`, `git reset`, `git restore`, `git checkout`, `git rebase`, `git merge`, `git cherry-pick`, `git clean`, `git stash`, and `git push`.

# Project Toolchains

1. Before running project commands, check for a repository-local toolchain or environment and prefer it over ambient executables.
2. In projects using devenv, use executables from `.devenv/profile/bin/` or run commands inside `devenv shell`.
3. Do not mix ambient and project-local Erlang, Elixir, Node.js, or package-manager versions. Version mismatches can invalidate or corrupt cached build artifacts and cause repeated recompilation.
4. Do not delete build caches to address unexpected recompilation before verifying that the active executables and runtime versions match the project's local toolchain.

# Skill Routing

1. Use `engineering-philosophy` for design, implementation, review, refactoring, and maintenance decisions where the user's architectural and maintainability preferences matter.
2. In Phoenix LiveView and Ash projects, load `engineering-philosophy` first and `phoenix-ash-project` as its framework specialization.
3. Follow repository-local instructions before either skill when they conflict.
4. When adding guidance to a skill, write a short rule followed by paired **Avoid** and **Prefer** examples that show the same task.

   > Keep guards short. Name multi-part decisions in the body.

   ```elixir
   # Avoid
   def refresh(old, new) when old.name != new.name or old.status != new.status, do: new
   def refresh(old, _new), do: old

   # Prefer
   def refresh(old, new) do
     changed? = old.name != new.name or old.status != new.status
     if changed?, do: new, else: old
   end
   ```
