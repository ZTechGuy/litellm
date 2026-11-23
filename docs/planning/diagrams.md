# System Architecture

```
Client -> LiteLLM Proxy -> Provider
            |-> Auth: SSO/RBAC layer
            |-> Key service
            |-> Team logger router
            |-> Secret manager adapter
            |-> MCP gateway adapter
```

Feature modules live under `litellm/integrations/` and proxy hooks, not under `litellm/enterprise/`.