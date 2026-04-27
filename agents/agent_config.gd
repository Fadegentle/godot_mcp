@tool
extends RefCounted
class_name MCPAgentConfig

## MCP Agent Configuration
## Defines which tools belong to which agent

const AGENTS = {
	"core": {
		"name": "Core Development Agent",
		"description": "Core development tools for scene, node, script, and resource management",
		"tools": ["scene", "node", "script", "resource", "filesystem", "project", "editor", "debug"],
		"tool_count": 41,
		"port": 3001,
		"color": Color(0.2, 0.6, 1.0)
	},
	"player": {
		"name": "Player Agent",
		"description": "Player tools including visual, 2D, gameplay systems, and UI interactions",
		"tools": ["material", "shader", "lighting", "particle", "tilemap", "geometry", "physics", "navigation", "audio", "animation", "ui", "signal", "group"],
		"tool_count": 33,
		"port": 3002,
		"color": Color(1.0, 0.4, 0.8)
	}
}

const TOOL_TO_AGENT = {
	"scene": "core",
	"node": "core",
	"script": "core",
	"resource": "core",
	"filesystem": "core",
	"project": "core",
	"editor": "core",
	"debug": "core",
	"material": "player",
	"shader": "player",
	"lighting": "player",
	"particle": "player",
	"tilemap": "player",
	"geometry": "player",
	"physics": "player",
	"navigation": "player",
	"audio": "player",
	"animation": "player",
	"ui": "player",
	"signal": "player",
	"group": "player"
}

static func get_agent_for_tool(tool_name: String) -> String:
	return TOOL_TO_AGENT.get(tool_name, "core")

static func get_agent_config(agent_id: String) -> Dictionary:
	return AGENTS.get(agent_id, {})

static func get_all_agents() -> Dictionary:
	return AGENTS

static func get_tools_for_agent(agent_id: String) -> Array:
	var config = get_agent_config(agent_id)
	return config.get("tools", [])

static func get_agent_port(agent_id: String) -> int:
	var config = get_agent_config(agent_id)
	return config.get("port", 3000)
