# Module 4: MCP Fundamentals

**File:** `04_Module_MCP_Fundamentals.pdf`  
**Format:** PDF (27 pages)  
**Prerequisites:** Modules 0-3 complete, Node.js 18+  
**Estimated Time:** 1-1.5 hours

---

## Overview

Learn the **Model Context Protocol (MCP)** — the standard for connecting AI assistants to external tools and data sources.

---

## Learning Objectives

- [ ] Understand MCP architecture (client/server)
- [ ] Use built-in MCP servers (filesystem, git, etc.)
- [ ] Configure MCP servers in Claude Code
- [ ] Build a simple custom MCP server
- [ ] Debug MCP connection issues

---

## Core Concepts

| Concept | Description |
|---------|-------------|
| **MCP Server** | Exposes tools/resources via stdio or HTTP |
| **MCP Client** | Claude Code (connects to servers) |
| **Transport** | stdio (local) or HTTP/SSE (remote) |
| **Capabilities** | Tools, Resources, Prompts, Sampling |

---

## Built-in MCP Servers

```json
// .claude/settings.json
{
  "mcpServers": {
    "filesystem": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-filesystem", "/allowed/path"]
    },
    "git": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-git", "--repository", "."]
    },
    "github": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"],
      "env": { "GITHUB_TOKEN": "${env:GITHUB_TOKEN}" }
    }
  }
}
```

---

## Building a Custom MCP Server

**Minimal Example (Python):**
```python
# mcp_server.py
from mcp import Server, Tool
from mcp.types import TextContent

server = Server("my-custom-server")

@server.tool()
def greet(name: str) -> TextContent:
    return TextContent(text=f"Hello, {name}!")

if __name__ == "__main__":
    server.run()
```

**Register in settings:**
```json
{
  "mcpServers": {
    "custom": {
      "command": "python",
      "args": ["mcp_server.py"]
    }
  }
}
```

---

## Key Topics Covered

1. **MCP Specification** — Protocol messages, lifecycle
2. **Server Types** — stdio vs HTTP, when to use each
3. **Authentication** — Token-based, OAuth, API keys
4. **Error Handling** — Retry, timeout, fallback strategies
5. **Testing** — Inspector tool, unit testing servers

---

## Verification

```bash
# List configured MCP servers
claude mcp list

# Test a server
claude mcp test filesystem

# Inspect server capabilities
claude mcp inspect github
```

---

## Common Issues

| Issue | Fix |
|-------|-----|
| Server won't start | Check command/args, Node/Python version |
| Tools not appearing | Restart Claude Code, check `mcp list` |
| Permission denied | Verify server has access to paths |
| Timeout | Increase `timeout` in server config |

---

## Next Steps

→ **Module 5:** [Advanced MCP](../05_mcp_advanced/README.md) — Composing servers, auth patterns, production deployment

---

## Resources

- [MCP Specification](https://modelcontextprotocol.io/specification)
- [MCP Servers Registry](https://github.com/modelcontextprotocol/servers)
- [Building MCP Servers](https://modelcontextprotocol.io/docs/build-server)