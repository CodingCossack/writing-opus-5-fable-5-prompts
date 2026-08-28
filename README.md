# Writing Claude 5 Prompts

> [!IMPORTANT]
> This skill is retired. [`writing-minimal-prompts`](https://github.com/CodingCossack/writing-minimal-prompts) replaces it with one model-independent, explicit-only prompt-writing skill. This repository remains public for existing links and installation history.

Install the replacement:

```sh
npx skills add CodingCossack/writing-minimal-prompts -g -y
```

[![Validate](https://github.com/CodingCossack/writing-claude-5-prompts/actions/workflows/validate.yml/badge.svg)](https://github.com/CodingCossack/writing-claude-5-prompts/actions/workflows/validate.yml)
[![Agent Skill](https://img.shields.io/badge/Agent%20Skill-compatible-111827)](https://agentskills.io/)
[![MIT License](https://img.shields.io/badge/license-MIT-2563eb)](LICENSE)

An Agent Skill for writing, rewriting, reviewing and handing off prompts, system prompts, skills and project files targeting Claude Opus 5 and Claude Fable 5.

It is a companion to [writing-gpt-5-6-prompts](https://github.com/CodingCossack/writing-gpt-5-6-prompts) — same shape, different model family. The method differs where the models differ: this generation needs a deletion pass before it needs anything added, and several instructions that helped older models now cost quality or trigger fallbacks.

## Install

With the [`skills`](https://github.com/vercel-labs/skills) CLI:

```
npx skills add CodingCossack/writing-claude-5-prompts -g -y
```

Manually, into a global skill directory:

```
git clone https://github.com/CodingCossack/writing-claude-5-prompts.git \
  ~/.claude/skills/writing-claude-5-prompts
```

| Agent       | Global skill directory                    |
| ----------- | ----------------------------------------- |
| Claude Code | `~/.claude/skills/`                       |
| Codex       | `~/.codex/skills/` or `~/.agents/skills/` |
| Gemini CLI  | `~/.gemini/skills/`                       |
| OpenCode    | `~/.config/opencode/skills/`              |

Restart the agent afterwards if it doesn't reload skills dynamically.

## Use

Triggers automatically when an agent is asked to create, rewrite, shorten, review or hand off a prompt or agent instructions for Opus 5 or Fable 5. Explicit invocation also works:

```
Use $writing-claude-5-prompts to rewrite this Claude Code brief for Opus 5.
```

```
Use $writing-claude-5-prompts to audit this system prompt for legacy
scaffolding, duplicated rules, and instructions that will trigger over-verification.
```

```
Use $writing-claude-5-prompts to turn these notes into a Fable 5
overnight-run prompt with progress grounding and a clear stop condition.
```

## What it optimises

- Deletion before addition — legacy scaffolding, duplicated rules, and instructions that measurably degrade this generation.
- Outcome-led contracts with explicit truth sources, scope, autonomy boundaries and stop conditions.
- Model-specific behaviour correction: Opus 5 verbosity, scope creep, narration and delegation; Fable 5 overplanning, unverified progress claims, unrequested actions and shorthand summaries.
- Effort as a parameter rather than as prose.
- Context organised by progressive disclosure across system prompt, project file, skills and tool descriptions.
- Surfacing unknowns before, during and after implementation.

It does not choose API parameters or application architecture unless the prompt-writing task is about them.

## Boundary with the design skill

[writing-claude-design-prompts](https://github.com/CodingCossack/writing-claude-design-prompts) covers prompts whose primary result is a visual artefact — a design, frontend, redesign, prototype, design system or image-to-code implementation.

The split is by composition, not by model. That skill writes a creative commission; this one writes a goal contract, and a commission is the wrong shape for design work. Where they meet, the design skill's framing wins.

Everything model-level here still applies to a design prompt: the deletion pass, the Opus 5 and Fable 5 behaviour levers, and the effort settings hold whatever the prompt is for. Neither skill restates the other.

## Structure

```
.
├── SKILL.md
└── references/
    ├── model-deltas.md
    ├── snippets.md
    ├── context-engineering.md
    ├── discovering-unknowns.md
    └── source-map.md
```

`SKILL.md` holds the method. References load only when the target prompt needs them.

## Source grounding

Derived from Anthropic's model prompting documentation and two Anthropic engineering write-ups. Provenance and deliberate exclusions are recorded in [references/source-map.md](references/source-map.md).

## Naming note

The Agent Skill spec reserves `claude` and `anthropic` in `name` fields. This skill uses `writing-claude-5-prompts` regardless, matching its design-prompt sibling: the local skill loaders in Claude Code, Codex, Cursor, Gemini CLI and OpenCode do not enforce the rule, and a name that reads correctly is worth more than nominal compliance.

The rule is real where it is enforced. Programmatic upload through the Claude API or claude.ai may reject the name; change the `name` field if you need that path. Note also that "Claude 5" names the family, while the guidance here is specific to Opus 5 and Fable 5 — Sonnet 5 is a deliberate exclusion, recorded in the source map.

## Contributing

Issues and focused pull requests are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md). Report security issues using [SECURITY.md](SECURITY.md).

## Licence

[MIT](LICENSE)
