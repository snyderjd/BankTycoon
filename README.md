# Bank Tycoon

## Contributing

### Branches

Two long-lived branches:

- `master` — Deployed to production. All work eventually merges here.
- `QA` — Staging branch for collecting multiple in-progress branches for local testing before any are merged to master. There is no dedicated QA deploy environment.

### Branch Naming

All work branches are checked out from `master` and follow the pattern `<type>/<card-number>-<optional-description>`:

- `feature/<card-number>-<description>` — New functionality
- `chore/<card-number>-<description>` — Maintenance, setup, or non-feature work
- `bug/<card-number>-<description>` — Bug fixes

Examples: `feature/17-customer-accounts`, `chore/5-repo-conventions`

### Pull Requests

- Link every PR to its corresponding GitHub Issue.
- Merge to `master` by default. Use `QA` only when testing alongside other branches that are not yet on master.
- Documentation updates belong in the same PR as the implementation they describe.

### Documentation

Project documentation lives in `docs/`. Two locations are actively maintained alongside development:

- **`docs/decisions.md`** — A running log of significant technical and design decisions with brief rationale.
- **`docs/cards/`** — One markdown file per completed GitHub card, capturing what was done and any context worth preserving.

`docs/PROJECT_BRIEF.md` describes the overall vision, goals, and technology stack. `docs/agent-guide.md` contains extended guidance for agents working on the project.
