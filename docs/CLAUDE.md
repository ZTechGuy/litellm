# Code Style and Architecture

- Follow existing LiteLLM conventions and AGENTS.md rules.
- Prefer composition and dependency injection.
- Keep feature modules under integrations or proxy hooks.
- Do not import from `litellm/enterprise/`.
- Add behavior tests, not structure tests.
- Keep changes small and mergeable.

## Oakland Schools Branding

This fork is maintained for Oakland Schools. Apply these standards to any UI, docs, or generated content.

- Colors: OS Blue `#2A328B`, OS Green `#008E82`, Gold `#F6B413`, Bright Green `#00944B`, Light Blue `#0077AC`.
- Typography: HK Grotesk for headlines, Clarendon URW Extra Narrow for body.
- Logo: maintain clear space equal to height of "O"; minimum 150px web.
- Tagline: `EVERY STUDENT. EVERY DAY.`
- Voice: smart/simple, optimistic, dynamic, empathetic.