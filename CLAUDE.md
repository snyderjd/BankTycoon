# BankTycoon — Agent Guide

## Before starting a card
- Read the GitHub Issue for acceptance criteria.
- Check `docs/decisions.md` and `docs/cards/` for prior decisions and context.
- Read `docs/PROJECT_BRIEF.md` for project vision and tech stack if needed.
- Inspect existing code before proposing changes.

## Commits and version control
- Do not commit or push changes unless explicitly instructed. A human will review and commit all work.

## While implementing
- Propose a plan before writing code on any non-trivial card. Wait for confirmation.
- Do not introduce new dependencies or infrastructure without a concrete need and explicit confirmation.
- Write tests alongside implementation.

## When finishing a card
- Create `docs/cards/card-<N>-<slug>.md` with what was done and any context worth preserving.
- Add a `docs/decisions.md` entry for any significant decisions made.
- Both go in the same PR as the implementation.

See `docs/agent-guide.md` for more detail on any of the above.
