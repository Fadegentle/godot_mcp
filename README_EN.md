# Godot MCP Multi-Agent System

[中文](README.md)

## Authors

- **Original Author**: [DaxianLee](https://github.com/DaxianLee/godot-mcp)
- **Contributor**: [Fadegentle](https://github.com/Fadegentle/godot_mcp)

## Overview

The Godot MCP plugin now supports **Multi-Agent Mode**, which splits the 22 tools across 5 specialized agents running on separate ports. This solves the "too many tools" problem for AI assistants.

## Agent Structure

| Agent        | Port | Tool Categories | Actual Tools | Description                                                       |
| ------------ | ---- | --------------- | ------------ | ----------------------------------------------------------------- |
| **Core**     | 3001 | 8 categories    | 41 tools     | Scene, Node, Script, Resource, FileSystem, Project, Editor, Debug |
| **Visual**   | 3002 | 4 categories    | 11 tools     | Material, Shader, Lighting, Particle                              |
| **2D**       | 3003 | 2 categories    | 5 tools      | Tilemap, Geometry                                                 |
| **Gameplay** | 3004 | 4 categories    | 14 tools     | Physics, Navigation, Audio, Animation                             |
| **UI**       | 3005 | 3 categories    | 3 tools      | UI, Signal, Group                                                 |

**Total: 74 tools**

## Usage

### Switching Modes

1. Open Godot Editor
2. Go to **Godot MCP** panel → **Server** tab
3. Change **Server Mode** dropdown:
   - **Single Server**: Original mode (port 3000, all tools)
   - **Multi-Agent**: New mode (5 agents on ports 3001-3005)
4. Restart Godot to apply changes

### Connecting to Agents

In Multi-Agent mode, configure your IDE to connect to specific agents:

```json
// Claude Desktop Config Example
{
  "mcpServers": {
    "godot-core": {
      "url": "http://127.0.0.1:3001/mcp"
    },
    "godot-visual": {
      "url": "http://127.0.0.1:3002/mcp"
    }
  }
}
```

### Managing Agents

- **Agents Tab**: View and control individual agents
- **Start All / Stop All**: Control all agents at once
- **Checkboxes**: Enable/disable agents for auto-start

## Benefits

1. **Less Tool Overload**: Each agent contains 3-41 tools, with all 74 tools distributed across 5 agents
2. **Better Organization**: Tools grouped by function
3. **Parallel Processing**: Multiple agents can handle requests simultaneously
4. **Selective Loading**: Only enable agents you need

## File Structure

```
addons/godot_mcp/agents/
├── agent_config.gd      # Agent configuration
├── agent_server.gd      # Individual agent server
└── agent_manager.gd     # Manages all agents
```

## Migration from Single Server

Your existing settings are preserved. When switching to Multi-Agent mode:

- Disabled tools are respected per-agent
- Port settings apply to the base port (agents use +1, +2, etc.)
- Auto-start works for enabled agents
