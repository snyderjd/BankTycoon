# BankTycoon — Project Brief

## 1. Project Overview

**Project name:** BankTycoon

BankTycoon is a financial institution management and economic simulation game inspired by _RollerCoaster Tycoon_, _SimCity_, and _Age of Empires_.

The player starts with a small financial institution and gradually builds it into a sophisticated organization. They acquire customers, offer financial products, process transactions, manage operations, respond to economic events, and invest in technology and infrastructure to expand their business.

The goal is to combine the satisfaction of building and managing an organization with the complexity of operating within an interconnected financial system.

The underlying financial systems should be realistic enough to explore actual banking, payments, accounting, and financial infrastructure concepts.

**Core gameplay loop:**

Build → Operate → Earn → Adapt → Expand

## 2. Project Goals

- Build an enjoyable, interactive management simulation rather than simply a financial dashboard or CRUD application.
- Develop financial domain knowledge through implementing realistic financial systems.
- Build a substantial full-stack application with meaningful engineering challenges.
- Develop AI-assisted software engineering skills through requirements-driven planning, implementation, and testing.
- Gain practical experience with Docker, CI/CD, and Google Cloud deployment.

This is intended to be the developer's only active side project. Development should be incremental, with manageable scope and a playable experience prioritized over ambitious long-term features.

## 3. Core Concepts

### Financial institution management

The player manages a financial institution and its growth.

Potential systems include:

- Customers and businesses
- Deposit accounts
- Payments and transfers
- Lending and credit
- Revenue and expenses
- Capital and liquidity
- Operational capacity
- Technology and automation

### Simulated world

The world should eventually contain independent customers and businesses that generate financial activity.

Examples:

- Customers receive income, pay bills, and make purchases.
- Merchants accept payments and manage cash flow.
- Businesses borrow money and pay employees.
- Economic conditions influence financial activity.

NPC behavior should initially use deterministic rules rather than generative AI.

### Simulated time and events

The player should be able to control the passage of time, initially through simple pause, resume, and advance-day controls.

Advancing time should trigger customer activity, financial transactions, scheduled operations, and potentially unexpected events.

### Progression

The player should gradually unlock new financial products, technologies, automation, and expansion opportunities.

An eventual technology tree could introduce increasingly sophisticated banking and payment capabilities.

## 4. Important Design Principles

- **Real financial logic:** Implement meaningful financial rules, including double-entry accounting and transactional consistency.
- **Separate simulation and financial logic:** The simulation determines what happens; the financial domain determines how those events affect the institution.
- **Shared financial functionality:** Player-initiated and simulation-generated transactions should use the same financial domain logic.
- **Incremental architecture:** Start with a modular monolith. Introduce distributed services and messaging only when justified.
- **Playable before comprehensive:** Prioritize a small, enjoyable gameplay loop over implementing every envisioned financial system.

## 5. Technology Stack

The initial technology choices are:

**Backend**
- C#
- ASP.NET Core
- Entity Framework Core

**Frontend**
- React
- TypeScript
- Vite

**Database**
- PostgreSQL

**Testing**
- xUnit
- Vitest
- React Testing Library
- Playwright for end-to-end testing

**Infrastructure**
- Docker and Docker Compose
- Google Cloud Run
- Google Cloud SQL
- GitHub Actions for CI/CD

Use the native tooling for each application. Do not introduce additional frameworks or infrastructure without a concrete need.

## 6. Repository Structure

Use a **monorepo**: one GitHub repository containing the backend, frontend, tests, and documentation.

The backend and frontend should remain independently structured applications with their own dependencies, build processes, and testing tools.

Proposed initial structure:

```
BankTycoon/
├── docs/
│   └── PROJECT_BRIEF.md
│
├── src/
│   ├── backend/
│   │   ├── BankTycoon.sln
│   │   ├── BankTycoon.Api/
│   │   ├── BankTycoon.Domain/
│   │   └── BankTycoon.Infrastructure/
│   │
│   └── frontend/
│       └── banktycoon-web/
│
├── tests/
│   ├── BankTycoon.UnitTests/
│   └── BankTycoon.IntegrationTests/
│
├── docker-compose.yml
└── README.md
```

