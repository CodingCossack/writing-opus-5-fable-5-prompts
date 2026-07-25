# Source map

What this skill is built from, and what was deliberately left out.

## Sources

| Source | Feeds |
| --- | --- |
| [Prompting Claude Fable 5](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-fable-5) | Fable rows in `model-deltas.md`; most blocks in `snippets.md`; the `reasoning_extraction` and refusal-fallback warnings |
| [Prompting Claude Opus 5](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5) | Opus rows in `model-deltas.md`; verbosity, scope, subagent and self-correction blocks; thinking-disabled artefacts |
| [Prompting best practices](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices) | Contract structure; examples and XML guidance; parallel tool calling; investigation and generality blocks; migration items in the deletion table |
| [Effort](https://platform.claude.com/docs/en/build-with-claude/effort) | The effort moves in SKILL.md step 5; the effort-and-parameters section of `model-deltas.md`, including `max_tokens` and prompt-cache notes |
| [Skill authoring best practices](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices) | Skill authoring constraints in `context-engineering.md`; the structure of this skill |
| [The new rules of context engineering](https://claude.com/blog/the-new-rules-of-context-engineering-for-claude-5-generation-models) | `context-engineering.md` throughout — judgement over rules, interfaces over examples, progressive disclosure, tool descriptions, CLAUDE.md as gotchas |
| [A field guide to Fable 5: finding your unknowns](https://claude.com/blog/a-field-guide-to-claude-fable-finding-your-unknowns) | `discovering-unknowns.md` in full |

All instruction blocks are rewritten rather than copied; the originals in the docs are longer and more general. Where wording matters to you, read the source.

## Deliberate exclusions

- **API integration mechanics.** Streaming, batching, caching implementation, SDK usage. Adjacent to prompting, but a different job.
- **Older models.** Opus 4.8 and earlier, Sonnet, Haiku. Their guidance differs enough that mixing it in would produce wrong advice. Deletion-table entries reference older behaviour only to identify what to strip.
- **Mythos.** Shares Fable's guidance but isn't generally available; noted here rather than threaded through.
- **Safety and refusal handling beyond routing.** The skill flags which domains trip Fable's classifiers and says configure fallback; it doesn't cover fallback implementation.
- **Evaluation design.** Effort sweeps and skill evals are mentioned as the right way to settle open questions, not documented as a method.
- **Frontend aesthetics prompting.** Real and useful, but it's a domain skill, not a prompt-writing method.

## Known tension between sources

The blog argues examples now over-constrain; the docs still recommend 3–5 examples in `<example>` tags. Both are right about different things, and the skill resolves it this way: examples remain the reliable lever for output format, tone and structure, and stop paying for themselves when used to train tool usage or agentic behaviour, where interface design does the job without narrowing exploration.

## Maintenance

Guidance in this area moves fast, and specific claims here (effort defaults, thinking behaviour, which errors are 400s, classifier scope) are the parts most likely to go stale. Re-check the two model pages first; the rest of the skill is structural and ages more slowly.
