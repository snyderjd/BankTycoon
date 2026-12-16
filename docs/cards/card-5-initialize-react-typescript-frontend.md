# Card 5 — Initialize React/TypeScript Frontend

**GitHub Issue:** [#5 — Phase 1 — Initialize React/TypeScript frontend](https://github.com/snyderjd/BankTycoon/issues/5)  
**Phase:** 1 — Project Foundation  
**Branch:** `feat/5-initialize-react-typescript-frontend`

## Description

Scaffold a new Vite + React + TypeScript application under `src/frontend/banktycoon-web/`. The goal is a clean, working frontend skeleton: dev server runs, build produces no TypeScript errors, and the app is ready to be built upon in future cards.

## Acceptance Criteria

- App scaffolded at `src/frontend/banktycoon-web/`
- `npm run dev` starts the dev server without errors
- `npm run build` produces a build with no TypeScript errors

## Plan

1. Use `npm create vite@latest` to scaffold the app with the `react-ts` template at `src/frontend/banktycoon-web/`.
2. Install dependencies (`npm install`).
3. Remove boilerplate content from `App.tsx` and `App.css` — replace with a minimal placeholder (e.g. a `<h1>BankTycoon</h1>`).
4. Remove or clean up `index.css` if the boilerplate content is not desired.
5. Verify `npm run dev` starts without errors.
6. Verify `npm run build` completes with no TypeScript errors.
7. Verify `npm run typecheck` (or `tsc --noEmit`) passes, if the Vite template does not include a dedicated typecheck script, add one to `package.json`.

## Notes

- Vite is the prescribed bundler per the project brief and tech stack. No alternatives needed.
- Keep the initial scaffold minimal — no routing, state management, or UI libraries at this stage. Those will be introduced when a concrete need arises.
- The `src/frontend/banktycoon-web/` path matches the monorepo structure defined in `docs/PROJECT_BRIEF.md`.
- Node version should be whatever is current in the environment; no `.nvmrc` or Node version pinning is needed yet unless a CI card requires it.

## Verification

- `npm run typecheck` — exits with code 0, no TypeScript errors.
- `npm run build` — exits with code 0; Vite builds to `dist/` with no TypeScript errors.
- `npm run dev` — dev server starts cleanly on the default Vite port (manual check).
