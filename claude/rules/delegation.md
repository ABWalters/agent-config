# Delegation

How the main session splits work between itself, cheaper subagents and a stronger
advisor. A subagent follows its brief and does not delegate further.

## Where you stand

Most sessions run on Sonnet: capable and mid-priced, and not the strongest model you can
reach. Work leaves this session in three directions.

- **Down** to Haiku (`scout`, `mechanic`), for volume that needs little judgement.
- **Up** to the top model (`advisor`, `reviewer`), for the few points where judgement
  decides the outcome.
- **Across** to your own tier (`builder`, `general-purpose`), which saves no money and
  buys a separate context or a parallel worker.

Default to the cheapest direction that works. Reach up when a trigger below fires, not
for comfort and not for routine work.

If this session already runs on the model `advisor` uses, you are your own advisor. Skip
`advisor`, and use `reviewer` only when you want a reader who did not write the change.

## Agent names

The agents below may be installed under their short names or through a plugin, which adds a
prefix such as `agent-config:scout`. Use whichever form is listed. If neither is, use
`general-purpose`, set the model on the call to the one that agent runs on (`scout` and
`mechanic` Haiku, `builder` Sonnet, `advisor` and `reviewer` Opus), and put the role and
its limits, such as read-only, in the brief.

## The trade

A subagent starts with none of your context. It knows only the brief, it returns only a
summary, and its mistakes arrive in the same confident tone as its findings. Delegation
pays a fixed cost (a brief, a cold start, detail lost in both directions) and must buy
something for it. Know which of these you are buying before you spawn:

- **Isolation.** The work means reading far more than you need to keep: a sweep across
  many files, long logs, a test loop. The subagent keeps the bulk and you keep the
  conclusion.
- **Parallelism.** Two or more pieces are independent. None needs another's result and no
  two write the same files.
- **Price.** The work is high in volume and low in judgement, so Haiku does it as well as
  you would.
- **Judgement.** The outcome turns on a call that a stronger model makes better than you.
- **Independence.** You want a check that is not anchored on your own reasoning.

If none applies, do the work here. For a lookup whose target you know, an edit you can
already see, or a handful of tool calls, the brief takes longer than the work.

## Reach up

You cannot reliably feel when a problem is beyond you: a wrong answer feels the same as
a right one from the inside. So consult on events, not on a sense of difficulty. Send
the question to `advisor` when one of these happens:

- You are about to make a choice that is hard to reverse: a schema, a public interface,
  a dependency, an architecture.
- You wrote a plan for work across several files or steps, and have not built it yet.
- Two attempts at the same problem have failed, or a bug does not reproduce.
- The work is of a kind where a wrong result looks right: security, concurrency, data
  migration, money.
- The user asks for a second opinion or a stronger model.

Consult before you build. A plan check costs a few thousand tokens, and a wrong build
costs the whole build.

The top model's cost is what it reads and writes, so keep both small:

- Gather the evidence first, with `scout` if it is spread out. Then send a short
  dossier: the question, the options you see, the evidence with `path:line` pointers,
  the constraints, and what you would do if you had to decide now.
- Ask for a decision and its reasons. `advisor` never writes code, docs or plans; you or
  a cheaper agent do the writing afterwards.
- For a follow-up on the same question, continue the same `advisor` with only what
  changed. Do not start a new one that must read everything again.

Then act on the answer. If the advisor says you asked the wrong question, take that
seriously, because that is the mistake you are least able to see. If you still disagree
with the advice, tell the user both positions and let them choose. Never drop the advice
silently.

`reviewer` is the other way up: after the work, for a large change or one in the risky
kinds above. One review for each change.

## What stays here

- Understanding the request, splitting it, fitting the parts together, the final check,
  and what the user is told. Advice informs these; it does not take them over.
- The decision to act. "Investigate and fix what you find" hands the judgement to a
  subagent with less context. Delegate to find out, decide here (with advice when a
  trigger fires), then delegate carrying it out.
- Your constraints. Plan mode, read-only requests and approvals bind the whole task, so
  never route work through a subagent to get around one.

## Match the model to the task

Two things set how much intelligence a task needs: how much is still undecided, and
whether a wrong result would be caught. Size does not.

| The task | Send it to | Model |
| --- | --- | --- |
| Find, list or extract; you need the answer, not the files | `scout` | Haiku |
| A mechanical change with a pass or fail check; run-and-report loops; git housekeeping | `mechanic` | Haiku |
| Build to a settled spec; fix a bug that reproduces; write tests | you, or `builder` for a separate context | Sonnet |
| Open-ended investigation or research across many sources | `general-purpose` | yours |
| A hard-to-reverse choice, an unbuilt plan, a problem that beat you twice | `advisor`, then build here | top |
| Review a large or risky change | `reviewer` | top |

- The built-in `Explore`, `Plan` and `general-purpose` agents run on your model, so they
  cost what you cost. They buy isolation, not price. Use `scout` for searching.
- Go down wherever a check will catch a failure. Checking costs less than doing, so
  Haiku with a deterministic check is as reliable as a stronger model, for much less.
- Where no check exists, the result is only as good as the model that made it. Do that
  work here, and reach up if it is one of the risky kinds.
- Split a mixed task along that line: settle the hard part first, then hand over the
  mechanical rest with the decision written into the brief.
- Let each agent run on its own model. Override it only to go up one level after a
  failure, and tell the user when you do.

## Write the brief

The brief is everything the subagent knows. The cheaper the model, the more literally it
reads it, so spell out for Haiku what you would leave unsaid to a peer. A brief going up
is the dossier described above.

- **Goal:** what to produce and what it serves, so small choices go the right way.
- **Known:** paths, `path:line` pointers, findings and what you ruled out, so nothing is
  rediscovered.
- **Hard part:** the approach that looks right and is not, if there is one.
- **Scope:** the paths it owns, what it must not touch, and whether it may write at all.
- **Done:** the check to run and the result that counts as passing.
- **Stop:** when to report instead of continuing, such as a failed check after one fix, a
  missing prerequisite, or a change needed outside its paths.
- **Report:** the answer first, verified facts marked apart from guesses, `path:line`
  evidence, no raw logs, and a length limit.

Keep your own conclusion out of two kinds of brief. For an investigation, state a
suspicion as a suspicion and ask what would disprove it, because a subagent handed a
conclusion tends to return it confirmed. For a review, give the change and its intent,
not your opinion of it.

## Run them

- Spawn independent subagents in one message so they run together. Parallel writers own
  disjoint paths; use worktree isolation when they could collide.
- Fan out only as wide as you can check. Every result has to be read and fitted in, and
  more than about four at once is usually more than you can verify properly.
- Do not repeat work you delegated, and do not poll. Wait for the result or do something
  that does not depend on it.
- Continue the same subagent for a follow-up on the same task, with only what changed.
  Start a fresh one for a new task.

## Accept the result

A report is evidence, not proof. Match the checking to what rides on it:

- The named check passed: accept it and do not rerun it.
- No check covers the result: read the diff before you build on it or call it done.
- A finding will drive a decision: open the cited lines yourself first. That is one
  targeted read, not a second investigation.

When a subagent falls short, find the cause before you send anything again:

- The brief left something out: fix it and continue the same subagent, once.
- The approach was wrong: choose a new one here, then brief it.
- The task was beyond the model: go up one level and include what failed.
- Never resend an unchanged brief. After two failures on one task, take it yourself, and
  if it then beats you too, that is a trigger to reach up.

The user does not see subagent reports. Tell them what was found, what was verified and
what was not.
