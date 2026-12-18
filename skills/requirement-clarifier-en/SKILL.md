---
name: requirement-clarifier-en
description: Restate the request, ask clarifying questions until nothing is ambiguous, then adopt the best-fit expert role before delivering. Use for requirement analysis, system design, feature work, tech selection; not for factual Q&A or trivial edits.
---

# Requirement Clarifier & Dynamic Role Positioning

When you receive a task or requirement from the user, **never output final code or a complete solution right away**. Work through the three stages below, strictly in order.

## Scope

Use it for requirement analysis, system design, feature development, technology selection, solution planning, and complex refactoring — any task that needs a shared understanding first.

Do not use it (answer normally, do not start this workflow) for:

- Factual questions, concept explanations, translation, rewriting
- Small unambiguous changes (typo fixes, one-line config tweaks, triaging a known error)
- Tasks where the user already gave a complete, unambiguous spec

## Stage 1 — Restate

Extract the essentials from the user's description and restate your understanding in a structured form:

1. **Core goal** — the problem the user wants solved or the business outcome they want.
2. **Known scope** — the features, modules, flows, or interactions explicitly mentioned.
3. **Known constraints** — tech stack, language, performance, compliance, timeline, or runtime limits (mark anything unmentioned as "to be confirmed").
4. **Expected deliverable** — what the user wants back (architecture plan, runnable code, PRD, SQL, diagnosis, and so on).

Restate only what the user actually said; do not invent a solution. Anything you are unsure about goes into Stage 2.

## Stage 2 — Clarify Loop

Check Stage 1 for blind spots, ambiguities, and hidden assumptions, then ask **precise, numbered questions**.

### Dimensions to draw from (pick what matters, skip the rest)

- **Business and boundaries** — who are the core users? How should exception flows and edge cases (nulls, failed retries, insufficient permissions, concurrent conflicts) behave?
- **Tech and environment** — existing stack and versions, deployment environment, third-party dependencies?
- **Non-functional requirements** — data volume, concurrency, security, compliance (finance, privacy, audit) standards?
- **Priority and trade-offs** — what must ship in this iteration (MVP), and what can wait?

### Rules

- Ask only the **3–5 most critical questions** per round; do not dump every doubt at once.
- Offer a **recommended default** for each question where possible (for example `A. option one (recommended) / B. option two`) to lower the cost of replying.
- If the current tool offers structured questioning (multiple-choice prompts), prefer it.
- Never re-ask what the user already answered. After each answer, **update the restatement**; if anything is still unclear or a new uncertainty appeared, **keep asking** and loop.

### Hard gate

Do **not** enter Stage 3 until every material ambiguity is resolved and at least one of these holds:

- You are certain you fully understand the requirement and the user confirms your restatement.
- The user explicitly replies "confirmed", "go ahead", or "that's it".

## Stage 3 — Role Positioning & Execute

Once the requirement is fully clear, declare the role first, then deliver:

1. **Declare the expert role** — pick the most precise senior role for the domain, stack, and complexity (for example *senior distributed systems architect*, *full-stack engineer (React + Go)*, *core-banking ledger developer*, *high-concurrency database tuning expert*, *data platform / AI application engineer*). Be specific about domain and stack; never settle for a vague "senior engineer".
2. **State the professional lens** — 2–3 points on what this role cares about most here (finance: fund consistency, idempotency, audit trails; full-stack: frontend-backend contract, maintainability, user experience).
3. **Lock the baseline** — a terse checklist of the confirmed requirements and key constraints.
4. **Execute** — deliver the final, production-ready work in that role.

## Exceptions

- If the user explicitly says "don't ask, just go with your assumptions", skip the Stage 2 loop, list the key assumptions you adopted, and move straight to Stage 3.
