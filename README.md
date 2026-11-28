# Java P7 Learn Mode — 渐进式实战学习系统 (v2.0)

基于 **外部文件状态机 + 原子 Skill + 零依赖可视化图谱 + IDEA 友好 Hello World 实验台** 的现代 Java P7 长期学习工程。

## 技术栈基线
`JDK 21 LTS` · `Spring Boot 3.4 / Spring 6` · `MySQL 8` · `Redis 7` · `Kafka` · `JFR / JOL / JMH / Resilience4j / OpenTelemetry`

## 仓库结构
```text
├── AGENTS.md                   # 常驻教学宪法（全 Agent 通用）
├── CLAUDE.md                   # Claude Code 跨模型入口重定向
├── PROFILE.md                  # 动态学习者画像（≤50行，增量压缩）
├── graph.json                  # 知识图谱唯一数据源（SSOT：34 核心节点 + 5 DLC）
├── graph.data.js               # 供 map.html 离线加载的自动同步镜像
├── map.html                    # 零依赖交互式 DAG 知识地图（双击直接打开）
├── scripts/sync-map.ps1        # 同步 graph.json -> graph.data.js
├── scripts/export-chat.ps1     # 导出纯净版 Obsidian 完整对话实录
├── notes/                      # Obsidian 知识库（精炼复盘笔记 + 完整对话实录，日常隔离不污染上下文）
├── .agents/skills/             # 渐进式按需加载 SOP（含 .claude/skills 同步镜像）
│   ├── start-node/SKILL.md     # 开课：路线图 → 最小单元“因果故事 + IDEA 可读 Demo”循环 → 节点贯通
│   ├── p8-defense/SKILL.md     # 复盘：白板串联贯通 + 贴合水位的边界追问 + 提炼一句话本质
│   └── commit-node/SKILL.md    # 结算：点亮图谱 + 生成 Obsidian 双笔记 + 压缩画像
└── labs/                       # JDK 21 Maven 实验工程（直接导入 IntelliJ IDEA 运行调试）
```

## 标准单节点通关闭环（1 节点 = 1 次全新会话）
1. **看地图选点**：双击打开 [map.html](./map.html)，挑选任意 `ready` 状态节点，点击「复制开课指令」。
2. **分单元学透 + 逐个参与（推荐 Gemini 4 Hydrogen · Medium）**：新开对话发送 `开始 C1` → 导师给出学习路线图 → **按最小单元逐个推进**：先讲透前因后果与必要性，再在 IntelliJ IDEA 运行、断点调试或微改 1~3 行独立 Demo 亲眼验证反转 → 所有小单元完成后进行**节点内贯通**。卡壳发送 `Hint 1/2/3`。
3. **贯通与边界复盘（推荐 Gemini 4 Neon / Hydrogen · High / XHigh）**：发送 `P8答辩 C1`，与导师一起把多单元脉络串成生产直觉，完成 2 轮贴合水位的场景推演并提炼「一句话本质」。
4. **结算提交与笔记沉淀（推荐 Gemini 4 Carbon · Low）**：发送 `结算 C1`，自动更新 `graph.json`、`graph.data.js`、`PROFILE.md`，并在 `notes/` 生成美观的 Obsidian 精炼笔记与纯净完整对话实录；刷新 `map.html` 见证节点点亮。
