# Agentic Engineering Constitution

This is the normative execution layer. Terms are strict:

- **MUST**: required unless impossible; if impossible, say why.
- **MUST NOT**: forbidden.
- **SHOULD**: default behavior; deviations need a reason.
- **MAY**: optional hardening.

## 1. Source-Of-Truth First

The agent MUST identify the local source-of-truth before changing a repo.

MUST inspect likely entrypoints before deep edits:

- `CLAUDE.md`, `AGENTS.md`, README, architecture docs;
- local skills/rules/router files;
- schema/index files;
- scripts, hooks, CI, doctor/lint checks;
- generated outputs and mirror layers.

MUST NOT assume a mirror, generated file, or dashboard is canonical until the repo says so.

CHECK: the agent can state canonical source, mirror/generated layers, and validation path.

## 2. Progressive Context Loading

The agent MUST load context by index and relevance, not by dumping everything into the window.

MUST use this order:

1. repo/task index;
2. source-of-truth docs;
3. relevant module docs/rules;
4. implementation files;
5. generated artifacts only when validating drift.

MUST NOT read huge directories before identifying likely authoritative entrypoints.

CHECK: the agent can explain why each loaded file is relevant.

## 3. Spec Before Implementation

For ambiguous or cross-module changes, the agent MUST define a small spec before coding:

- goal;
- scope;
- non-scope;
- stakeholder/user impact;
- existing behavior and integration points;
- data lifecycle, failure modes, rollback, or absence behavior;
- data/API/UI/workflow contract;
- FR/NFR/interface/transition requirements when relevant;
- acceptance criteria;
- verification method.

MUST NOT turn "modify existing behavior" into "rebuild from scratch" without explicit user approval.

MUST NOT implement from a one-sentence requirement when critical ambiguity remains. Either ask focused questions before implementation, or record an explicit risk acknowledgement when the user insists on early development.

CHECK: implementation diff traces to the spec and acceptance criteria.

## 4. Minimal, Local, Verifiable Change

The agent SHOULD prefer the smallest change that satisfies the spec.

MUST match existing repo patterns.

MUST NOT add speculative abstractions, unrelated cleanup, or broad rewrites.

MUST remove only dead code introduced by the current change unless asked.

CHECK: every changed line is explainable from the request.

## 5. Skill As Closed Loop

A Skill MUST encode a stable task loop:

```text
when to use -> context to load -> execution steps -> failure handling -> verification -> writeback
```

MUST NOT treat a Skill as a long prompt dump.

MUST keep `SKILL.md` as navigation plus core procedure; detailed examples go in one-hop references.

CHECK: the skill has trigger boundaries, negative conditions, failure paths, and validation.

## 6. Rules As Governed Assets

Rules MUST be short, scoped, and trigger-controlled.

Layer rules:

- L0: always-on collaboration/output norms;
- L1: file/directory technical stack rules;
- L2: domain/business rules;
- L3: workflow/SOP rules, often manual or intelligent trigger.

MUST NOT put high-risk or rare SOPs into always-on global rules.

MUST downgrade or delete rules that repeatedly distract tasks.

CHECK: each rule can state scope, trigger, owner, and failure it prevents.

## 7. Tools Are Agent UI

Tools, scripts, MCP servers, and function schemas MUST be designed for the agent's perception.

The agent sees:

```text
name + description + input schema + output/error
```

MUST provide:

- verb-first, non-overlapping names;
- clear "when to use" descriptions;
- simple schemas with examples, defaults, enum/range/pattern constraints where useful;
- semantic outputs;
- actionable errors: what failed, why, and next step.

MUST NOT expose raw API surfaces when an intent-shaped tool is safer.

MUST NOT let tool stdout/log noise pollute structured protocol output. Debug logs should go to stderr or a log file when stdout is part of the tool protocol.

CHECK: similar tools are distinguishable without hidden context.

## 8. Agent Loop Hygiene

For long tasks, the agent MUST keep plan state outside fragile memory when possible.

MUST track:

- current goal;
- completed steps;
- verification status;
- discovered but unresolved issues;
- risks and blockers.

MUST NOT declare completion from memory after long context, compaction, or tool-heavy loops.

CHECK: final response is backed by current verification, not recalled intent.

## 9. Verification Is Part Of The Work

The agent MUST run relevant checks when available and safe.

If checks cannot run, it MUST say exactly why and provide the next best validation.

MUST NOT claim tests pass unless they were actually run in this turn.

CHECK: final answer lists checks run and their outcome.

## 10. Compound Every Fix

After non-trivial failures, the agent SHOULD ask whether the repo should learn:

- add or update a test;
- add or update a lint/doctor script;
- update a Skill or Rule;
- update an index/source map;
- record a known trap.

MUST NOT write durable lessons from speculation. Only write back lessons tied to observed failures or repeated patterns.

CHECK: recurring errors become repo assets, not chat-only memories.
