# AGENTS.md: rules for ios-app-kit

Shared parts of the x8hq iOS apps, used as the submodule `Kit`. `README.md`
has the list of files and how an app moves to a newer version.

## Rules

- Only things that every app uses go here. What one app needs stays in that app.
- `Sources/` is compiled into the app itself, so a new name must not clash with
  a name in an app, and nothing here may use a name from an app.
- The apps are pinned to a commit: a change here reaches an app only when that
  app moves its submodule. Build both apps before calling a change done.
- Functions: numbered snake_case, e.g. `_00010_color`. Give a new function a
  free number next to the ones it belongs to; never renumber existing ones.
- Types and variables: snake_case. Library names stay as the library writes them.

## Branches, commits and pull requests

- Branches: `type/topic`, with the types of the commits, in lower case with
  hyphens, e.g. `feat/button-style`. `main` is the only branch that stays.
- Commits: conventional commits with a scope, e.g.
  `feat(theme): add a button style`. No attribution lines.
- Pull request titles: written the same way as commits.
- Never push without being asked.
