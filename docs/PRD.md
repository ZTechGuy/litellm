# PRD: LiteLLM OSS Enterprise-Parity Fork

## Product overview

Fork of LiteLLM open source that adds independently implemented equivalents of commonly requested gateway features, starting with SSO/RBAC, while staying mergeable with upstream.

## Target users

- Self-hosted teams that need identity-provider login, team-scoped access, and audit-friendly logging without an Enterprise license.
- Operators already running LiteLLM OSS who want additive, plugin-style features.

## In scope

- SSO/RBAC integration via existing custom SSO handler extension points.
- Virtual key lifecycle improvements.
- Per-team logging routing.
- Secret manager adapters.
- MCP gateway features that are missing from OSS.

## Out of scope

- Copying or redistributing code from `litellm/enterprise/`.
- Reimplementing proprietary Enterprise-only licensing or billing.
- Breaking upstream API contracts.

## Success criteria

- Each feature works through documented configuration.
- Tests cover behavior and regression cases.
- Changes remain isolated enough to merge upstream updates.

## Non-functional requirements

- No license circumvention.
- Backward compatible defaults.
- Clear docs and examples.