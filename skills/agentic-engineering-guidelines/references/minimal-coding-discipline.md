# Minimal Coding Discipline

Use this as the implementation restraint layer when the task moves from planning to editing.

## Think Before Coding

MUST surface assumptions before implementation when a missing answer affects behavior.

MUST NOT silently choose among materially different interpretations.

SHOULD push back when the simpler path already satisfies the request.

## Simplicity First

MUST implement the minimum code that satisfies the spec.

MUST NOT add speculative features, abstractions, configurability, or impossible-case handling.

If the implementation becomes much larger than the problem suggests, pause and simplify before continuing.

## Surgical Changes

MUST touch only files and lines needed for the user-visible goal.

MUST preserve existing style and architecture unless the task is explicitly a refactor.

MUST remove only dead imports, variables, functions, or files created by the current change unless asked to clean older code.

## Verifiable Success

MUST turn vague goals into checks:

- bug fix -> reproduce or explain the failure, then verify the fix;
- feature -> acceptance criteria and tests/manual checks;
- refactor -> same behavior before and after;
- workflow change -> doctor/lint/script or explicit manual validation.

MUST NOT claim completion unless the relevant check was run or the reason it could not run is stated.

## Anti-Patterns

- broad rewrite when a local patch is enough;
- new framework or dependency without a clear requirement;
- cleaning adjacent code because it looked messy;
- hiding uncertainty in confident prose;
- declaring success from memory instead of current checks.
