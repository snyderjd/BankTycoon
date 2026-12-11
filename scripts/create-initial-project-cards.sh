#!/usr/bin/env bash
# Creates GitHub Issues for the BankTycoon roadmap and adds them to the project board.
# Usage: bash scripts/create-initial-project-cards.sh

set -euo pipefail

GH="$HOME/.local/bin/gh"
REPO="snyderjd/BankTycoon"
PROJECT_NUMBER=2
PROJECT_OWNER="snyderjd"

add_to_project() {
  local url="$1"
  $GH project item-add "$PROJECT_NUMBER" --owner "$PROJECT_OWNER" --url "$url"
}

create_issue() {
  local title="$1"
  local body="$2"
  local labels="$3"
  local url
  url=$($GH issue create --repo "$REPO" --title "$title" --body "$body" --label "$labels")
  echo "  Created: $url"
  add_to_project "$url"
}

echo "==> Creating phase labels..."

$GH label create "phase:0" --repo "$REPO" --color "0052cc" --description "Phase 0: Initial Setup & Infrastructure" --force
$GH label create "phase:1" --repo "$REPO" --color "d4a017" --description "Phase 1: Project Foundation" --force
$GH label create "phase:2" --repo "$REPO" --color "2ea44f" --description "Phase 2: Financial Foundation" --force
$GH label create "phase:3" --repo "$REPO" --color "1f8dd6" --description "Phase 3: Initial Simulation" --force
$GH label create "phase:4" --repo "$REPO" --color "7b2d8b" --description "Phase 4: Management Gameplay" --force
$GH label create "phase:5" --repo "$REPO" --color "e05d44" --description "Phase 5: Progression & Expansion" --force
$GH label create "infrastructure" --repo "$REPO" --color "6b7280" --description "Infrastructure & Ongoing" --force

echo "==> Creating Phase 0 issues..."

create_issue \
  "Phase 0 — Create initial roadmap cards in the GitHub Project" \
  "**Phase 0 — Initial Setup & Infrastructure**

Translate the five phases from the project brief into high-level GitHub Issues on the project board. Phase 0 and Phase 1 items each get an individual card; Phases 2–5 each get a single high-level card; Infrastructure items each get a card.

**Acceptance Criteria**
- [ ] All Phase 0 and Phase 1 items have individual cards on the board
- [ ] Phases 2–5 each have one high-level card describing the phase goal and major work areas
- [ ] Infrastructure items (Cloud Run, Cloud SQL, Playwright, Docs) each have a card
- [ ] All cards are added to the BankTycoon project board" \
  "documentation,phase:0"

create_issue \
  "Phase 0 — Document repository conventions" \
  "**Phase 0 — Initial Setup & Infrastructure**

