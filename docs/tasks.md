# Tasks

## Milestone 1: SSO/RBAC

- [x] Audit existing OSS auth and custom SSO handler.
- [x] Remove Enterprise license gate from SSO user creation.
- [x] Remove free SSO 5-user cap.
- [x] Update SSO user-cap test for OSS behavior.
- [x] Unlock remaining auth/route gates via global premium flag.
- [ ] Add role-enforcement tests.
- [ ] Document configuration.

## Milestone 2: Per-Team Logging

- [ ] Implement team-aware log router.
- [ ] Add tests for routing and failure isolation.
- [ ] Document configuration.

## Milestone 3: Virtual Keys

- [ ] Review existing key lifecycle.
- [ ] Add regeneration and rotation coverage.
- [ ] Add tests.

## Milestone 4: Secret Manager

- [x] Remove Enterprise license gates from CyberArk, Google, and HashiCorp adapters.
- [ ] Add tests for adapter initialization.
- [ ] Document configuration.

## Milestone 5: MCP Gateway

- [x] Remove premium gate from MCP bridge token flow.
- [ ] Identify remaining missing OSS MCP features.
- [ ] Add tests.

## Milestone 6: Audit Logs and Access Controls

- [x] Remove premium gate from audit log creation.
- [x] Make audit logging default enabled in OSS fork.
- [x] Remove allowed_ips Enterprise gate.
- [x] Remove model_max_budget Enterprise gate.
- [x] Unlock remaining premium-gated features globally (premium_user forced True).
- [ ] Add tests for audit log writing.
- [ ] Document configuration.