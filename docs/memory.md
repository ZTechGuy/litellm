# Memory

## Gotchas

- Enterprise code is licensed separately and must not be copied.
- Existing OSS extension points may already cover part of the requested features.
- Global `premium_user` is forced True in this fork; any new gate should be removed rather than re-added.

## Patterns

- Build feature modules as adapters and inject dependencies for testing.