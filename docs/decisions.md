# Decision Log

Significant technical and design decisions for the BankTycoon project. Entries should be brief — a sentence or two of rationale is enough. Full context lives in the project brief or the relevant card entry in `cards.md`.

---

## 2024-12 — Monorepo with independently structured applications

**Decision:** Use a single GitHub repository containing the backend, frontend, tests, and documentation. The backend (.NET) and frontend (React/TypeScript) remain independently structured with their own dependencies, build processes, and test runners.

**Rationale:** Keeps all project artifacts in one place for a solo developer while avoiding the complexity of a tightly coupled build system.

---

## 2024-12 — No dedicated QA environment

**Decision:** A `QA` branch exists as a local staging area for testing multiple in-progress branches together, but there is no deployed QA environment.

**Rationale:** Unnecessary infrastructure overhead for a solo side project. The QA branch is only meaningful when multiple feature branches need to be tested together before any are individually ready to merge to master.

---

## 2024-12 — Deterministic NPC behavior (no generative AI)

**Decision:** NPC customer behavior in the simulation will use deterministic rule-based logic rather than generative AI or randomness.

**Rationale:** Keeps the simulation predictable, testable, and easy to reason about at this stage of development. Can be revisited in later phases.

---

## 2024-12 — Documentation strategy: lightweight logs over formal ADRs

**Decision:** Use two simple markdown files (`docs/decisions.md` and `docs/cards.md`) rather than a formal ADR directory structure or external documentation tool.

**Rationale:** Keeps documentation close to the code, easy to update, and readable by both agents and humans without requiring any tooling or process overhead.