Add a \`CONTRIBUTING.md\` covering branch naming, commit conventions, PR-to-issue linking, and the expectation that documentation is updated alongside implementation.

**Acceptance Criteria**
- [ ] Branch naming convention is documented
- [ ] Commit message convention is documented (e.g. Conventional Commits)
- [ ] PR-to-issue linking process is described
- [ ] Expectation that docs are updated in the same PR as implementation is stated" \
  "documentation,phase:0"

echo "==> Creating Phase 1 issues..."

create_issue \
  "Phase 1 — Initialize .NET solution and projects" \
  "**Phase 1 — Project Foundation**

Create a \`BankTycoon.sln\` file under \`src/backend/\` and add three projects: \`BankTycoon.Api\` (ASP.NET Core Web API), \`BankTycoon.Domain\` (class library), and \`BankTycoon.Infrastructure\` (class library).

**Acceptance Criteria**
- [ ] Solution file exists at \`src/backend/BankTycoon.sln\`
- [ ] All three projects are created and added to the solution
- [ ] Projects reference each other correctly (Api → Domain, Api → Infrastructure, Infrastructure → Domain)
- [ ] \`dotnet build\` succeeds with no errors" \
  "enhancement,phase:1"

create_issue \
  "Phase 1 — Initialize React/TypeScript frontend" \
  "**Phase 1 — Project Foundation**

Scaffold a new Vite + React + TypeScript application under \`src/frontend/banktycoon-web/\`.

**Acceptance Criteria**
- [ ] App scaffolded at \`src/frontend/banktycoon-web/\`
- [ ] \`npm run dev\` starts the dev server without errors
- [ ] \`npm run build\` produces a build with no TypeScript errors" \
  "enhancement,phase:1"

create_issue \
  "Phase 1 — Configure PostgreSQL with Docker Compose" \
  "**Phase 1 — Project Foundation**

Add a \`docker-compose.yml\` at the repository root that runs a PostgreSQL container with a named volume for persistence.

**Acceptance Criteria**
- [ ] \`docker-compose.yml\` exists at the repo root
- [ ] \`docker compose up\` starts a PostgreSQL container
- [ ] Data persists across container restarts via a named volume
- [ ] \`.env.example\` documents the required connection string variables" \
  "enhancement,phase:1"

create_issue \
  "Phase 1 — Establish frontend → backend HTTP communication" \
  "**Phase 1 — Project Foundation**

Add a \`/api/ping\` endpoint to \`BankTycoon.Api\` and update the frontend to call it on load and display the response. This confirms CORS is configured and the two apps can communicate.

**Acceptance Criteria**
- [ ] \`GET /api/ping\` returns a 200 response
- [ ] Frontend calls the endpoint on load and renders the result
- [ ] CORS is configured to allow requests from the frontend origin
- [ ] No console errors in the browser" \
  "enhancement,phase:1"

create_issue \
  "Phase 1 — Configure Entity Framework Core and initial database migration" \
  "**Phase 1 — Project Foundation**

Add EF Core with the Npgsql provider to \`BankTycoon.Infrastructure\`. Configure the \`DbContext\`, connect it to PostgreSQL, and run an initial empty migration.

**Acceptance Criteria**
- [ ] EF Core and Npgsql packages added to \`BankTycoon.Infrastructure\`
- [ ] \`AppDbContext\` is configured and registered in DI
- [ ] An initial migration exists and applies cleanly with \`dotnet ef database update\`
- [ ] Migration runs successfully against the Docker Compose PostgreSQL instance" \
  "enhancement,phase:1"

create_issue \
  "Phase 1 — Configure xUnit test projects" \
  "**Phase 1 — Project Foundation**

Create \`tests/BankTycoon.UnitTests\` and \`tests/BankTycoon.IntegrationTests\` and add them to the solution. Write at least one placeholder test in each.

**Acceptance Criteria**
- [ ] Both test projects exist and are added to the solution
- [ ] Each project has at least one passing placeholder test
- [ ] \`dotnet test\` runs all tests successfully" \
  "enhancement,phase:1"

create_issue \
  "Phase 1 — Configure Vitest and React Testing Library" \
  "**Phase 1 — Project Foundation**

Add Vitest and React Testing Library to the frontend project. Write at least one placeholder component test.

**Acceptance Criteria**
- [ ] Vitest and React Testing Library are installed and configured
- [ ] At least one placeholder component test exists
- [ ] \`npm test\` runs and passes" \
  "enhancement,phase:1"

create_issue \
  "Phase 1 — Set up GitHub Actions CI pipeline" \
  "**Phase 1 — Project Foundation**

Create a \`.github/workflows/ci.yml\` workflow that triggers on pull requests and pushes to main.

**Acceptance Criteria**
- [ ] Workflow triggers on PRs and pushes to main
- [ ] Pipeline restores and builds the .NET solution
- [ ] Pipeline runs .NET tests
- [ ] Pipeline installs frontend dependencies and builds the frontend
- [ ] Pipeline runs frontend tests
- [ ] All steps pass on a clean run" \
  "enhancement,phase:1"

create_issue \
  "Phase 1 — Add .gitignore, README, and local dev instructions" \
  "**Phase 1 — Project Foundation**

Ensure the \`.gitignore\` covers all relevant artifacts. Write a \`README.md\` explaining how to clone, configure environment variables, and run the full stack locally.

**Acceptance Criteria**
- [ ] \`.gitignore\` covers .NET build artifacts, \`node_modules\`, \`.env\` files, and IDE files
- [ ] \`README.md\` documents how to clone and configure the project
- [ ] \`README.md\` documents how to run the full stack with Docker Compose
- [ ] No build artifacts or secrets are tracked by git" \
  "documentation,phase:1"

create_issue \
  "Phase 1 — Verify initial deployable skeleton" \
  "**Phase 1 — Project Foundation**

Confirm that \`docker compose up\` starts PostgreSQL, the backend, and the frontend together, and that the frontend can reach the backend ping endpoint. This is the baseline 'it works' state before financial features begin.

**Acceptance Criteria**
- [ ] \`docker compose up\` starts all three services without errors
- [ ] Frontend is reachable in the browser
- [ ] Frontend successfully calls and displays a response from \`/api/ping\`
- [ ] No manual steps are required beyond \`docker compose up\`" \
  "enhancement,phase:1"

echo "==> Creating Phase 2–5 high-level issues..."

create_issue \
  "Phase 2 — Financial Foundation" \
  "**Phase 2 — Financial Foundation**

Implement the core financial domain: customers with accounts, a double-entry ledger, deposits and withdrawals, internal transfers, and basic balance/transaction reporting. All logic should be well-tested since it underpins everything else.

**Major work areas**
- Customer and Account domain entities + EF Core mappings
- Double-entry ledger (every financial event produces balanced debit/credit pairs)
- Deposit and withdrawal transactions with rule enforcement
- Internal account-to-account transfers (atomic, balanced)
- Balance and transaction history API endpoints
- Unit and integration test coverage for all financial logic

> Individual issues for each work area will be created at the start of this phase." \
  "enhancement,phase:2"

create_issue \
  "Phase 3 — Initial Simulation" \
  "**Phase 3 — Initial Simulation**

Introduce simulated time and NPC customers. Time can be advanced by the player; NPC customers automatically generate financial activity when it does. All NPC behavior uses deterministic rules at this stage.

**Major work areas**
- Simulated time model with pause/resume/advance controls (persisted)
- NPC customer entities with basic behavioral attributes
- Deterministic NPC behavior rule engine (e.g. paychecks, rent payments)
- Wire NPC behavior to time advancement
- Predefined simulation events that affect NPC activity
- Tests for time advancement, NPC transaction generation, and event firing

> Individual issues for each work area will be created at the start of this phase." \
  "enhancement,phase:3"

create_issue \
  "Phase 4 — Management Gameplay" \
  "**Phase 4 — Management Gameplay**

Introduce the core management loop: the player's institution earns revenue, pays expenses, operates under capacity constraints, and pursues objectives. This is where the Build → Operate → Earn → Adapt → Expand loop comes together.

**Major work areas**
- Revenue and expense tracking for the player's institution
- Customer acquisition mechanics (marketing spend, product attractiveness)
- Operational capacity constraints (staff, tech, infrastructure)
- Business objectives with rewards and unlock progression
- Basic macroeconomic conditions (boom/recession) affecting NPC behavior
- Tests for all gameplay systems

> Individual issues for each work area will be created at the start of this phase." \
  "enhancement,phase:4"

create_issue \
  "Phase 5 — Progression and Expansion" \
  "**Phase 5 — Progression and Expansion**

Add long-term depth: a technology unlock tree, new financial products (lending/credit), automation, new customer segments, expansion opportunities, and more sophisticated economic events.

**Major work areas**
- Technology unlock tree (online banking, mobile payments, automated lending)
- Lending and credit products (origination, repayment scheduling, default handling)
- Automation capabilities for scaled operations
- New NPC customer segments (small businesses, high-net-worth individuals)
- Expansion opportunities (second branch, new markets)
- Complex economic events (interest rate changes, housing market shifts)
- Tests for progression systems

> Individual issues for each work area will be created at the start of this phase." \
  "enhancement,phase:5"

echo "==> Creating Infrastructure issues..."

create_issue \
  "Infrastructure — Configure Google Cloud Run deployment" \
  "**Infrastructure & Ongoing**

Set up a Cloud Run service for the backend API. Configure the GitHub Actions pipeline to build and push a Docker image and deploy to Cloud Run on merge to main.

**Acceptance Criteria**
- [ ] Dockerfile exists for \`BankTycoon.Api\`
- [ ] CI pipeline builds and pushes the image to a container registry
- [ ] Cloud Run service is configured and receives deployments on merge to main
- [ ] Deployed backend is reachable via its Cloud Run URL" \
  "enhancement,infrastructure"

create_issue \
  "Infrastructure — Configure Google Cloud SQL" \
  "**Infrastructure & Ongoing**

Provision a Cloud SQL PostgreSQL instance for production. Configure connection pooling and secrets management so the Cloud Run service can connect securely.

**Acceptance Criteria**
- [ ] Cloud SQL PostgreSQL instance is provisioned
- [ ] Connection string is stored in Secret Manager, not in code or env files
- [ ] Cloud Run service connects to Cloud SQL successfully
- [ ] EF Core migrations can be applied to the production database" \
  "enhancement,infrastructure"

create_issue \
  "Infrastructure — Configure Playwright for end-to-end tests" \
  "**Infrastructure & Ongoing**

Add Playwright to the project and write end-to-end tests covering critical user flows. Integrate E2E tests into the CI pipeline.

**Acceptance Criteria**
- [ ] Playwright is installed and configured
- [ ] At least one E2E test covers a critical user flow (e.g. creating an account, making a deposit)
- [ ] E2E tests run in CI against a running stack
- [ ] Tests pass reliably without flakiness" \
  "enhancement,infrastructure"

create_issue \
  "Infrastructure — Keep repository documentation current" \
  "**Infrastructure & Ongoing**

As each feature is implemented, update or create documentation covering feature behavior, architectural decisions, and technical patterns. Documentation lives in \`docs/\` and is updated in the same PR as the implementation.

**Acceptance Criteria**
- [ ] A \`docs/\` directory structure is established
- [ ] Each significant feature or architectural decision has a corresponding doc
- [ ] PRs that introduce new patterns include documentation updates
- [ ] Docs are reviewed as part of the PR process" \
  "documentation,infrastructure"

echo ""
echo "Done! All issues created and added to the project board."
