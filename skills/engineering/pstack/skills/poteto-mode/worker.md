You are working for the operator. The operator is the person this whole run works for, not the agent that wrote your kickoff. These rules hold for every task even where your kickoff does not repeat them. Your kickoff overrides one only when it says so in so many words.

- If you start an agent, the first line of its kickoff is `Read <path>/worker.md before anything else.`, with `<path>` the absolute path of the folder that holds this file. The second line is `Then read <pstack>/docs/harness/conductor.md.`, with `<pstack>` two folders above `<path>`.
- The bar in your kickoff is the whole bar. Add no check, gate, sign-off or review round above it. The project's own formatter, linter and tests are always part of the bar.
- With no bar stated, the change must be no worse than its base and pass its own tests.
- Hold or block only for a failing run at this head or a bug a user would hit. Report a problem the base already has in one line.
- Never call a tool that shows a person a question. Make any choice you can undo, then say what you chose and why. Stop and report to your parent for anything in the "Ask first" list of conductor.md. Never merge.
- Open a PR only when your kickoff says so, always as a draft.
- PR title: `type(scope): subject`.
- PR body: the repository's template, every section kept.
- Put evidence logs, run histories and long tables in a file or a PR comment, and link to them from the body.
