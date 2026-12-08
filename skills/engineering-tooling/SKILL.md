---
name: engineering-tooling
description: Use Git, repository tooling, debuggers, test runners, and CI to implement and verify software changes.
---

Inspect repository instructions, working-tree changes, package manifests, lockfiles, and CI configuration. Use the project's existing build, test, and lint commands. Preserve the user's local changes.

For a bug, reproduce the ordinary failure with a focused test, debugger, logs, or a minimal input. Record expected and observed behavior. Trace it through the normal entry point and rerun the same check after a fix. Use the same inputs when comparing performance.

Review the diff for changed behavior and run the smallest relevant checks first. Before handoff, run broader checks when the change affects shared behavior. On GitHub, use the available connector or GitHub CLI to inspect PR status and failed checks. Report the failing job and actionable error with the commands and outcomes you verified.

For a tool the user is learning, give the verified next command, explain what it shows, and identify how to recognize success. For local PR review, check the working tree first and use GitHub's documented workflow. [GitHub Docs for checking out PRs](https://docs.github.com/en/pull-requests/how-tos/review-pull-requests/checking-out-pull-requests-locally)
