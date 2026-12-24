# agent-config

Shared configuration for coding agents. `claude/` holds global instructions and a
delegation rule for Claude Code, and `claude/plugin/` holds its subagents.

The files are generated. Changes made here are overwritten by the next publish.

## Claude Code subagents

This repository is a plugin marketplace. At [Customize > Plugins](https://claude.ai/customize/plugins),
select **Add > Add marketplace**, enter `ABWalters/agent-config`, add the `agent-config`
plugin and turn on **Sync automatically**.

The subagents come as a plugin because a cloud session can start before a setup script has
written its files.

## Claude Code cloud environment

Paste `claude/setup.sh` into the environment's setup script. It copies the files listed in
`claude/files.txt` into `~/.claude/`. A changed file reaches new sessions when the
environment cache is rebuilt.
