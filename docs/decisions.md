# Decision Log

Significant technical and design decisions for the BankTycoon project. Entries should be brief — a sentence or two of rationale is enough. Full context lives in the project brief or the relevant card entry in `cards.md`.

---

## 2026-12 — Monorepo with independently structured applications

**Decision:** Use a single GitHub repository containing the backend, frontend, tests, and documentation. The backend (.NET) and frontend (React/TypeScript) remain independently structured with their own dependencies, build processes, and test runners.

**Rationale:** Keeps all project artifacts in one place for a solo developer while avoiding the complexity of a tightly coupled build system.

