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
	"visual": {
		"name": "Visual Arts Agent",
		"description": "Visual and graphics tools for materials, shaders, lighting, and particles",
		"tools": ["material", "shader", "lighting", "particle"],
		"tool_count": 11,
		"port": 3002,
		"color": Color(1.0, 0.4, 0.8)
	},
	"2d": {
		"name": "2D Game Agent",
		"description": "2D-specific tools for tilemaps and geometry",
		"tools": ["tilemap", "geometry"],
		"tool_count": 5,
		"port": 3003,
		"color": Color(0.4, 0.9, 0.4)
	},
	"gameplay": {
		"name": "Gameplay Agent",
		"description": "Gameplay systems including physics, navigation, audio, and animation",
		"tools": ["physics", "navigation", "audio", "animation"],
		"tool_count": 14,
		"port": 3004,
		"color": Color(1.0, 0.6, 0.2)
	},
	"ui": {
		"name": "UI Interaction Agent",
		"description": "UI and interaction tools for controls, signals, and groups",
		"tools": ["ui", "signal", "group"],
		"tool_count": 3,
		"port": 3005,
		"color": Color(0.8, 0.4, 1.0)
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
	"material": "visual",
	"shader": "visual",
	"lighting": "visual",
	"particle": "visual",
	"tilemap": "2d",
	"geometry": "2d",
	"physics": "gameplay",
	"navigation": "gameplay",
	"audio": "gameplay",
	"animation": "gameplay",
	"ui": "ui",
	"signal": "ui",
	"group": "ui"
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
