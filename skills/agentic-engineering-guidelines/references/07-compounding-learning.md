# 07 Compounding Learning

Principle: each fix should teach the system when the lesson is durable.

## Writeback Targets

After non-trivial work, SHOULD consider:

- test coverage;
- lint/doctor script;
- Skill update;
- Rule update;
- source map/index update;
- known-trap note;
- dashboard/check output.

MUST NOT write permanent rules from one-off speculation.

MUST tie durable lessons to observed failures, repeated patterns, or explicit user preferences.

## Session Learning

Useful lessons answer:

- what failed;
- why the existing system allowed it;
- how to detect it earlier;
- where future agents should look;
- what check prevents regression.

## Audit Checks

- Are repeated failures converted into assets?
- Are workflow docs updated after workflow repair?
- Are old lessons pruned when harmful?
- Are source indexes updated after new knowledge is added?

## Failure Modes

- Same bug gets fixed repeatedly with no test.
- Review comments stay in chat and never become checks.
- Rules accumulate stale advice and degrade future tasks.
- Agents cannot find prior decisions because indexes are missing.
