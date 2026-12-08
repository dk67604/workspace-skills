---
name: software-engineering
description: Implement or review software changes and prepare engineering design notes, runbooks, and release communications.
---

Trace the requested behavior through callers, data models, and existing tests before changing code. Reuse the repository's patterns and preserve supported inputs and compatibility unless the task changes them. Consider partial failure, retries, and concurrency where the affected operation can encounter them. Use the engineering-tooling skill for repository commands and verification.

For a review, focus on behavior, design, complexity, and test coverage relevant to the change. Give actionable findings with the affected location, triggering conditions, impact, and evidence. Check user-facing behavior through its normal entry point when practical. [Google's code review guidance](https://google.github.io/eng-practices/review/reviewer/looking-for.html)

Match detail to the reader. For a design note, capture the problem, constraints, options, decision, and trade-offs supported by the evidence. For incident reporting, separate observed events and impact from hypotheses about causes. For a runbook, use verified commands and show expected results and recovery steps where applicable. Preserve exact identifiers, versions, and error text.
