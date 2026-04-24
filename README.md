# Godot MCP 多智能体系统

[English](README_EN.md)

## 作者信息

- **原作者**: [DaxianLee](https://github.com/DaxianLee/godot-mcp)
- **贡献者**: [Fadegentle](https://github.com/Fadegentle/godot_mcp)

## 概述

Godot MCP 插件现在支持**多智能体模式**，将 22 个工具拆分到 5 个专门的智能体中，每个智能体运行在独立的端口上。这解决了 AI 助手的"工具过多"问题。

## 智能体结构

| 智能体                  | 端口 | 工具类别 | 实际工具数 | 包含工具                                                          |
| ----------------------- | ---- | -------- | ---------- | ----------------------------------------------------------------- |
| **核心 (Core)**         | 3001 | 8 个     | 41 个      | Scene, Node, Script, Resource, FileSystem, Project, Editor, Debug |
| **视觉 (Visual)**       | 3002 | 4 个     | 11 个      | Material, Shader, Lighting, Particle                              |
| **2D**                  | 3003 | 2 个     | 5 个       | Tilemap, Geometry                                                 |
| **游戏机制 (Gameplay)** | 3004 | 4 个     | 14 个      | Physics, Navigation, Audio, Animation                             |
| **UI**                  | 3005 | 3 个     | 3 个       | UI, Signal, Group                                                 |

**总计：74 个工具**

## 使用方法

### 切换模式

1. 打开 Godot 编辑器
2. 进入 **Godot MCP** 面板 → **Server** 标签页
3. 更改 **Server Mode** 下拉菜单：
   - **Single Server**: 原始模式（端口 3000，所有工具）
   - **Multi-Agent**: 新模式（5 个智能体在端口 3001-3005）
4. 重启 Godot 以应用更改

### 连接到智能体

在多智能体模式下，配置您的 IDE 连接到特定的智能体：

#### 一键配置所有智能体

以下是包含所有 5 个智能体的完整配置示例：

```json
// Claude Desktop 配置示例
{
  "mcpServers": {
    "godot-core": {
      "url": "http://127.0.0.1:3001/mcp"
    },
    "godot-visual": {
      "url": "http://127.0.0.1:3002/mcp"
    },
    "godot-2d": {
      "url": "http://127.0.0.1:3003/mcp"
    },
    "godot-gameplay": {
      "url": "http://127.0.0.1:3004/mcp"
    },
    "godot-ui": {
      "url": "http://127.0.0.1:3005/mcp"
    }
  }
}
```

#### 配置说明

1. **一键复制**：复制上述完整配置到您的 IDE 设置中
2. **选择性配置**：您也可以只配置您需要的智能体
3. **端口说明**：如果您修改了基础端口，智能体端口会相应调整（+1、+2 等）
4. **验证连接**：配置完成后，在 IDE 中测试连接以确保智能体正常运行

### 管理智能体

- **Agents 标签页**: 查看和控制各个智能体
- **Start All / Stop All**: 一键启动/停止所有智能体
- **一键配置按钮**: 点击后自动生成 IDE 配置代码，方便复制到 IDE 设置中
- **复选框**: 启用/禁用智能体以进行自动启动

## 优势

1. **减少工具过载**: 每个智能体包含 3-41 个工具，总共 74 个工具被合理分配到 5 个智能体中
2. **更好的组织**: 按功能分组的工具
3. **并行处理**: 多个智能体可以同时处理请求
4. **选择性加载**: 只启用您需要的智能体

## 文件结构

```
addons/godot_mcp/agents/
├── agent_config.gd      # 智能体配置
├── agent_server.gd      # 单个智能体服务器
└── agent_manager.gd     # 管理所有智能体
```

## 从单服务器迁移

您现有的设置会被保留。切换到多智能体模式时：

- 禁用的工具按智能体分别保留
- 端口设置应用于基础端口（智能体使用 +1、+2 等）
- 自动启动适用于启用的智能体
