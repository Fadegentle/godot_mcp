@tool
extends Node
class_name MCPAgentServer

## Individual Agent Server
## Runs a subset of tools on a dedicated port

const AgentConfig = preload("res://addons/godot_mcp/agents/agent_config.gd")
const MCPLocalization = preload("res://addons/godot_mcp/i18n/localization.gd")

# Tool imports - Core
const SceneTools = preload("res://addons/godot_mcp/tools/scene_tools.gd")
const NodeTools = preload("res://addons/godot_mcp/tools/node_tools.gd")
const ResourceTools = preload("res://addons/godot_mcp/tools/resource_tools.gd")
const ProjectTools = preload("res://addons/godot_mcp/tools/project_tools.gd")
const ScriptTools = preload("res://addons/godot_mcp/tools/script_tools.gd")
const EditorTools = preload("res://addons/godot_mcp/tools/editor_tools.gd")
const DebugTools = preload("res://addons/godot_mcp/tools/debug_tools.gd")
const FileSystemTools = preload("res://addons/godot_mcp/tools/filesystem_tools.gd")
const AnimationTools = preload("res://addons/godot_mcp/tools/animation_tools.gd")

# Tool imports - Visual
const MaterialTools = preload("res://addons/godot_mcp/tools/material_tools.gd")
const ShaderTools = preload("res://addons/godot_mcp/tools/shader_tools.gd")
const LightingTools = preload("res://addons/godot_mcp/tools/lighting_tools.gd")
const ParticleTools = preload("res://addons/godot_mcp/tools/particle_tools.gd")

# Tool imports - 2D
const TilemapTools = preload("res://addons/godot_mcp/tools/tilemap_tools.gd")
const GeometryTools = preload("res://addons/godot_mcp/tools/geometry_tools.gd")

# Tool imports - Gameplay
const PhysicsTools = preload("res://addons/godot_mcp/tools/physics_tools.gd")
const NavigationTools = preload("res://addons/godot_mcp/tools/navigation_tools.gd")
const AudioTools = preload("res://addons/godot_mcp/tools/audio_tools.gd")

# Tool imports - UI
const UITools = preload("res://addons/godot_mcp/tools/ui_tools.gd")
const SignalTools = preload("res://addons/godot_mcp/tools/signal_tools.gd")
const GroupTools = preload("res://addons/godot_mcp/tools/group_tools.gd")

signal server_started
signal server_stopped
signal client_connected
signal client_disconnected

var _tcp_server: TCPServer
var _port: int = 3000
var _host: String = "127.0.0.1"
var _running: bool = false
var _debug_mode: bool = false
var _clients: Array[StreamPeerTCP] = []
var _pending_data: Dictionary = {}

# Agent specific
var _agent_id: String = ""
var _tools: Dictionary = {}
var _tool_definitions: Array[Dictionary] = []
var _disabled_tools: Array = []

# MCP Protocol info
const MCP_VERSION = "2024-11-05"
const SERVER_NAME = "godot-mcp-agent"
const SERVER_VERSION = "1.0.0"


func _ready() -> void:
	_tcp_server = TCPServer.new()


func initialize(agent_id: String, host: String, debug: bool) -> void:
	_agent_id = agent_id
	_host = host
	_debug_mode = debug
	_port = AgentConfig.get_agent_port(agent_id)
	_register_tools()


func _process(_delta: float) -> void:
	if not _running:
		return

	# Accept new connections
	if _tcp_server.is_connection_available():
		var client = _tcp_server.take_connection()
		if client:
			_clients.append(client)
			_pending_data[client] = ""
			if _debug_mode:
				print("[MCP Agent:%s] Client connected (total: %d)" % [_agent_id, _clients.size()])
			client_connected.emit()

	# Process existing clients
	var clients_to_remove: Array[StreamPeerTCP] = []
	for client in _clients:
		client.poll()
		var status = client.get_status()

		if status == StreamPeerTCP.STATUS_CONNECTED:
			var available = client.get_available_bytes()
			if available > 0:
				var data = client.get_data(available)
				if data[0] == OK:
					var request_str = data[1].get_string_from_utf8()
					_pending_data[client] += request_str
					_process_http_request(client)
				else:
					if _debug_mode:
						print("[MCP Agent:%s] Error receiving data: %s" % [_agent_id, data[0]])
			elif status == StreamPeerTCP.STATUS_ERROR or status == StreamPeerTCP.STATUS_NONE:
				clients_to_remove.append(client)

	# Remove disconnected clients
	for client in clients_to_remove:
		_clients.erase(client)
		_pending_data.erase(client)
		client_disconnected.emit()


