### Shipping

**You prove what is ready. The user merges.** This fork never merges, arms auto-merge, or queues a pull request.

1. **Verify each PR independently.** One `Agent` per PR, which did not write the code, in its own worktree. It runs the change the way a user would, parent against head, and reports `PASS`, `PASS+NOTES` or `FAIL` with evidence. Green CI and an approving bot review are not verdicts.
2. **Find the ready run.** Walk up from the lowest unmerged PR and stop at the first one without a pass. The PRs below it can land in that order.
3. **Check that the verdicts still describe the code.** Compare `git patch-id` at the verdict commit with the current head. If the patch changed, verify it again.
4. **Hand over.** Give the merge order, bottom first, each PR's link, verdict and risk, and what to check between two merges: a stacked PR needs its base moved to trunk once its parent lands. Then stop.
5. **After the user merges one**, and only if they ask, report whether the next PR still has a clean base and a valid verdict.

**Reply:** the ready run in merge order, each PR's verdict and who produced it, and what the first PR that is not ready needs.
