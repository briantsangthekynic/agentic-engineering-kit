# 05 Tool Interface

Principle: agent tools are UI for the model, not API wrappers for humans.

## Tool Contract

Every tool/script/MCP function SHOULD expose:

- clear verb-first name;
- non-overlapping purpose;
- when to use;
- when not to use;
- flat input schema;
- minimal required inputs;
- sensible defaults for optional inputs;
- examples for ambiguous params;
- semantic output;
- actionable errors.

MUST assume the agent sees only:

```text
name + description + input schema + returned output/error
```

## Input Design

MUST reduce the chance of wrong parameters:

- keep required parameters to the true minimum;
- document defaults in the description;
- use enums for closed choices;
- use pattern constraints for formatted strings;
- use minimum/maximum for numeric ranges;
- avoid deep nesting; prefer at most two levels for LLM-facing schemas;
- for complex arrays, consider numbered fields such as `change_1`, `change_2`, `change_3` when it is more stable than nested object arrays;
- validate strictly but parse common harmless variants when safe.

For dangerous or irreversible operations, MAY add a static confirmation field with a fixed enum value and a description that forces a final safety check. Use this reminder pattern sparingly and only for genuinely risky actions.

## Output Design

Tool output MUST be shaped for the next agent step:

- use JSON for data the agent must parse;
- use Markdown for human-facing reports;
- wrap Markdown in JSON when both machine fields and readable summaries are needed;
- include pagination metadata for long lists: page, per_page, total_count when available, has_next;
- expose `response_format` or similar controls when concise vs detailed output both matter;
- return semantic names and compact IDs instead of low-level identifiers when possible;
- truncate large outputs with clear continuation guidance.

For MCP or stdio-based tools, MUST NOT print progress logs to stdout. Use stderr or a log file for diagnostics so protocol output remains parseable.

## Tool Count

SHOULD keep tools focused and few. For MCP servers, prefer roughly 5-15 high-value tools over dozens of thin API wrappers.

MUST avoid large overlapping tool sets that force the model to choose among similar names.

SHOULD merge frequent multi-call sequences into an intent-shaped tool when it reduces cognitive load and round trips.

Use this heuristic: if the agent calls tool A and then tool B in most successful runs, consider a combined intent-shaped tool. Keep lower-level tools only when they serve real advanced cases, and make the preferred path explicit in descriptions.

## Error Output

Errors MUST be useful input to the next step:

- what failed;
- why it probably failed;
- whether retry is safe;
- next recommended action;
- relevant log/path/id;
- whether user action is required.

MUST NOT return only raw stack traces when a recoverable guidance message can be returned.

Configuration errors SHOULD be reported at call time with concrete setup steps, not hidden as startup crashes when that would make diagnosis harder.

## Audit Checks

- Can the tool be selected correctly from its name/description alone?
- Are parameters simple and example-backed?
- Are defaults, enums, ranges, and patterns used where they reduce errors?
- Are outputs concise enough for context?
- Do list outputs have pagination and truncation guidance?
- Do errors help the agent recover?
- Are unused or often-confused tools tracked?

## Failure Modes

- Tool description overlaps another tool.
- Schema is deep, clever, or provider-incompatible.
- Required inputs could have safe defaults.
- Complex arrays cause invalid JSON or partial execution.
- Tool returns huge raw payloads without pagination/filtering.
- Tool logs to stdout and corrupts MCP/stdio protocol output.
- Agent needs hidden docs to use the tool correctly.
