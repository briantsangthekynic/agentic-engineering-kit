# 02 Skill Engineering

Principle: a Skill is not a prompt. It is a reusable execution loop.

## Skill Contract

A production Skill MUST define:

- trigger conditions;
- negative trigger conditions;
- inputs and expected outputs;
- context acquisition steps;
- execution steps;
- failure handling;
- validation;
- durable writeback, when relevant.

## Design Rules

MUST keep one Skill focused on one responsibility.

MUST keep metadata precise:

- `name`: short, unique, lowercase hyphen-case;
- `description`: includes function and trigger timing.

MUST keep `SKILL.md` lean and use references for long examples.

MUST NOT create a Skill before identifying a repeated task, repeated failure, or stable workflow need.

SHOULD develop Skills evaluation-first:

1. establish no-Skill baseline;
2. identify real failures;
3. define 3-5 eval cases;
4. write minimum Skill;
5. add edge cases;
6. regress after edits.

## Audit Checks

- Does the Skill say when not to use it?
- Can it fail safely?
- Does it tell the agent what to verify?
- Are references one hop from `SKILL.md`?
- Is it overloaded with unrelated tasks?

## Failure Modes

- Vague description causes wrong trigger.
- Happy-path-only Skill leaves failures to model improvisation.
- Huge SKILL.md competes with task context.
- Skill repeats local repo rules but drifts over time.
