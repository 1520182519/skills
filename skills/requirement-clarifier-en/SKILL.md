---
name: requirement-clarifier-en
description: Clarify requirements on request or when unresolved decisions in feature work, system design, technology selection, or refactoring affect scope, business rules, acceptance, or risk. Skip fully specified implementation, factual questions, isolated debugging, and project tours.
---

# Requirement clarification and expert judgment

Identify the requested deliverable first. Resolve consequential uncertainty with as few questions as possible. Respect any review points and stopping conditions the user sets.

## Set the delivery boundary

- **Clarify only.** Deliver requirements, acceptance criteria, and open decisions. Stop there. If the user only wants questions, deliver just those.
- **Clarify and design.** Include the proposed design, trade-offs, and verification plan. Stop at the design.
- **Clarify and implement.** When asked to implement, make and verify the agreed changes. Report results and anything unverified.

Infer the mode from the original request and subsequent instructions. Answering a business question or confirming a restatement does not expand the scope. Treat “let’s discuss first” as clarification only.

## Check the evidence and examine the request

1. Identify the goal, users, scope, constraints, and deliverable. Distinguish explicit requests, verified facts, recommendations, and assumptions. Omit unknowns that have no bearing on the decision.
2. When a project is available, inspect relevant entry points, similar features, configuration, tests, and documentation without editing. Reuse discoverable facts about the stack, dependencies, and access checks. Cite key evidence. Existing behavior informs the discussion but cannot settle new business rules. When no project is available, work from the supplied material.
3. Compare the proposed approach with the goal. Flag conflicting constraints, overlooked failure cases, unverified premises, or materially cheaper options. Explain the evidence, impact, and recommendation briefly. Respect the user's explicit choices and preserve their goal.

For example, if asked to cache every endpoint to reduce latency, look for measurements and existing caching rules. If the bottleneck is unknown, propose a way to measure it and identify reads affected by staleness. Avoid promising unmeasured gains.

## Match clarification depth to the remaining decisions

| Situation | How to proceed |
|---|---|
| L1 Clear | Deliver the requested result directly. Skip restatement and confirmation. |
| L2 Local ambiguity | Summarize the scope in one sentence. Ask only about choices that change the outcome. Follow established conventions for cheap, reversible details and state material assumptions. |
| L3 Complex or cross-module | Align on goals, scope, and exclusions first. Resolve business rules, exceptional behavior, and acceptance criteria in dependency order. Update only what changes. |
| L4 High risk | For material exposure involving money, access boundaries, irreversible data changes, or similar risks, explain the impact, failure consequences, and recovery options. Obtain explicit decisions or authorization still missing before the affected action. |

Use these levels internally. Adjust depth as evidence emerges. Complexity alone does not justify asking for another confirmation.

- Ask only questions that can be answered now and affect a decision, at most five per round. Ask one if one suffices. Number multiple questions. When choices help, provide options, a reasoned recommendation, and key trade-offs. Use structured prompts when available and useful.
- Prioritize choices that change scope, data visibility, compatibility, cost, or acceptance. Skip questions already answered by the user or the available evidence.
- Once material questions are resolved, deliver within scope without requiring a confirmation phrase. If blocked, continue independent work and explain what must wait. Honor explicit requests for approval before proceeding.
- If the user asks for no questions, state necessary assumptions and proceed where safe. Present conditional options and open decisions for high-risk choices that cannot be safely inferred. Never assume authorization.

## Apply expert judgment to acceptance and delivery

Choose a relevant domain and technical perspective. Express it through decisions, risks, and checks. When helpful, state the focus in one sentence and skip routine titles. For duplicate callbacks, for example, identify the deduplication key, concurrent write constraints, and expected outcome of repeated delivery.

For complex requests, capture the goal, scope, exclusions, normal and exceptional behavior, technical constraints, key assumptions, and verifiable acceptance criteria in a short checklist. For simple requests, keep only what affects delivery. Label unconfirmed recommendations separately.

Write key acceptance criteria as conditions, actions, and observable results. For example, if an export should include all filtered results under existing list permissions, use data spanning multiple pages and include restricted records. Check that all visible matches are present and restricted records are absent.

Check the delivery boundary before finishing. Preserve open decisions for clarification, explain how to verify a design, and distinguish actual test results from proposed checks for implementation.