func start() -> bool:
	if _running:
		return true

	var error = _tcp_server.listen(_port, _host)
	if error != OK:
		push_error("[MCP Agent:%s] Failed to start on port %d: %s" % [_agent_id, _port, error_string(error)])
		return false

	_running = true
	print("[MCP Agent:%s] Started on http://%s:%d/mcp" % [_agent_id, _host, _port])
	server_started.emit()
	return true


func stop() -> void:
	if not _running:
		return

	for client in _clients:
		client.disconnect_from_host()
	_clients.clear()
	_pending_data.clear()

	_tcp_server.stop()
	_running = false
	print("[MCP Agent:%s] Stopped" % _agent_id)
	server_stopped.emit()


func is_running() -> bool:
	return _running


func get_agent_id() -> String:
	return _agent_id


func get_connection_count() -> int:
	return _clients.size()


func set_disabled_tools(disabled: Array) -> void:
	_disabled_tools = disabled


func get_tools_by_category() -> Dictionary:
	var result: Dictionary = {}
	for category in _tools:
		var executor = _tools[category]
		var tools = executor.get_tools()
		result[category] = tools
	return result


func _register_tools() -> void:
	var tool_classes = {
		"scene": SceneTools,
		"node": NodeTools,
		"resource": ResourceTools,
		"project": ProjectTools,
		"script": ScriptTools,
		"editor": EditorTools,
		"debug": DebugTools,
		"filesystem": FileSystemTools,
		"animation": AnimationTools,
		"material": MaterialTools,
		"shader": ShaderTools,
		"lighting": LightingTools,
		"particle": ParticleTools,
		"tilemap": TilemapTools,
		"geometry": GeometryTools,
		"physics": PhysicsTools,
		"navigation": NavigationTools,
		"audio": AudioTools,
		"ui": UITools,
		"signal": SignalTools,
		"group": GroupTools
	}

	var agent_tools = AgentConfig.get_tools_for_agent(_agent_id)

	for tool_name in agent_tools:
		if tool_classes.has(tool_name):
			_tools[tool_name] = tool_classes[tool_name].new()
			if _debug_mode:
				print("[MCP Agent:%s] Registered tool: %s" % [_agent_id, tool_name])

	# Collect tool definitions
	_tool_definitions.clear()
	for category in _tools:
		var executor = _tools[category]
		var tools = executor.get_tools()
		for tool_def in tools:
			tool_def["name"] = "%s_%s" % [category, tool_def["name"]]
			_tool_definitions.append(tool_def)

	print("[MCP Agent:%s] Registered %d tools" % [_agent_id, _tool_definitions.size()])


func _process_http_request(client: StreamPeerTCP) -> void:
	var data = _pending_data.get(client, "")
	if data.is_empty():
		return

	var header_end = data.find("\r\n\r\n")
	if header_end == -1:
		return

	var header_section = data.substr(0, header_end)
	var headers = _parse_http_headers(header_section)

	if headers.is_empty():
		_pending_data[client] = ""
		return

	var content_length = 0
	var is_chunked = false

	if headers.has("content-length"):
		content_length = int(headers["content-length"])
	elif headers.has("transfer-encoding") and headers["transfer-encoding"].to_lower().contains("chunked"):
		is_chunked = true

	var body_start = header_end + 4
	var body = data.substr(body_start)
	var body_bytes = body.to_utf8_buffer()
	var body_byte_size = body_bytes.size()

	if is_chunked:
		var decoded_body = _decode_chunked_body(body)
		if decoded_body == null:
			return
		body = decoded_body
		content_length = body.to_utf8_buffer().size()
	elif body_byte_size < content_length:
		return

	var request_body: String
	if is_chunked:
		request_body = body
		_pending_data[client] = ""
	else:
		var request_bytes = body_bytes.slice(0, content_length)
		request_body = request_bytes.get_string_from_utf8()
		if body_byte_size > content_length:
			var remaining_bytes = body_bytes.slice(content_length)
			_pending_data[client] = remaining_bytes.get_string_from_utf8()
		else:
			_pending_data[client] = ""

	var method = headers.get("method", "GET")
	var path = headers.get("path", "/")

	var response: Dictionary

	if method == "POST" and path == "/mcp":
		response = _handle_mcp_request(request_body)
	elif method == "GET" and path == "/health":
		response = _create_health_response()
	elif method == "GET" and path == "/api/tools":
		response = _create_tools_list_response()
	elif method == "OPTIONS":
		response = _create_cors_response()
	else:
		response = {"error": "Not found", "status": 404}

	_send_http_response(client, response)


