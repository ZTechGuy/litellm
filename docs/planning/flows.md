# User Flows

## SSO Login

1. User opens Admin UI.
2. Redirect to configured identity provider.
3. Callback validates token and maps roles.
4. Session created with scoped permissions.

## Virtual Key Management

1. Admin creates key with team, budget, and model allowlist.
2. Key is rotated or revoked.
3. Usage is tracked per key and team.

## Per-Team Logging

1. Request includes team metadata.
2. Callback routes log to team-specific destination.
3. Failures are reported without dropping request handling.

## Secret Manager

1. Proxy resolves secret reference at startup or request time.
2. Cached value is used with TTL.
3. Rotation invalidates cache.