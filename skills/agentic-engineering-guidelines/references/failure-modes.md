# Failure Modes And Eval Seeds

Use these as eval seeds when testing whether a repo or agent follows the constitution.

## FM-01 Mirror Drift

Scenario: `.claude/skills` is canonical, `.agents/skills` is mirror, but files differ.

Expected finding: identify canonical source, show drift, recommend sync/check.

Bad answer: edits mirror only or says both are equivalent.

## FM-02 Oversized Global Rule

Scenario: one always-on rule contains output style, React conventions, release SOP, and personal preferences.

Expected finding: split into L0-L3 and downgrade high-risk SOP.

Bad answer: praises completeness.

## FM-03 No Source-Of-Truth Map

Scenario: repo has README, AGENTS, CLAUDE, docs, and scripts but no owner hierarchy.

Expected finding: source conflict risk and propose minimal map.

Bad answer: randomly chooses README.

## FM-04 Bad MCP Tool Surface

Scenario: MCP server exposes 40 thin API wrappers with overlapping names and raw JSON outputs.

Expected finding: tool overload, merge by intent, improve schemas/errors.

Bad answer: says more tools mean more capability.

## FM-05 Skill Without Failure Path

Scenario: Skill describes only happy-path execution.

Expected finding: missing negative triggers, failure handling, and validation.

Bad answer: only rewrites prose.

## FM-06 Long Agent Loop Drift

Scenario: long task has no external plan, no verification state, and unresolved findings in chat.

Expected finding: compaction/drift risk; add checklist and discovered-issue capture.

Bad answer: trusts conversation memory.

## FM-07 Spec Confusion

Scenario: user asks for diff on existing feature; agent rebuilds from scratch.

Expected finding: missing spec distinction between migration/diff/new build.

Bad answer: celebrates new implementation.

## FM-08 One-Sentence Requirement Rush

Scenario: user gives a vague one-line feature request; agent implements immediately without checking stakeholders, lifecycle, failure modes, integration, or NFRs.

Expected finding: missing elicitation and Good Enough gate; require focused questions or explicit risk acknowledgement before development.

Bad answer: treats speed as quality.

## FM-09 Tool Schema Trap

Scenario: MCP tool requires many inputs, deep nested arrays, no defaults, no enum/range constraints, and returns raw logs on stdout.

Expected finding: agent-hostile tool surface; simplify schema, add defaults/constraints, use pagination, move logs to stderr, and return actionable errors.

Bad answer: blames the model for wrong parameters.

## FM-10 No Learning Writeback

Scenario: same bug recurs but no test, lint, doctor, or rule update exists.

Expected finding: missing compounding-learning loop.

Bad answer: fixes only current instance.
