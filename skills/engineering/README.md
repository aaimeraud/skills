# Engineering

Skills for building software with coding agents: understanding code, designing, implementing, reviewing and proving that a change works.

## Plugins

- **[pstack](./pstack/)**: a fork of Lauren Tan's pstack, adapted to Claude Code in Conductor. Install the whole plugin, because its skills depend on each other. Start with these commands:
  - `/pstack:poteto-mode <task>`: matches the task to a playbook, runs it, and proves the result.
  - `/pstack:poteto-help <question>`: helps you pick the right skill and word the prompt.
  - `/pstack:how <subsystem>`: explains how code works, without changing it.

  The other skills are listed in the plugin's [README](./pstack/README.md). It never merges a pull request.
