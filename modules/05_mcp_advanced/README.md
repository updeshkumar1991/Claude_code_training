# Module 5: Advanced MCP

**File:** `05_Module_MCP_Advanced.pdf`  
**Format:** PDF (27 pages)  
**Prerequisites:** Module 4 complete  
**Estimated Time:** 1-1.5 hours

---

## Overview

Advanced patterns for **Model Context Protocol** — composing servers, authentication, performance, and production deployment.

---

## Learning Objectives

- [ ] Compose multiple MCP servers effectively
- [ ] Implement authentication & authorization
- [ ] Optimize MCP performance
- [ ] Deploy MCP servers to production
- [ ] Monitor and debug MCP in production

---

## Advanced Topics

### 1. Composing Multiple Servers

```json
// .claude/settings.json - Multiple servers
{
  "mcpServers": {
    "filesystem": { "command": "npx", "args": ["@mcp/server-filesystem", "/data"] },
    "postgres": { "command": "npx", "args": ["@mcp/server-postgres"], "env": {...} },
    "github": { "command": "npx", "args": ["@mcp/server-github"], "env": {...} },
    "custom-api": { "command": "python", "args": ["my_api_server.py"] }
  }
}
```

**Best Practices:**
- Group by domain (data, code, external APIs)
- Use namespaces to avoid tool collisions
- Limit concurrent servers for performance

---

### 2. Authentication Patterns

| Pattern | Use Case | Implementation |
|---------|----------|----------------|
| **Bearer Token** | API keys, PATs | `env: { "API_KEY": "${env:MY_API_KEY}" }` |
| **OAuth 2.0** | Google, GitHub, Azure | Token refresh via server middleware |
| **mTLS** | Internal services | Client certs in server config |
| **JWT** | Stateless auth | Server validates, passes claims |

**Secure Pattern:**
```json
{
  "mcpServers": {
    "secure-api": {
      "command": "node",
      "args": ["secure-proxy.js"],
      "env": {
        "UPSTREAM_URL": "https://api.internal",
        "TOKEN_VAULT": "/run/secrets/tokens"
      }
    }
  }
}
```

---

### 3. Performance Optimization

| Technique | Impact |
|-----------|--------|
| **Connection pooling** | Reuse stdio/HTTP connections |
| **Tool result caching** | Cache idempotent tool calls |
| **Lazy server startup** | Start servers on first use |
| **Request batching** | Combine multiple tool calls |
| **Resource streaming** | Stream large responses |

**Settings:**
```json
{
  "mcpServers": {
    "optimized": {
      "command": "npx",
      "args": ["@mcp/server-postgres"],
      "timeout": 30000,
      "maxConcurrent": 10,
      "cacheTTL": 60000
    }
  }
}
```

---

### 4. Production Deployment

**Architecture:**
```
┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│  Claude     │────▶│  MCP Proxy  │────▶│  MCP Servers│
│  Code       │     │  (load bal) │     │  (clustered)│
└─────────────┘     └─────────────┘     └─────────────┘
                           │
                    ┌──────┴──────┐
                    ▼             ▼
              ┌──────────┐  ┌──────────┐
              │ Monitoring│  │  Logging │
              └──────────┘  └──────────┘
```

**Deployment Options:**
- **Sidecar** — MCP server per Claude Code instance
- **Centralized** — MCP gateway/proxy for team
- **Serverless** — AWS Lambda, Cloudflare Workers
- **Kubernetes** — Deploy as Deployment + Service

**Health Checks:**
```bash
# Liveness
curl -f http://mcp-server:8080/health/live

# Readiness
curl -f http://mcp-server:8080/health/ready
```

---

### 5. Monitoring & Observability

**Key Metrics:**
- Request latency (p50, p95, p99)
- Error rate by tool/server
- Concurrent connections
- Token usage per server

**Logging:**
```json
{
  "level": "info",
  "timestamp": "2026-01-15T10:30:00Z",
  "server": "postgres",
  "tool": "query",
  "duration_ms": 45,
  "status": "success"
}
```

---

## Verification

```bash
# Test all servers
claude mcp list --verbose

# Benchmark tool latency
claude mcp benchmark filesystem read --iterations 100

# Check server health
curl http://localhost:8080/health
```

---

## Next Steps

→ **Module 6:** [Subagents Basics](../06_subagents_basics/README.md) — Subagent creation & orchestration

---

## Resources

- [MCP Production Guide](https://modelcontextprotocol.io/docs/production)
- [MCP Gateway Pattern](https://github.com/modelcontextprotocol/gateway)
- [Observability Best Practices](https://modelcontextprotocol.io/docs/observability)