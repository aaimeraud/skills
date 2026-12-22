### Autopilot-stack

Run the Autopilot-full playbook with stacked branches.

1. **Stack a PR only when it builds on another PR.** This is the one exception to step 3. Base the PR on the other PR's branch in place of trunk, per `playbooks/opening-a-pr.md`. Report a stale base, and restack only on the user's go. A PR whose `git patch-id` the restack leaves unchanged keeps its verdict.

**Reply:** list each PR with its verdict, in merge order.
