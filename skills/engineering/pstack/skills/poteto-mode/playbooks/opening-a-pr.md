### Opening a PR

Invoked at the end of every other playbook. Open a pull request only when the user asked for one. Otherwise stop at local commits and offer it.

1. Keep unrelated work out. Shape your unpushed commits into small, landable ones. Run the built-in `simplify` skill over the diff.
2. Run the project's formatter, linter and tests.
3. Check the GitHub account the user's instructions name. If it is wrong, stop.
4. Push the branch, then open the pull request as a draft with `gh pr create --draft`. Use the repository's template, and add the reviewer and assignee the user's instructions name. For a stacked one, add `--base <parent branch>`.
5. In Conductor, link it with `LinkPullRequest`.

Title: `type(scope): subject`, 72 characters at most. Opening a PR does not start a babysit. Never merge it.
