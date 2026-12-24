# agent-config

Shared configuration for coding agents. `claude/` holds global instructions, a delegation
rule and subagents for Claude Code.

The files are generated. Changes made here are overwritten by the next publish.

## Claude Code cloud environment

Paste `claude/setup.sh` into the environment's setup script. It copies the files listed in
`claude/files.txt` into `~/.claude/`. A changed file reaches new sessions when the
environment cache is rebuilt.
