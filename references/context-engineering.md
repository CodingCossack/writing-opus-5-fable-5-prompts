# Context engineering

Prompts are per-request; context is assembled across every request from the system prompt, project files, skills, tools and memory. It can't be as specific, so it has to be organised instead.

## Contents

- The shape of the change
- System prompts
- CLAUDE.md and project files
- Skills
- Tool descriptions and interfaces
- References
- Auditing an existing setup

## The shape of the change

Four moves account for most of the gain:

1. **Judgement over rules.** A blanket rule is wrong for some fraction of requests, and the model pays to reconcile it against everything else. Where the right answer depends on context, say what the context is: *write code that reads like the code around it — same comment density, naming and idiom* rather than *never write comments*.
2. **Interfaces over examples.** For tool use, the parameters carry the behaviour. An enumerated `status` field plus a line about keeping exactly one item in progress defines more than three worked examples, and doesn't narrow the exploration space.
3. **Progressive disclosure over upfront loading.** A tree of files loaded when relevant beats one large document loaded always.
4. **Tool descriptions over system prompt.** Instructions about how to use a tool belong on the tool. Stating them in both places creates the overlap the model has to resolve.

Deleting is the usual direction of travel. Anthropic removed over 80% of the Claude Code system prompt for this model generation with no measurable loss on coding evals.

## System prompts

This is the one place worth spending real effort. It carries product context: what the model is operating inside, who it's for, what the surface can and can't do, and which behaviours are non-negotiable there.

Keep in the system prompt: product identity and constraints, the small set of behavioural corrections from `model-deltas.md` that matter for the surface, and anything that must hold regardless of the request.

Move out of the system prompt: tool mechanics (→ tool descriptions), domain procedure (→ skills), repo facts (→ project file), anything the harness already enforces.

For long system prompts, a one-line reminder near the end reinforces a key preference that got buried — the tone/length reminder is the common case.

## CLAUDE.md and project files

Keep it light. A short statement of what the repo is for, then spend the tokens on **gotchas** — the things that are true and surprising. The build step that has to run first, the module that looks dead but isn't, the test that fails only in CI, the naming convention that contradicts the framework's.

Don't restate what the model can read off the filesystem in one command. Don't restate general best practice. Don't use it as memory — memory is its own mechanism now.

Where a project needs more depth, put it in linked files and reference them, rather than growing the root file.

## Skills

Lightweight guides that encode opinions, knowledge or practice specific to you, your team or your product. That specificity is what makes a skill worth loading; generic technique is already in the model.

Authoring constraints worth knowing:

- `name`: lowercase letters, numbers and hyphens only, 64 chars max, and it cannot contain the reserved words "claude" or "anthropic".
- `description`: 1024 chars max, third person, no XML tags. State **what** the skill does and **when** to reach for it — nothing about *how*. A description that summarises the method invites the model to act on the summary and skip the body.
- Body under 500 lines. Split beyond that.
- References one level deep from SKILL.md. Nested references get partially read.
- Reference files over 100 lines get a table of contents at the top, so a partial read still reveals the full scope.
- Forward slashes in every path.

Over-constraining is the main failure. Skills written for older models are frequently too prescriptive for this generation and measurably degrade output — review and delete rather than rewrite. These models are also good at updating a skill on the fly from what they learn in a task; that feedback is worth capturing.

## Tool descriptions and interfaces

Put usage guidance where the tool is defined. Make parameters expressive: enumerations over free text, required fields over conventions, names that state their own semantics. A well-designed schema removes the need for prose about how to use it.

Where a tool must not be missed, describe the trigger condition plainly. Emphatic capitals cause overtriggering on this generation.

## References

Prefer artefacts to descriptions. An HTML mockup beats a paragraph describing a layout; a test suite beats a description of correct behaviour; source in another language beats a spec for the semantics you want ported. Point at files with `@` mentions rather than pasting.

Rich references these models handle well: detailed test suites, functions to port, HTML artefacts, and rubrics for verification and taste.

## Auditing an existing setup

Read the transcripts, not the files. Conflicting instructions are invisible in any single document and obvious in a session where the model hedges between them.

Look for:

- The same instruction in two or more places.
- Rules that contradict each other across system prompt, project file, skill and user request.
- Guidance whose original purpose was preventing a failure this generation doesn't have.
- Anything the harness or schema already enforces.
- Verification, self-check, and show-your-reasoning instructions.

In Claude Code, `/doctor` will rightsize skills and CLAUDE.md files automatically.
