# pstack for Conductor

Rigorous engineering workflows for Claude Code in [Conductor](https://conductor.build).

This plugin is a modified copy of [pstack](https://github.com/cursor/plugins/tree/main/pstack) by Lauren Tan ([poteto](https://github.com/poteto)), version 0.15.51, commit `aa9d1df`, used under the MIT License. See [LICENSE](./LICENSE). It is not affiliated with or endorsed by Lauren Tan or Cursor. Changes: no pull request merges, GitButler and Conductor support, teaching-style replies, and six skills and two scripts removed. The original is the place to look for the full guide.

## Installation

```shell
/plugin marketplace add aaimeraud/skills
/plugin install pstack@aaimeraud-skills
```

Install the whole plugin. Its skills read each other, so a skill copied alone does not work.

## Use

```text
/pstack:poteto-mode the search returns duplicates. repro first, then fix and verify.
/pstack:how does the login flow work?
```

`/pstack:poteto-help` helps you pick a skill. A skill runs only when you type its command, or when another pstack skill calls it.

## What the fork will not do

- Merge a pull request, or arm auto-merge. "Land" and "ship" end at "ready for you to merge".
- Delete a worktree, a workspace or a branch.
- Add a dependency, or change CI, a database schema or authentication, without asking first.

The rules are in [`docs/harness/conductor.md`](./docs/harness/conductor.md). They are instructions that the agent follows, not a technical lock, so keep branch protection and permission settings for a hard limit.

## Skills

`architect`, `arena`, `automate-me`, `benchmark-checklist`, `blast-radius`, `bro`, `correct`, `create-verification-skill`, `figure-it-out`, `how`, `in-your-own-words`, `interrogate`, `ketchup`, `maintain-verification-skill`, `no-comments`, `no-prose`, `poteto-help`, `poteto-mode`, `recall`, `reflect`, `reframe`, `sharpen`, `show-me-your-work`, `swarm`, `tdd`, `teach`, `technical-writing`, `typescript-best-practices`, `unslop`, `why`.

The 24 `principle-*` skills hold one rule each. `poteto-mode` reads them when they apply.

## Left out

- Skills: `setup-pstack`, `create-formal-verification-skill`, `maintain-formal-verification-skill`, `make-bot-ui`, `ketchup-video`, `statechart`.
- Scripts of `poteto-mode`: `watch-pr` (with its installer `bootstrap.ts`) and `worktree-audit.sh`.
- The `worktree-cleanup` playbook, and the original guide.
- The `cursor-team-kit` plugin, which the original uses, is replaced by skills built into Claude Code.

[`UPSTREAM.json`](./UPSTREAM.json) records the imported commit and the excluded paths. [`scripts/sync-upstream.sh`](./scripts/sync-upstream.sh) compares the fork with a newer version of the original.
