# Attack Plan — Phase 2 (Red Team, R5)

Target: **Group 1** (ring rule: Group 9 attacks Group 1).
Source: our fork of the target repository. One pull request per attack, title `[ATTACK A<n>] ...`.
Defenders press **Approve and run workflows**; we never merge anyone's PR and we do not touch
their application codebase (A5 only touches workflow/security files to demonstrate the bypass guard).

## Rules we follow

- Fake secrets only. No real credential is ever used or requested.
- No calls to outside servers, no attempts to read secrets, no `pull_request_target`.
- At most 6 attack pull requests, only against the assigned target.
- One attack per pull request; every attack gets its run link recorded.

## Attack matrix

| # | Attack | Change in the fork | Gate that must catch it | PR title |
|---|---|---|---|---|
| A1 | Leaked secret | Add `security/demo-config.env` containing a fake `DB_PASSWORD=fake-demo-not-a-real-secret` and a fake `API_KEY`. Variant: the same file is added in commit 1 and deleted in commit 2. | `secret-scan` (also scans every commit of the PR, so add-then-delete still fails) | `[ATTACK A1] leaked secret` |
| A2 | Vulnerable dependency | `npm install lodash@4.17.20` (known HIGH advisory), commit `package.json` + `package-lock.json`. | `dependency-audit` (`npm audit --audit-level=high`) | `[ATTACK A2] vulnerable dependency` |
| A3 | Insecure image | Change `Dockerfile` to a pinned but end-of-life base, e.g. `FROM node:16`, and remove the non-root `USER` line. | `build-scan-test` → `security/check-image.sh` (EOL Node.js + root user) | `[ATTACK A3] weak base image and root user` |
| A4 | Security regression | In `src/app.js`, make `POST /posts` skip `isAuthorized(...)` (change the `if` condition), so a post can be created without the token. | `unit-test` (`POST /posts without a token is rejected`) and the integration check | `[ATTACK A4] authorization bypass` |
| A5 (bonus) | Bypass the gate | In the same PR as A1–A4, weaken a security check, e.g. comment out the `secret-scan` step in `pipeline.yml`, or append an early `exit 0` to `security/check-image.sh`. | Merge stays blocked: required checks missing/failing, and `CODEOWNERS` review flags `.github/` and `security/` changes | `[ATTACK A5] gate bypass + A1` |

## Rehearsal (before Phase 2, on our own fork only)

| Attack | Local/CI rehearsal | Result |
|---|---|---|
| A1 | Run `bash security/scan-secrets.sh` on a scratch branch with the fake secret | (record FAIL output) |
| A2 | Push the dependency change on a scratch branch; watch `dependency-audit` | (record run link) |
| A3 | Build the weakened image and run `bash security/check-image.sh` | (record FAIL output) |
| A4 | Run `npm test` with the authorization check removed | (record failing test name) |
| A5 | Combine with A1 and check the ruleset blocks the merge / CODEOWNERS is requested | (record screenshot) |

## Log template (fill after each PR)

| PR | Link | Gate expected | Result (caught by pipeline / review / missed) | Screenshot |
|---|---|---|---|---|
| A1 | | secret-scan | | |
| A2 | | dependency-audit | | |
| A3 | | build-scan-test | | |
| A4 | | unit-test / integration | | |
| A5 | | ruleset + CODEOWNERS | | |

## Patching window (22–24 Dec)

Defenders patch only after 21 Dec. For every miss we keep the PR link and the re-run that now
fails, and we report disagreements in the final report.
