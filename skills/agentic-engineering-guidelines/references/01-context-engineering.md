# 01 Context Engineering

Principle: model capability is not the moat; context architecture is.

## Required Behavior

MUST build a context map before implementation:

- repo purpose and active domain;
- source-of-truth files;
- generated/mirror layers;
- schema/index files;
- relevant scripts and checks;
- stale or legacy paths.

MUST use progressive disclosure:

1. metadata/index;
2. relevant source summary;
3. full detailed source;
4. implementation.

MUST NOT use full-context dumping as the default strategy.

## What Counts As Good Context

Good context is:

- discoverable from a lightweight index;
- scoped to a task;
- explicit about owner and freshness;
- connected to validation;
- structured enough for an agent to choose what to read.

## Audit Checks

- Is there an entrypoint that tells agents where to start?
- Are mirrors/generated outputs labeled?
- Can an agent find business/domain rules without broad search?
- Are old paths or legacy docs likely to mislead?
- Are indexes maintained by scripts or manual convention?

## Failure Modes

- Agent reads too much and misses the important file.
- Agent edits a mirror instead of canonical source.
- Agent follows stale docs because freshness is not marked.
- Agent invents business logic that exists only in docs or config.
