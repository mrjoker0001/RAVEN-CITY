# RAVEN CITY — AI Team Development Workflow

## Team roles
- **Founder / Game Director:** owns the vision, priorities, approvals, and hands-on playtesting.
- **ChatGPT — Lead Developer:** maintains the main architecture, repository, integration, implementation plan, and milestone verification.
- **Claude — Engineering Partner:** performs scoped research, independent design reviews, prototypes, and code tasks on isolated branches or as patch files.

## Branch policy
- `main`: approved, stable project baseline.
- `develop`: integration branch for accepted work.
- `feature/<name>`: focused implementation work.
- `claude/<task-name>`: Claude-owned isolated tasks.
- Never have two contributors edit the same file concurrently. Each contribution must identify its base commit and changed files.

## Contribution checklist
1. State the task, acceptance criteria, and files allowed to change.
2. Work from the latest agreed branch/commit.
3. Keep changes focused; do not silently change approved game design.
4. Include setup steps, test steps, results, limitations, and screenshots/logs where relevant.
5. Review changes before merging into `develop`; promote to `main` only after milestone verification.

## Build and release discipline
- Do not call a milestone playable until an actual build has been produced and tested.
- Every milestone should include a build/artifact where feasible, a test checklist, known issues, and a short change log.
- Keep platform-specific code behind interfaces so Android is the first target without blocking later PC and console ports.
- Treat PlayStation support as a future port subject to official developer access, SDKs, platform requirements, and certification.

## Current project guardrails
- The engine has **not** yet been selected. Complete the Godot 4.x vs Unity vs Unreal Engine 5 evaluation before committing engine-specific project files.
- Start with a small, polished, measurable vertical slice rather than attempting a full open world immediately.
- Do not commit secrets, API keys, credentials, private signing keys, or personal data.
- Multiplayer economy, identity, inventory, and persistence must be designed with server authority; do not trust clients for valuable state.
