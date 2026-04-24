@tool
extends RefCounted
class_name MCPToolRegistry

## Tool Registry
## Contains tool keys for each category

const TOOLS_BY_CATEGORY = {
	"scene": ["management", "hierarchy", "run"],
	"node": ["query", "lifecycle", "transform", "property", "hierarchy", "signal", "group", "process", "metadata", "call"],
	"script": ["management", "edit", "attach", "reload"],
	"resource": ["management", "import", "export"],
	"filesystem": ["list", "read", "write", "delete", "exists"],
	"project": ["settings", "export", "version", "structure"],
	"editor": ["inspector", "viewport", "dock", "menu", "shortcut", "theme", "layout"],
	"debug": ["breakpoint", "log", "profiler", "remote"],
	"animation": ["player", "tree", "sprite", "tween", "timeline", "keyframe", "blend", "state"],
	"material": ["create", "edit", "assign"],
	"shader": ["create", "edit", "params", "visual"],
	"lighting": ["2d", "3d", "bake"],
	"particle": ["2d", "3d", "emit", "collision"],
	"tilemap": ["create", "paint", "autotile"],
	"geometry": ["2d", "3d", "mesh", "collision", "navmesh", "procedural"],
	"physics": ["body", "shape", "joint", "raycast"],
	"navigation": ["agent"],
	"audio": ["player", "bus", "effect", "stream", "record"],
	"ui": ["control", "layout"],
	"signal": ["connect", "emit", "disconnect"],
	"group": ["manage"]
}

static func get_tools_for_category(category: String) -> Array:
	return TOOLS_BY_CATEGORY.get(category, [])

static func get_tool_count_for_category(category: String) -> int:
	return TOOLS_BY_CATEGORY.get(category, []).size()

static func get_all_tools_count() -> int:
	var count = 0
	for category in TOOLS_BY_CATEGORY:
		count += TOOLS_BY_CATEGORY
	return count