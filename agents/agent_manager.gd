@tool
extends Node
class_name MCPAgentManager

## Manages multiple MCP Agent Servers
## Handles starting/stopping agents and routing requests

const AgentConfig = preload("res://addons/godot_mcp/agents/agent_config.gd")
const AgentServer = preload("res://addons/godot_mcp/agents/agent_server.gd")

signal agent_started(agent_id: String)
signal agent_stopped(agent_id: String)
signal all_agents_started
signal all_agents_stopped

var _agents: Dictionary = {}  # agent_id -> AgentServer
var _host: String = "127.0.0.1"
var _debug_mode: bool = false
var _auto_start: bool = true


func initialize(host: String, debug: bool, auto_start: bool) -> void:
	_host = host
	_debug_mode = debug
	_auto_start = auto_start


func create_agents() -> void:
	"""Create all agent instances"""
	var agents_config = AgentConfig.get_all_agents()

	for agent_id in agents_config:
		var agent = AgentServer.new()
		agent.name = "AgentServer_%s" % agent_id
		add_child(agent)

		agent.initialize(agent_id, _host, _debug_mode)
		_agents[agent_id] = agent

		# Connect signals
		agent.server_started.connect(_on_agent_started.bind(agent_id))
		agent.server_stopped.connect(_on_agent_stopped.bind(agent_id))

		if _debug_mode:
			print("[AgentManager] Created agent: %s on port %d" % [agent_id, AgentConfig.get_agent_port(agent_id)])


func start_all() -> Dictionary:
	"""Start all agents"""
	var results = {}

	for agent_id in _agents:
		var agent = _agents[agent_id]
		var success = agent.start()
		results[agent_id] = success

		if success:
			print("[AgentManager] Started agent: %s" % agent_id)
		else:
			push_error("[AgentManager] Failed to start agent: %s" % agent_id)

	all_agents_started.emit()
	return results


func stop_all() -> void:
	"""Stop all agents"""
	for agent_id in _agents:
		var agent = _agents[agent_id]
		agent.stop()

	all_agents_stopped.emit()


func start_agent(agent_id: String) -> bool:
	"""Start a specific agent"""
	if not _agents.has(agent_id):
		push_error("[AgentManager] Unknown agent: %s" % agent_id)
		return false

	return _agents[agent_id].start()


func stop_agent(agent_id: String) -> void:
	"""Stop a specific agent"""
	if _agents.has(agent_id):
		_agents[agent_id].stop()


func is_agent_running(agent_id: String) -> bool:
	"""Check if an agent is running"""
	if _agents.has(agent_id):
		return _agents[agent_id].is_running()
	return false


func get_agent(agent_id: String) -> AgentServer:
	"""Get an agent instance"""
	return _agents.get(agent_id, null)


func get_all_agents() -> Dictionary:
	"""Get all agent instances"""
	return _agents


func get_running_agents() -> Array:
	"""Get list of running agent IDs"""
	var running = []
	for agent_id in _agents:
		if _agents[agent_id].is_running():
			running.append(agent_id)
	return running


func get_agent_status() -> Dictionary:
	"""Get status of all agents"""
	var status = {}
	for agent_id in _agents:
		var agent = _agents[agent_id]
		status[agent_id] = {
			"running": agent.is_running(),
			"port": AgentConfig.get_agent_port(agent_id),
			"connections": agent.get_connection_count()
		}
	return status


func get_agent_for_tool(tool_name: String) -> String:
	"""Get which agent handles a specific tool"""
	return AgentConfig.get_agent_for_tool(tool_name)


func get_agent_endpoint(agent_id: String) -> String:
	"""Get the HTTP endpoint for an agent"""
	var port = AgentConfig.get_agent_port(agent_id)
	return "http://%s:%d/mcp" % [_host, port]


func get_all_endpoints() -> Dictionary:
	"""Get all agent endpoints"""
	var endpoints = {}
	for agent_id in _agents:
		endpoints[agent_id] = get_agent_endpoint(agent_id)
	return endpoints


func _on_agent_started(agent_id: String) -> void:
	agent_started.emit(agent_id)


func _on_agent_stopped(agent_id: String) -> void:
	agent_stopped.emit(agent_id)


func cleanup() -> void:
	"""Clean up all agents"""
	stop_all()
	for agent_id in _agents:
		_agents[agent_id].queue_free()
	_agents.clear()


func set_disabled_tools(disabled: Array) -> void:
	"""Set disabled tools for all agents"""
	for agent_id in _agents:
		_agents[agent_id].set_disabled_tools(disabled)