This is an initial proposal, not a rigid requirement. Adjust the structure when there is a clear technical reason.

The applications should communicate through an HTTP API. They should be independently runnable and buildable.

Use Docker Compose to simplify local development, particularly for PostgreSQL and any other services introduced later.

## 7. Development and Project Management Workflow

GitHub will be the central location for requirements and work tracking.

Use:
- **One GitHub repository:** Contains all application code, tests, and documentation.
- **One GitHub Project:** Tracks all features, bugs, technical work, and progress.
- **GitHub Issues:** Serve as the source of truth for individual requirements and implementation work.
- **Pull requests:** Provide a reviewable record of implementation changes.

Features involving both frontend and backend should generally be tracked as one cohesive requirement rather than separate, disconnected tickets.

The intended workflow is:
1. Define and refine requirements in GitHub Issues.
2. Have an AI agent inspect the issue, existing code, and relevant documentation.
3. Propose an implementation plan.
4. Review and refine the plan.
5. Implement the work in manageable increments.
6. Run appropriate automated tests.
7. Update relevant documentation.
8. Link the pull request to the original issue and verify acceptance criteria.

Repository documentation should preserve important project knowledge, including feature behavior, architecture, and significant technical decisions.

Agents should inspect existing documentation before proposing changes and update relevant documentation as part of implementation.

## 8. Initial Roadmap Direction

The following is a high-level roadmap to help guide initial GitHub card creation and refinement. It is not a commitment to implement every item.

**Phase 1 — Project foundation**
- Establish the monorepo.
- Set up the backend and frontend applications.
- Configure PostgreSQL and local development.
- Establish automated testing and CI.
- Create an initial deployable application.

**Phase 2 — Financial foundation**
- Customers and accounts.
- Double-entry ledger.
- Deposits and withdrawals.
- Internal transfers.
- Basic financial reporting.

**Phase 3 — Initial simulation**
- Simulated time.
- Basic NPC customers.
- Deterministic customer behavior.
- Automatically generated financial activity.
- Basic simulation events.

**Phase 4 — Management gameplay**
- Revenue and expenses.
- Customer acquisition.
- Operational capacity.
- Business objectives.
- Basic economic conditions.

**Phase 5 — Progression and expansion**
- Technology unlocks.
- New financial products.
- Automation.
- New customer segments.
- Expansion opportunities.
- More sophisticated economic events.

The initial playable experience should be established as early as reasonably possible. Avoid spending too much time building infrastructure or financial capabilities that do not contribute to an actual gameplay loop.

## 9. Initial Agent Responsibilities

The first agent working on this project should help establish the foundation rather than immediately implement the full game.

### A. Review the project direction
- Understand the vision and technology choices.
- Identify any important ambiguities or potential issues.
- Help refine the high-level roadmap into manageable development phases.
- Recommend an initial sequence of GitHub issues.

### B. Establish the monorepo
- Initialize the .NET solution and projects.
- Initialize the React/TypeScript application using Vite.
- Configure PostgreSQL and Docker Compose.
- Establish basic frontend/backend communication.
- Configure basic automated tests.
- Establish a sensible `.gitignore`, README, and development instructions.

Keep the initial application skeleton minimal. Avoid implementing financial features before their requirements have been defined.

### C. Establish the GitHub workflow
- Help configure a single GitHub Project for the repository.
- Recommend useful issue templates and project fields.
- Help create and refine the initial roadmap cards.
- Ensure cards describe clear outcomes and acceptance criteria.
- Establish conventions for keeping documentation current.

### D. Prepare for ongoing development

Once the repository and development environment are established, transition to using GitHub Issues and the Project board as the primary mechanism for planning and implementing new work.

Future development should be driven by individual tickets, with agents using the repository's existing documentation and code as context.

## 10. Guiding Principle

Build a fun and coherent financial institution simulation first.

Let the financial systems, simulation engine, and infrastructure grow in response to actual gameplay and engineering requirements.

Use GitHub Issues to drive the work and repository documentation to preserve the knowledge gained along the way.