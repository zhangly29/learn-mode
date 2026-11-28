---
name: commit-node
description: >-
  结算并点亮已通关的单元（如 C1.1）或节点贯通（如 C1）：导出纯净版 Obsidian 对话实录、
  撰写美观的 Obsidian 结构化复习笔记、写回 graph.json 并同步 map.html 镜像、增量压缩更新 PROFILE.md，
  并给出下一单元/贯通推荐。当用户输入“结算 <ID>”或“提交 <ID>”时激活。
---

# SOP：单元/节点通关结算与 Obsidian 双笔记沉淀（Commit · v3.0）

> 推荐模型配置：**Gemini 4 Carbon**（或 **Gemini Flash**）· **Low** 思考挡位（也可直接在当前主会话完成，保证直接提炼本节核心上下文）。

## Step 1：识别结算粒度与核对输入
判断目标 `<ID>` 属于哪一层：
- **单元结算**（如 `C1.1`、`D2.3`）：核对本单元的「一句话本质（`essence`）」（若学习者未单独输入，可根据刚结束对话里他最后总结的话帮他提炼确认 1 句）及本次互动中暴露/消除的盲区。
- **节点贯通结算**（如 `C1`、`D2`）：核对整颗主节点的「一句话本质（`essence`）」及复盘盲区。

## Step 2：导出纯净对话实录并撰写 Obsidian 双笔记
1. **运行导出脚本**：在仓库根目录执行：
   ```powershell
   pwsh -File .\scripts\export-chat.ps1 -Id <ID>
   ```
   记录脚本输出的 `BASE_NAME`、`REL_CHAT_FILE`（如 `notes/C1/C1.1-...-chat.md`）与 `REL_NOTE_FILE`（如 `notes/C1/C1.1-....md`）。
2. **撰写美观优雅的 Obsidian 精炼复习笔记**（写入 `REL_NOTE_FILE`）：
   善用 Obsidian 原生属性、Callouts、Mermaid 图与双向链接（注意文件位于 `notes/<NodeId>/` 下，引用仓库根目录的 `visuals/` 与 `labs/` 时使用 `../../` 相对路径）：
   - **YAML Frontmatter**：`id`、`parent_node`、`title`、`domain`、`level`、`status: mastered`、`date`、`chat_log: "[[<BASE_NAME>-chat]]"`、`tags: [java-p7, <domain>, mastered]`
   - **`> [!abstract] 一句话本质`**：放学习者的核心本质总结
   - **`> [!info] 知识定位与关联资产`**：所属域、关联的前置/后续 `[[...]]` 笔记、对应交互可视化链接（若有 `visualFile`）、IDEA 实验类链接（若有 `labFile`）
   - **`## 1. 背景与前因后果（Why → How → Trade-off）`**：配 1 张 **Mermaid 图** + 用人话梳理“痛点 → 演化因果 → 机制 → 代价边界”
   - **`## 2. 思维碰撞与关键洞察`**：重点记录本次教学互动中**学习者自己的猜想、发现（如源码探究/断点现象）与最终想通的转折点**
   - **盲区高亮（若有）**：用 `> [!warning] 踩坑与避坑备忘` 写明边界陷阱
   - **`> [!tip] 原始教学实录`**：附上 `[[<BASE_NAME>-chat|点击查看本节完整教学对话实录]]`

## Step 3：写回唯一数据源 `graph.json` 并同步地图
1. **若是单元结算（如 `C1.1`）**：
   - 将对应 `unit` 的 `status` 设为 `"mastered"`，`essence`、`masteredAt`（`YYYY-MM-DD`）、`noteFile`（`REL_NOTE_FILE`）、`chatFile`（`REL_CHAT_FILE`）一并写回；
   - 保持所属主节点 `status` 为 `"in_progress"`（即使全部子单元都已点亮，也等完成 `贯通 <NodeId>` 才把主节点正式点亮为 `"mastered"`）。
2. **若是节点贯通结算（如 `C1`）**：
   - 将 `node.synthesis` 的 `status` 设为 `"mastered"`，`noteFile`、`chatFile`、`essence`、`masteredAt` 写回；
   - 将主节点 `node.status` 更新为 `"mastered"`，`node.essence` 与 `node.masteredAt` 写回；若 34 个核心节点全部完成，解锁 `dlc`。
3. **运行同步脚本**：在仓库根目录执行 `pwsh -File .\scripts\sync-map.ps1` 更新 `graph.data.js`。

## Step 4：增量压缩更新 `PROFILE.md`（严守 ≤ 50 行）
1. 更新「进度统计」中的 `X / 34 节点 · Y / N 单元` 计数（总单元数 `N` 从 `graph.json` 动态统计，不写死固定值）与推荐下一步起点（未全亮子单元时推荐下一个单元如 `C1.2`；本节点子单元全亮时推荐 `贯通 C1`）。
2. 将本次内化的公理压缩合并进「已内化核心公理」（同一域尽量按行合并关键词）。
3. 更新「待销账盲区」并检查 `L1 → L2 → L3 → L4` 跃迁条件。

## Step 5：输出精简结算单
包含：
- 已点亮单元/节点与最新双层进度（如 `C1.1 已点亮 · 进度：0/34 节点 · 1/119 单元`）
- 本次生成的 Obsidian 双笔记路径（精炼笔记 + 对话实录）
- 下一步推荐动作（如“新开会话发送 `开始 C1.2`”或“发送 `贯通 C1`”）及一行 `git add / commit` 建议
- 提醒刷新 `map.html` 查看进度条与点亮效果，学下一节时新开会话保持满血上下文。
