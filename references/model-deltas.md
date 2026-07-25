# Model deltas

Behaviour-to-lever map. Add an instruction only where the behaviour is actually costing you something on this task.

## Contents

- Shared ground
- Opus 5
- Fable 5
- Choosing between them
- Effort and parameters
- Harness changes that aren't prompt changes

## Shared ground

Both models follow instructions precisely enough that one short instruction replaces an enumerated list. Both verify their own work, delegate to subagents readily, run independent tool calls in parallel, and hold instruction quality across very long contexts. Both write longer than earlier models unless told otherwise.

Neither needs to be told to be thorough. If reasoning looks shallow, raise effort rather than adding words.

## Opus 5

| Default behaviour | Lever |
| --- | --- |
| Long user-facing responses | Explicit conciseness instruction. Effort does **not** reliably shorten visible output. In a long system prompt, repeat a one-line reminder near the end |
| Narrates freely during agentic work | Describe the cadence you want: one line before the first tool call, updates only on findings or direction changes, outcome-first at the end. Positive description beats prohibition |
| Written files run long | Length calibration for documents specifically — this is separate from conversational verbosity |
| Verifies without being asked | Remove verification instructions rather than rewriting them. Remove legacy harness steps that add a verification pass |
| Expands task scope | Constrain scope explicitly; tell it to flag a better approach in one sentence and then do the task as asked |
| Delegates eagerly | Cap it: large genuinely-parallel tracks only, never to check its own work, one subagent over three |
| Announces its own corrections | Limit correction narration to errors that change the user's code, conclusions or decisions |
| Code review follows severity filters literally | Don't say "only high-severity" or "be conservative" — it will report less. Ask for everything, filter in a second pass |

Context window is 1M by default and quality holds across it. Thinking is on by default and can only be disabled at `high` effort or below; disabling it occasionally leaks tool calls as plain text or internal XML tags into the visible response. Prefer keeping thinking on at lower effort. If a system prompt tells the model not to think, remove that line — it increases tag leakage.

## Fable 5

| Default behaviour | Lever |
| --- | --- |
| Very long turns; autonomous runs of hours | A harness problem before it's a prompt problem — adjust timeouts, streaming, progress indicators; poll asynchronously rather than blocking |
| Overplans on ambiguous tasks | "When you have enough to act, act." Recommend, don't survey |
| Tidies and refactors at high effort | Explicit no-gold-plating instruction |
| Can report progress it hasn't verified | Require every progress claim to be audited against a tool result from the session. This nearly eliminates fabricated status reports |
| Takes unrequested actions | State boundaries: when the user is thinking aloud, the deliverable is an assessment; report and stop |
| Dispatches many subagents | This is a strength here — use them, prefer async communication over blocking, keep long-lived subagents for cache reuse |
| Occasionally ends a turn stating intent without the tool call | "Continue" fixes it in interactive use. For pipelines, add the autonomous-run block |
| Occasionally suggests a new session over context | Don't surface remaining-token counts to the model. If you must, add the reassurance line |
| Final summaries written in working shorthand | Communication-style addendum: the last message is for someone who saw none of the working thread |

Fable 5 rewards a memory system more than any prior model — give it a directory of markdown notes, one lesson per file, and tell it to consult them. Bootstrapping from past sessions works.

It also rewards being pointed at your hardest problem rather than your safest one; testing it only on simple workloads undersells it.

Safety classifiers cover offensive cyber, biology/life sciences, and extraction of summarised thinking. Benign work in those areas can trip them. Configure fallback to Opus 4.8 rather than rewording.

## Choosing between them

- Long-horizon autonomous runs, multi-day goal-directed work, first-shot correctness on well-specified hard problems, parallel subagent fleets → Fable 5.
- Interactive agentic coding, code review at speed, anything touching security or life-sciences topics, cost-sensitive high-volume work → Opus 5.
- Both handle easy tasks fine; the gap only shows at the top of the difficulty range.

## Effort and parameters

For when the deliverable includes the run configuration — an API request, a pipeline spec, a harness — and not just prompt text. Otherwise effort is a knob the operator turns; surface a recommendation rather than writing it anywhere.

| | Start at | Step up | Step down |
| --- | --- | --- | --- |
| Opus 5 | `high` (the API default) | `xhigh` for demanding coding and agentic work; `max` when a task justifies unconstrained spend | `low`/`medium` liberally — the primary cost and latency control, and quality holds well |
| Fable 5 | `high` (the API default) | `xhigh` for the most capability-sensitive work | `medium`/`low` for routine work — still strong, often above prior models' `xhigh` |

- Don't carry effort settings over from an older model; re-run the sweep. Opus 4.7/4.8's "start at `xhigh` for coding" specifically does **not** apply to Opus 5.
- At the higher levels, set a large `max_tokens` — 64k is a reasonable start. On Fable 5 it hard-caps thinking plus response text together.
- Hold effort constant within a conversation that relies on prompt caching; changing it invalidates the cached prefix.
- On Opus 5, `thinking: {"type": "disabled"}` at `xhigh` or `max` effort returns a 400.

## Harness changes that aren't prompt changes

Worth naming when reviewing someone's setup, because they're often misdiagnosed as prompt problems:

- Client timeouts and progress UI sized for older, shorter turns.
- Blocking on subagents instead of checking asynchronously.
- Remaining-context counters shown to the model.
- A `send_to_user`-style tool for long async runs — lets the agent surface verbatim content mid-task without ending its turn. Tool inputs are never summarised, so deliverables arrive intact. Defining it isn't enough; it needs an eliciting line in the system prompt or it rarely gets called.
- Fresh-context verifier subagents, which outperform self-critique on long runs.