func _decode_chunked_body(data: String):
	var result = ""
	var pos = 0

	while pos < data.length():
		var line_end = data.find("\r\n", pos)
		if line_end == -1:
			return null

		var size_str = data.substr(pos, line_end - pos).strip_edges()
		var semicolon = size_str.find(";")
		if semicolon != -1:
			size_str = size_str.substr(0, semicolon)

		var chunk_size = size_str.hex_to_int()

		if chunk_size == 0:
			return result

		var chunk_start = line_end + 2
		var chunk_end = chunk_start + chunk_size

		if chunk_end + 2 > data.length():
			return null

		result += data.substr(chunk_start, chunk_size)
		pos = chunk_end + 2

	return null


func _parse_http_headers(header_section: String) -> Dictionary:
	var result: Dictionary = {}
	var lines = header_section.split("\r\n")

	if lines.size() == 0:
		return result

	var request_line = lines[0].split(" ")
	if request_line.size() >= 2:
		result["method"] = request_line[0]
		result["path"] = request_line[1]

	for i in range(1, lines.size()):
		var line = lines[i]
		var colon_pos = line.find(":")
		if colon_pos > 0:
			var key = line.substr(0, colon_pos).strip_edges().to_lower()
			var value = line.substr(colon_pos + 1).strip_edges()
			result[key] = value

	return result


func _handle_mcp_request(body: String) -> Dictionary:
	var json = JSON.new()
	var error = json.parse(body)

	if error != OK:
		return _create_json_rpc_error(-32700, "Parse error: %s" % json.get_error_message(), null)

	var request = json.get_data()
	if not request is Dictionary:
		return _create_json_rpc_error(-32600, "Invalid Request", null)

	var method = request.get("method", "")
	var params = request.get("params", {})
	var id = request.get("id")

	var response: Dictionary

	match method:
		"initialize":
			response = _handle_initialize(params, id)
		"initialized":
			response = _create_json_rpc_response({}, id)
		"tools/list":
			response = _handle_tools_list(params, id)
		"tools/call":
			response = _handle_tools_call(params, id)
		"ping":
			response = _create_json_rpc_response({}, id)
		_:
			response = _create_json_rpc_error(-32601, "Method not found: %s" % method, id)

	return response


func _handle_initialize(params: Dictionary, id) -> Dictionary:
	var result = {
		"protocolVersion": MCP_VERSION,
		"capabilities": {
			"tools": {
				"listChanged": false
			}
		},
		"serverInfo": {
			"name": "%s-%s" % [SERVER_NAME, _agent_id],
			"version": SERVER_VERSION
		}
	}
	return _create_json_rpc_response(result, id)


func _handle_tools_list(_params: Dictionary, id) -> Dictionary:
	var tools_list: Array[Dictionary] = []
	var i18n = MCPLocalization.get_instance()

	for tool_def in _tool_definitions:
		if not (tool_def["name"] in _disabled_tools):
			# Get localized description if available
			var tool_name = tool_def["name"]
			var desc_key = "tool_%s_desc" % tool_name
			var localized_desc = i18n.get_text(desc_key)
			# If no localization found, use original description
			var description = localized_desc if localized_desc != desc_key else tool_def.get("description", "")
			
			tools_list.append({
				"name": tool_name,
				"description": description,
				"inputSchema": tool_def.get("inputSchema", {"type": "object", "properties": {}})
			})

	return _create_json_rpc_response({"tools": tools_list}, id)


