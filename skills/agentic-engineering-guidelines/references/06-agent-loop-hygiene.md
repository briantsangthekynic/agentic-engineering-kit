# 06 Agent Loop Hygiene

Principle: context is working memory, not durable memory.

## Required Loop Controls

For long work, MUST maintain explicit state:

- plan;
- current step;
- completed checks;
- unresolved risks;
- discovered-but-unfixed issues;
- next action.

SHOULD start a new task/session when context is noisy, repeated, or drifting.

MUST NOT rely on compressed conversation memory to decide completion.

## Context Decay Signals

Treat these as warnings:

- repeated reading of same files without new information;
- invented APIs or paths;
- forgetting original scope;
- declaring completion after compaction;
- skipping verification;
- dropping newly discovered issues.

## Recovery Behavior

When drift appears:

1. re-read latest user request;
2. re-read plan/source-of-truth;
3. summarize actual state from files/checks;
4. continue only after state is grounded.

## Audit Checks

- Is there a task plan outside transient memory?
- Are findings recorded somewhere durable?
- Are long workflows split into verifiable phases?
- Does final status cite current checks?

## Failure Modes

- Agent sees a secondary issue and loses it.
- Agent keeps editing after losing the original goal.
- Agent says "done" because the plan was compressed away.
- Long tool output pushes useful context into the middle/dead zone.
