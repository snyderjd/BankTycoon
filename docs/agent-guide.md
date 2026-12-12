# Agent Guide

Extended guidance for AI agents working on BankTycoon. The short version lives in `CLAUDE.md`. Read this when you need more detail on a specific topic.

## Documentation principles

- **Brief over comprehensive.** A few bullet points per card entry is enough. Agents and developers can inspect the code for detail.
- **Decisions over descriptions.** Capture *why* something was done, not just *what*. The code shows what; the logs should show why.
- **Current over exhaustive.** A short, accurate log is better than a long, stale one. Correct outdated entries rather than appending corrections.

## Card files

Each completed card gets a file in `docs/cards/` named `card-<N>-<slug>.md`. Use the card number from the GitHub Issue. See `docs/cards/card-template.md` for the expected format.

If a card produces additional artifacts (diagrams, specs, migration notes), they can live in a subdirectory `docs/cards/card-<N>-<slug>/` alongside the markdown file.

## decisions.md

Add an entry for any decision that meaningfully affects how future work is done or why the codebase is shaped the way it is. Routine implementation choices don't need entries. When `decisions.md` grows large, it can be split into per-card or per-topic files — but start in one file.

## Repository structure

```
BankTycoon/
├── docs/
│   ├── PROJECT_BRIEF.md      # Vision, goals, tech stack, roadmap — reference document
│   ├── decisions.md          # Log of significant technical/design decisions
│   ├── agent-guide.md        # This file
│   └── cards/
│       └── card-<N>-<slug>.md
│
├── src/
│   ├── backend/              # .NET solution (ASP.NET Core, Domain, Infrastructure)
│   └── frontend/             # React + TypeScript (Vite)
│
├── tests/                    # xUnit and integration test projects
├── .github/                  # Issue templates and GitHub Actions workflows
├── docker-compose.yml
├── README.md
└── CLAUDE.md
```

The `src/` and `tests/` directories will be created as part of Phase 1. Do not create them prematurely.

## Branch and PR conventions

- Branch pattern: `<type>/<card-number>-<optional-description>`
- Types: `feature`, `chore`, `bug`
- Link every PR to its GitHub Issue
- Documentation updates go in the same PR as the implementation
