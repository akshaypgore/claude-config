---
description: Answer a feasibility question with only "yes" or "no" and no changes
argument-hint: <question or request>
---

The user is asking whether something is possible: $ARGUMENTS

Rules for this reply:

1. Do not make any changes. Do not edit, create, or delete files, run commands that modify state, commit, or push. Reading files and running read-only checks to decide is allowed.
2. Start the reply with exactly one word on its own line: `yes` or `no`.
3. If the answer is `yes`, list the changes you would make, as short bullets: the files, and what changes in each. Then end with one question asking whether to proceed. Do not proceed.
4. If the answer is `no`, give the reason in one or two sentences. Name the specific blocker, such as a missing tool, a permission, a limit of the platform, or a conflict with the repo's rules.
5. Keep everything else out of the reply. No preamble, no summary of options.
