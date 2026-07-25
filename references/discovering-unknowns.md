# Discovering unknowns

Use when the requirement isn't clear enough to write a contract yet — the prompt is the map, the codebase is the territory, and the gap between them is where the model has to guess.

At this capability level the bottleneck is usually not what the model can do; it's how many unspecified decisions the brief leaves it holding.

## Contents

- Four kinds of unknown
- Calibrating specificity
- Before implementation
- During implementation
- After implementation

## Four kinds of unknown

| | Definition | What surfaces it |
| --- | --- | --- |
| Known knowns | What you can already state | The prompt |
| Known unknowns | Gaps you're aware of | Interviews, research passes |
| Unknown knowns | So obvious you'd never write it down, but you'd recognise it instantly | Prototypes, mockups, competing directions |
| Unknown unknowns | Not considered at all — including not knowing how good the result could be | Blind-spot passes |

## Calibrating specificity

Too specific and the model follows instructions past the point where pivoting would have been better. Too vague and it fills the gaps with generic best practice that doesn't fit your situation.

Say where you're starting from: how well you know this codebase, how far into the thinking you are, what you've already ruled out. That framing does more than extra detail on the request itself.

## Before implementation

**Blind-spot pass** — for unknown unknowns.

> I'm adding [thing] and I don't know [area] of this codebase at all. Do a blind-spot pass: work out what my relevant unknown unknowns are, and tell me how to brief you better on this.

> I need to [task] and I don't know [domain]. Teach me enough of my unknown unknowns about [domain] that I can prompt you properly.

**Prototypes and brainstorms** — for unknown knowns, the things you only recognise on sight.

> I want a dashboard for this data but no clear visual direction. Give me one HTML page with four wildly different treatments so I can react to them.

> Before wiring anything up, mock the new [component] in a single HTML file with fake data. I want to react to the layout before you touch the real app.

> Rough problem: [symptom]. Search the codebase and brainstorm ten places we could intervene, cheapest to most ambitious. I'll tell you which land.

**Interviews** — for known unknowns.

> Interview me one question at a time about anything ambiguous here. Prioritise questions where my answer would change the architecture.

**References** — point at artefacts, including in other languages.

> The crate in `vendor/[x]` implements exactly the [behaviour] I want. Read it and reimplement the same semantics in our [language] client.

**Implementation plans** — front-load the decisions you'll want to change.

> Write the implementation plan as HTML. Lead with what I'm most likely to tweak — data model changes, new interfaces, anything user-facing. Put the mechanical refactoring at the bottom; I trust you on that part.

## During implementation

Unknowns surface mid-build, and the deviation is the signal worth capturing.

> Keep an `implementation-notes.md`. When an edge case forces you off the plan, take the conservative option, log it under "Deviations" with the reason, and keep going.

Sometimes what surfaces is that the problem should be solved differently. That's a result, not a failure — and worth an explicit instruction that a plan rewrite is an acceptable outcome, especially where a PRD or contract would need amending.

## After implementation

**Pitches** — package for someone who wasn't there.

> Turn the prototype, the spec and the implementation notes into one document I can drop in Slack for buy-in. Lead with the demo.

**Quizzes** — verify your own understanding, not the model's.

> Give me an HTML report on these changes, and a quiz at the bottom on the parts I'd be embarrassed not to know. I want to have to pass it.
