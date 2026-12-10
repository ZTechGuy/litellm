# Code Style and Architecture

- Follow existing LiteLLM conventions and AGENTS.md rules.
- Prefer composition and dependency injection.
- Keep feature modules under integrations or proxy hooks.
- Do not import from `litellm/enterprise/`.
- Add behavior tests, not structure tests.
- Keep changes small and mergeable.

## Fork Notes

This fork removes Enterprise license gates so commonly requested gateway features are available without a license. Keep changes isolated and mergeable with upstream.