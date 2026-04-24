@tool
extends RefCounted

## English translations for MCP Server

const TRANSLATIONS: Dictionary = {
	# Tab names
	"tab_server": "Server",
	"tab_tools": "Tools",
	"tab_config": "Config",
	"tab_agents": "Agents",

	# Header
	"title": "Godot MCP Server",
	"status_running": "Running",
	"status_stopped": "Stopped",

	# Server tab
	"server_status": "Server Status",
	"endpoint": "Endpoint:",
	"connections": "Connections:",
	"settings": "Settings",
	"port": "Port:",
	"ports": "Ports:",
	"auto_start": "Auto Start",
	"debug_log": "Debug Log",
	"btn_start": "Start",
	"btn_stop": "Stop",

	# About section
	"about": "About",
	"author": "Author:",
	"wechat": "WeChat:",

	# Tools tab
	"tools_enabled": "Tools: %d/%d enabled",
	"btn_expand_all": "Expand All",
	"btn_collapse_all": "Collapse All",
	"btn_select_all": "Select All",
	"btn_deselect_all": "Deselect All",

	# Tool categories - Core
	"cat_scene": "Scene",
	"cat_node": "Node",
	"cat_script": "Script",
	"cat_resource": "Resource",
	"cat_filesystem": "Filesystem",
	"cat_project": "Project",
	"cat_editor": "Editor",
	"cat_debug": "Debug",
	"cat_animation": "Animation",

	# Tool categories - Visual
	"cat_material": "Material",
	"cat_shader": "Shader",
	"cat_lighting": "Lighting",
	"cat_particle": "Particle",

	# Tool categories - 2D
	"cat_tilemap": "TileMap",
	"cat_geometry": "Geometry",

	# Tool categories - Gameplay
	"cat_physics": "Physics",
	"cat_navigation": "Navigation",
	"cat_audio": "Audio",

	# Tool categories - Utilities
	"cat_ui": "UI",
	"cat_signal": "Signal",
	"cat_group": "Group",

	# Config tab - IDE section
	"ide_config": "IDE One-Click Configuration",
	"ide_config_desc": "Click to auto-write config file, restart client to take effect",
	"btn_one_click": "One-Click Config",
	"btn_copy": "Copy",
	"agent_endpoints": "Agent Endpoints",
	"agent_endpoints_desc": "Configure your IDE to connect to specific agents:",

	# Config tab - CLI section
	"cli_config": "CLI Command Line Configuration",
	"cli_config_desc": "Copy command and run in terminal",
	"config_scope": "Configuration Scope:",
	"scope_user": "User (Global)",
	"scope_project": "Project (Current Only)",
	"btn_copy_cmd": "Copy Command",

	# Messages
	"msg_config_success": "%s configured successfully!",
	"msg_config_failed": "Configuration failed",
	"msg_copied": "%s copied to clipboard",
	"msg_parse_error": "Configuration parse error",
	"msg_dir_error": "Cannot create directory: ",
	"msg_write_error": "Cannot write config file",

	# Language
	"language": "Language:",

	# Server Mode
	"server_mode": "Server Mode:",
	"mode_single": "Single Server",
	"mode_multi_agent": "Multi-Agent",
	"mode_desc": "Multi-Agent mode splits tools across multiple servers for better organization",
	"mode_restart_required": "Server mode changed to %s. Please restart Godot to apply changes.",

	# Agents
	"agents_title": "MCP Agents",
	"agents_desc": "Each agent runs on a separate port with a specific set of tools",
	"btn_start_all": "Start All",
	"btn_stop_all": "Stop All",
	"agent_status_running": "Running",
	"agent_status_stopped": "Stopped",
	"tools_label": "Tools",
	"categories": "categories",

	# ==================== Tool Names ====================
	# Scene tools
	"tool_scene_management": "Scene Management",
	"tool_scene_hierarchy": "Scene Hierarchy",
	"tool_scene_run": "Scene Execution",

	# Node tools
	"tool_node_query": "Node Query",
	"tool_node_lifecycle": "Node Lifecycle",
	"tool_node_transform": "Node Transform",
	"tool_node_property": "Node Property",
	"tool_node_hierarchy": "Node Hierarchy",
	"tool_node_signal": "Signal Operations",
	"tool_node_group": "Group Operations",
	"tool_node_process": "Process Control",
	"tool_node_metadata": "Metadata Operations",
	"tool_node_call": "Method Calling",

	# Script tools
	"tool_script_management": "Script Management",
	"tool_script_edit": "Script Editing",
	"tool_script_attach": "Script Attachment",
	"tool_script_reload": "Script Reload",

	# Resource tools
	"tool_resource_management": "Resource Management",
	"tool_resource_import": "Resource Import",
	"tool_resource_export": "Resource Export",

	# Filesystem tools
	"tool_filesystem_directory": "Directory",
	"tool_filesystem_file": "File",
	"tool_filesystem_json": "JSON",
	"tool_filesystem_search": "Search",

	# Project tools
	"tool_project_settings": "Project Settings",
	"tool_project_export": "Project Export",
	"tool_project_version": "Version Control",
	"tool_project_structure": "Project Structure",

	# Editor tools
	"tool_editor_inspector": "Inspector Control",
	"tool_editor_viewport": "Viewport Control",
	"tool_editor_dock": "Dock Management",
	"tool_editor_menu": "Menu Actions",
	"tool_editor_shortcut": "Shortcuts",
	"tool_editor_theme": "Theme Settings",
	"tool_editor_layout": "Layout Management",

	# Debug tools
	"tool_debug_breakpoint": "Breakpoint Control",
	"tool_debug_log": "Log Management",
	"tool_debug_profiler": "Profiler",
	"tool_debug_remote": "Remote Debug",

	# Animation tools
	"tool_animation_player": "Animation Player",
	"tool_animation_tree": "Animation Tree",
	"tool_animation_sprite": "Animated Sprite",
	"tool_animation_tween": "Tween",
	"tool_animation_timeline": "Timeline",
	"tool_animation_keyframe": "Keyframe",
	"tool_animation_blend": "Blend",
	"tool_animation_state": "State Machine",

	# Material tools
	"tool_material_create": "Create Material",
	"tool_material_edit": "Edit Material",
	"tool_material_assign": "Assign Material",

	# Shader tools
	"tool_shader_create": "Create Shader",
	"tool_shader_edit": "Edit Shader",
	"tool_shader_params": "Shader Parameters",
	"tool_shader_visual": "Visual Shader",

	# Lighting tools
	"tool_lighting_2d": "2D Lighting",
	"tool_lighting_3d": "3D Lighting",
	"tool_lighting_bake": "Light Baking",

	# Particle tools
	"tool_particle_2d": "2D Particles",
	"tool_particle_3d": "3D Particles",
	"tool_particle_emit": "Emission Control",
	"tool_particle_collision": "Particle Collision",

	# Tilemap tools
	"tool_tilemap_create": "Create TileMap",
	"tool_tilemap_paint": "Tile Painting",
	"tool_tilemap_autotile": "Auto Tile",

	# Geometry tools
	"tool_geometry_2d": "2D Geometry",
	"tool_geometry_3d": "3D Geometry",
	"tool_geometry_mesh": "Mesh Operations",
	"tool_geometry_collision": "Collision Shape",
	"tool_geometry_navmesh": "Navigation Mesh",
	"tool_geometry_procedural": "Procedural Geometry",

	# Physics tools
	"tool_physics_body": "Physics Body",
	"tool_physics_shape": "Collision Shape",
	"tool_physics_joint": "Physics Joint",
	"tool_physics_raycast": "RayCast",

	# Navigation tools
	"tool_navigation_agent": "Navigation Agent",

	# Audio tools
	"tool_audio_player": "Audio Player",
	"tool_audio_bus": "Audio Bus",
	"tool_audio_effect": "Audio Effect",
	"tool_audio_stream": "Audio Stream",
	"tool_audio_record": "Audio Recording",

	# UI tools
	"tool_ui_control": "UI Control",
	"tool_ui_layout": "UI Layout",

	# Signal tools
	"tool_signal_connect": "Signal Connect",
	"tool_signal_emit": "Signal Emit",
	"tool_signal_disconnect": "Signal Disconnect",

	# Group tools
	"tool_group_manage": "Group Management",

	# ==================== Tool Descriptions ====================
	# Scene tools
	"tool_scene_management_desc": "Open, save, create and manage scenes",
	"tool_scene_hierarchy_desc": "Get scene tree structure and node selection",
	"tool_scene_run_desc": "Run and test scenes in the editor",

	# Node tools
	"tool_node_query_desc": "Find and inspect nodes by name, type or pattern",
	"tool_node_lifecycle_desc": "Create, delete, duplicate and instantiate nodes",
	"tool_node_transform_desc": "Modify position, rotation and scale",
	"tool_node_property_desc": "Get and set any node property",
	"tool_node_hierarchy_desc": "Manage parent-child relationships and order",
	"tool_node_signal_desc": "Connect, disconnect and emit signals",
	"tool_node_group_desc": "Add, remove and query node groups",
	"tool_node_process_desc": "Control node processing modes",
	"tool_node_metadata_desc": "Get and set node metadata",
	"tool_node_call_desc": "Call methods on nodes dynamically",
	"tool_node_visibility_desc": "Control node visibility and layers",
	"tool_node_physics_desc": "Configure physics properties",

	# Resource tools
	"tool_resource_query_desc": "Find and inspect resources",
	"tool_resource_manage_desc": "Load, save and duplicate resources",
	"tool_resource_texture_desc": "Manage texture resources",

	# Project tools
	"tool_project_info_desc": "Get project information and paths",
	"tool_project_settings_desc": "Read and modify project settings",
	"tool_project_input_desc": "Manage input action mappings",
	"tool_project_autoload_desc": "Manage autoload singletons",

	# Script tools
	"tool_script_manage_desc": "Create, read and modify scripts",
	"tool_script_attach_desc": "Attach or detach scripts from nodes",
	"tool_script_edit_desc": "Add functions, variables and signals",
	"tool_script_open_desc": "Open scripts in the editor",

	# Editor tools
	"tool_editor_status_desc": "Get editor status and scene info",
	"tool_editor_settings_desc": "Read and modify editor settings",
	"tool_editor_undo_redo_desc": "Manage undo/redo operations",
	"tool_editor_notification_desc": "Show editor notifications and dialogs",
	"tool_editor_inspector_desc": "Control the inspector panel",
	"tool_editor_filesystem_desc": "Interact with the filesystem dock",
	"tool_editor_plugin_desc": "Query and manage editor plugins",

	# Debug tools
	"tool_debug_log_desc": "Print debug messages and errors",
	"tool_debug_performance_desc": "Monitor performance metrics",
	"tool_debug_profiler_desc": "Profile code execution",
	"tool_debug_class_db_desc": "Query Godot's class database",

	# Filesystem tools
	"tool_filesystem_directory_desc": "Create, delete and list directories",
	"tool_filesystem_file_desc": "Read, write and manage files",
	"tool_filesystem_json_desc": "Read and write JSON files",
	"tool_filesystem_search_desc": "Search files by pattern",

	# Animation tools
	"tool_animation_player_desc": "Control AnimationPlayer nodes",
	"tool_animation_animation_desc": "Create and modify animations",
	"tool_animation_track_desc": "Add and edit animation tracks",
	"tool_animation_tween_desc": "Create and control tweens",
	"tool_animation_animation_tree_desc": "Setup and configure animation trees",
	"tool_animation_state_machine_desc": "Manage animation state machines",
	"tool_animation_blend_space_desc": "Configure blend spaces",
	"tool_animation_blend_tree_desc": "Setup blend tree nodes",

	# Material tools
	"tool_material_material_desc": """MATERIAL OPERATIONS: Create and manage materials.

ACTIONS:
- create: Create a new material
- get_info: Get material information
- set_property: Set a material property
- get_property: Get a material property
- list_properties: List all material properties
- assign_to_node: Assign material to a node
- duplicate: Duplicate a material
- save: Save material to file

MATERIAL TYPES:
- StandardMaterial3D: PBR material for 3D
- ORMMaterial3D: ORM workflow material
- ShaderMaterial: Custom shader material
- CanvasItemMaterial: 2D material

COMMON PROPERTIES (StandardMaterial3D):
- albedo_color: Base color
- metallic: Metallic value (0-1)
- roughness: Roughness value (0-1)
- emission: Emission color
- normal_scale: Normal map strength

EXAMPLES:
- Create material: {"action": "create", "type": "StandardMaterial3D", "name": "MyMaterial"}
- Get info: {"action": "get_info", "path": "res://materials/metal.tres"}
- Set property: {"action": "set_property", "path": "res://materials/metal.tres", "property": "metallic", "value": 0.9}
- Assign to node: {"action": "assign_to_node", "material_path": "res://materials/metal.tres", "node_path": "/root/Mesh", "surface": 0}""",
	"tool_material_mesh_desc": """MESH OPERATIONS: Query and manipulate meshes.

ACTIONS:
- get_info: Get mesh information
- list_surfaces: List all surfaces in a mesh
- get_surface_material: Get material assigned to a surface
- set_surface_material: Set surface material override
- create_primitive: Create a primitive mesh
- get_aabb: Get mesh bounding box

PRIMITIVE TYPES:
- box: BoxMesh
- sphere: SphereMesh
- cylinder: CylinderMesh
- capsule: CapsuleMesh
- plane: PlaneMesh
- prism: PrismMesh
- torus: TorusMesh
- quad: QuadMesh

EXAMPLES:
- Get mesh info: {"action": "get_info", "path": "/root/MeshInstance3D"}
- List surfaces: {"action": "list_surfaces", "path": "/root/MeshInstance3D"}
- Set surface material: {"action": "set_surface_material", "path": "/root/MeshInstance3D", "surface": 0, "material_path": "res://materials/metal.tres"}
- Create primitive: {"action": "create_primitive", "type": "sphere", "radius": 0.5, "height": 1.0}
- Get AABB: {"action": "get_aabb", "path": "/root/MeshInstance3D"}""",

	# Shader tools
	"tool_shader_shader_desc": "Create and edit shaders",
	"tool_shader_shader_material_desc": "Apply shaders to materials",

	# Lighting tools
	"tool_lighting_light_desc": "Create and configure lights",
	"tool_lighting_environment_desc": "Setup world environment",
	"tool_lighting_sky_desc": "Configure sky and atmosphere",

	# Particle tools
	"tool_particle_particles_desc": "Create and configure particle systems",
	"tool_particle_particle_material_desc": "Setup particle materials",

	# Tilemap tools
	"tool_tilemap_tileset_desc": "Create and edit tilesets",
	"tool_tilemap_tilemap_desc": "Edit tilemap layers and cells",

	# Geometry tools
	"tool_geometry_csg_desc": "Create CSG constructive solid geometry",
	"tool_geometry_gridmap_desc": "Edit 3D grid-based maps",
	"tool_geometry_multimesh_desc": "Setup multi-mesh instances",

	# Physics tools
	"tool_physics_physics_body_desc": "Create and configure physics bodies",
	"tool_physics_collision_shape_desc": "Add and modify collision shapes",
	"tool_physics_physics_joint_desc": "Create physics joints and constraints",
	"tool_physics_physics_query_desc": "Perform physics queries and raycasts",

	# Navigation tools
	"tool_navigation_navigation_desc": "Setup navigation meshes and agents",

	# Audio tools
	"tool_audio_bus_desc": "Manage audio buses and effects",
	"tool_audio_player_desc": "Control audio playback",

	# UI tools
	"tool_ui_theme_desc": "Create and modify UI themes",
	"tool_ui_control_desc": "Configure control nodes",

	# Signal tools
	"tool_signal_signal_desc": "Manage signal connections globally",

	# Group tools
	"tool_group_group_desc": "Query and manage node groups globally",
}


static func get_translations() -> Dictionary:
	return TRANSLATIONS
