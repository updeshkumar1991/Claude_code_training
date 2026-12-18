# Reference: Plugins Development

**File:** `Reference_Plugins_Development.pdf`  
**Format:** PDF (12 pages)  
**Prerequisites:** Node.js 18+, TypeScript, Module 3 (Skills)  
**Use When:** Extending Claude Code UI/behavior with custom panels, commands, or integrations

---

## Overview

Guide to building **Claude Code plugins** — extend the CLI with custom UI panels, slash commands, status line items, and event hooks.

---

## Plugin Architecture

```
┌─────────────────────────────────────┐
│         Claude Code Core            │
├─────────────────────────────────────┤
│  Plugin Host (Node.js)              │
│  ┌─────────┐ ┌─────────┐ ┌────────┐ │
│  │ Plugin A│ │ Plugin B│ │Plugin C│ │  ← Each plugin: isolated process
│  └─────────┘ └─────────┘ └────────┘ │
└─────────────────────────────────────┘
```

---

## Plugin Structure

```
my-plugin/
├── package.json          # Plugin manifest
├── src/
│   ├── index.ts          # Entry point
│   ├── panel.tsx         # Custom UI panel (React)
│   ├── commands.ts       # Slash commands
│   ├── statusline.ts     # Status line items
│   └── hooks.ts          # Event handlers
├── dist/                 # Compiled output
└── README.md
```

---

## Manifest (package.json)

```json
{
  "name": "my-claude-plugin",
  "version": "1.0.0",
  "description": "Custom plugin for Claude Code",
  "main": "dist/index.js",
  "claudePlugin": {
    "name": "My Plugin",
    "description": "Adds custom panel and commands",
    "author": "Your Name",
    "capabilities": [
      "panel",
      "commands",
      "statusline",
      "hooks"
    ],
    "minClaudeVersion": "1.0.0"
  },
  "scripts": {
    "build": "tsc",
    "dev": "tsc --watch",
    "test": "jest"
  },
  "dependencies": {
    "@anthropic-ai/claude-code-plugin-api": "^1.0.0",
    "react": "^18.2.0"
  },
  "devDependencies": {
    "@types/react": "^18.2.0",
    "typescript": "^5.0.0"
  }
}
```

---

## Core APIs

### 1. Custom Panel (React)

```tsx
// src/panel.tsx
import { Panel, usePluginContext } from '@anthropic-ai/claude-code-plugin-api';

export const MyPanel: Panel = () => {
  const { workspace, sendCommand } = usePluginContext();
  
  return (
    <div className="p-4">
      <h2>My Custom Panel</h2>
      <button onClick={() => sendCommand("/my-command")}>
        Run Command
      </button>
      <ProjectInfo workspace={workspace} />
    </div>
  );
};
```

### 2. Slash Commands

```typescript
// src/commands.ts
import { Command } from '@anthropic-ai/claude-code-plugin-api';

export const commands: Command[] = [
  {
    name: "my-command",
    description: "Run my custom action",
    args: [
      { name: "target", type: "string", required: true }
    ],
    async handler(args, context) {
      const result = await doSomething(args.target);
      return { success: true, output: result };
    }
  }
];
```

### 3. Status Line Items

```typescript
// src/statusline.ts
import { StatusLineItem } from '@anthropic-ai/claude-code-plugin-api';

export const statusItems: StatusLineItem[] = [
  {
    id: "my-plugin-status",
    align: "right",
    render: (context) => {
      return {
        text: `Plugin: ${context.pluginState.status}`,
        color: context.pluginState.status === "ready" ? "green" : "yellow"
      };
    }
  }
];
```

### 4. Event Hooks

```typescript
// src/hooks.ts
import { HookHandler } from '@anthropic-ai/claude-code-plugin-api';

export const hooks: HookHandler[] = [
  {
    event: "tool:pre:Write",
    async handler(event, context) {
      // Validate, transform, or block
      if (event.params.file_path.endsWith(".secret")) {
        return { allow: false, reason: "Secrets not allowed" };
      }
      return { allow: true };
    }
  },
  {
    event: "session:start",
    async handler(event, context) {
      await initializePlugin(context);
    }
  }
];
```

---

## Development Workflow

```bash
# 1. Create plugin
npx create-claude-plugin my-plugin
cd my-plugin

# 2. Develop
npm run dev          # Watch mode
# Edit src/ files

# 3. Test
npm test

# 4. Build
npm run build        # Outputs to dist/

# 5. Install locally
claude plugin install ./dist

# 6. Publish
npm publish
```

---

## Plugin Capabilities

| Capability | Description | API |
|------------|-------------|-----|
| `panel` | Custom UI panel in sidebar | React components |
| `commands` | Slash commands (`/my-cmd`) | Async handlers |
| `statusline` | Status bar items | Render functions |
| `hooks` | Event interception | Pre/post tool, session |
| `settings` | Plugin configuration UI | JSON schema |
| `storage` | Persistent key-value store | Async get/set |
| `notifications` | Toast/banner notifications | Show/hide API |

---

## Installation

### User-Scoped
```bash
claude plugin install my-plugin
# Installed to ~/.claude/plugins/
```

### Project-Scoped
```bash
# In project root
claude plugin install my-plugin --project
# Installed to .claude/plugins/
# Committed to repo for team sharing
```

### From npm
```bash
claude plugin install @org/my-plugin
```

---

## Testing

```typescript
// src/__tests__/commands.test.ts
import { testPlugin } from '@anthropic-ai/claude-code-plugin-test-utils';

test('my-command returns success', async () => {
  const result = await testPlugin()
    .command('my-command', { target: 'test' })
    .execute();
    
  expect(result.success).toBe(true);
  expect(result.output).toContain('test');
});
```

---

## Distribution Checklist

- [ ] `package.json` has valid `claudePlugin` manifest
- [ ] Built output in `dist/` (no TypeScript source)
- [ ] All capabilities declared and implemented
- [ ] Minimum Claude version specified
- [ ] Tests pass
- [ ] README with usage instructions
- [ ] License included
- [ ] Published to npm (or distributed via Git)

---

## Related

- [Module 3: Project & User Skills](../modules/03_project_user_skills/README.md)
- [Hooks & Preprocessing](../hooks_preprocessing/README.md)
- [Plugin API Docs](https://docs.anthropic.com/claude-code/plugins)
- [Example Plugins](https://github.com/anthropics/claude-code-plugins)