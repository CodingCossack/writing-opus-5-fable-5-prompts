# Writing Opus 5 / Fable 5 Prompts

[![Validate](https://github.com/CodingCossack/writing-opus-5-fable-5-prompts/actions/workflows/validate.yml/badge.svg)](https://github.com/CodingCossack/writing-opus-5-fable-5-prompts/actions/workflows/validate.yml)
[![Agent Skill](https://img.shields.io/badge/Agent%20Skill-compatible-111827)](https://agentskills.io/)
[![MIT License](https://img.shields.io/badge/license-MIT-2563eb)](LICENSE)

An Agent Skill for writing, rewriting, reviewing and handing off prompts, system prompts, skills and project files targeting Claude Opus 5 and Claude Fable 5.

It is a companion to [writing-gpt-5-6-prompts](https://github.com/CodingCossack/writing-gpt-5-6-prompts) — same shape, different model family. The method differs where the models differ: this generation needs a deletion pass before it needs anything added, and several instructions that helped older models now cost quality or trigger fallbacks.

## Install

With the [`skills`](https://github.com/vercel-labs/skills) CLI:

```
npx skills add CodingCossack/writing-opus-5-fable-5-prompts -g -y
```

Manually, into a global skill directory:

```
git clone https://github.com/CodingCossack/writing-opus-5-fable-5-prompts.git \
  ~/.claude/skills/writing-opus-5-fable-5-prompts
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
Use $writing-opus-5-fable-5-prompts to rewrite this Claude Code brief for Opus 5.
```

```
Use $writing-opus-5-fable-5-prompts to audit this system prompt for legacy
scaffolding, duplicated rules, and instructions that will trigger over-verification.
```

```
Use $writing-opus-5-fable-5-prompts to turn these notes into a Fable 5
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

Skill `name` fields cannot contain the reserved words `claude` or `anthropic`, which rules out the obvious name for this. Hence `writing-opus-5-fable-5-prompts`.

## Contributing

Issues and focused pull requests are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md). Report security issues using [SECURITY.md](SECURITY.md).

## Licence

[MIT](LICENSE)