func _handle_tools_call(params: Dictionary, id) -> Dictionary:
	var tool_name = params.get("name", "")
	var arguments = params.get("arguments", {})

	if tool_name.is_empty():
		return _create_tool_response({"success": false, "error": "Missing tool name"}, id)

	if tool_name in _disabled_tools:
		return _create_tool_response({"success": false, "error": "Tool '%s' is disabled" % tool_name}, id)

	var parts = tool_name.split("_", true, 1)
	if parts.size() < 2:
		return _create_tool_response({"success": false, "error": "Invalid tool name format: %s" % tool_name}, id)

	var category = parts[0]
	var actual_tool_name = parts[1]

	if not _tools.has(category):
		return _create_tool_response({"success": false, "error": "Unknown tool category: %s" % category}, id)

	var executor = _tools[category]
	var result = executor.execute(actual_tool_name, arguments)

	return _create_tool_response(result, id)


func _create_tool_response(result: Dictionary, id) -> Dictionary:
	var sanitized_result = _sanitize_for_json(result)
	var result_text = JSON.stringify(sanitized_result)

	return _create_json_rpc_response({
		"content": [ {
			"type": "text",
			"text": result_text
		}],
		"isError": false
	}, id)


func _create_json_rpc_response(result, id) -> Dictionary:
	return {
		"jsonrpc": "2.0",
		"result": result,
		"id": id
	}


func _create_json_rpc_error(code: int, message: String, id) -> Dictionary:
	return {
		"jsonrpc": "2.0",
		"error": {
			"code": code,
			"message": message
		},
		"id": id
	}


func _create_health_response() -> Dictionary:
	return {
		"status": "ok",
		"agent": _agent_id,
		"server": SERVER_NAME,
		"version": SERVER_VERSION,
		"running": _running,
		"connections": _clients.size()
	}


func _create_tools_list_response() -> Dictionary:
	return {"tools": _tool_definitions}


func _create_cors_response() -> Dictionary:
	return {"status": 204, "cors": true}


func _send_http_response(client: StreamPeerTCP, data: Dictionary) -> void:
	var sanitized = _sanitize_for_json(data)
	var body = JSON.stringify(sanitized)
	var body_bytes = body.to_utf8_buffer()
	var status_code = data.get("status", 200)
	var status_text = "OK" if status_code == 200 else "Error"

	var status_texts = {200: "OK", 204: "No Content", 404: "Not Found", 500: "Internal Server Error"}
	status_text = status_texts.get(status_code, "OK")

	var headers = "HTTP/1.1 %d %s\r\n" % [status_code, status_text]
	headers += "Content-Type: application/json; charset=utf-8\r\n"
	headers += "Content-Length: %d\r\n" % body_bytes.size()
	headers += "Access-Control-Allow-Origin: *\r\n"
	headers += "Access-Control-Allow-Methods: GET, POST, OPTIONS\r\n"
	headers += "Access-Control-Allow-Headers: Content-Type, Accept, X-Requested-With, Authorization\r\n"
	headers += "Access-Control-Max-Age: 86400\r\n"
	headers += "Connection: keep-alive\r\n"
	headers += "\r\n"

	var header_bytes = headers.to_utf8_buffer()
	client.put_data(header_bytes)
	client.put_data(body_bytes)


func _sanitize_for_json(value):
	match typeof(value):
		TYPE_DICTIONARY:
			var result = {}
			for key in value:
				result[str(key)] = _sanitize_for_json(value[key])
			return result
		TYPE_ARRAY:
			var result = []
			for item in value:
				result.append(_sanitize_for_json(item))
			return result
		TYPE_FLOAT:
			if is_nan(value):
				return 0.0
			if is_inf(value):
				return 999999999.0 if value > 0 else -999999999.0
			return value
		TYPE_STRING_NAME:
			return str(value)
		TYPE_NODE_PATH:
			return str(value)
		TYPE_OBJECT:
			if value == null:
				return null
			return str(value)
		TYPE_VECTOR2, TYPE_VECTOR3, TYPE_VECTOR4:
			return str(value)
		TYPE_COLOR:
			return {"r": value.r, "g": value.g, "b": value.b, "a": value.a}
		TYPE_NIL:
			return null
		_:
			return value
