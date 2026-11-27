# Java P7 Learn Mode — 外科手术式后端进阶系统

基于 **外部文件状态机 + 原子 Skill + 零依赖可视化图谱 + 极简外科手术实验台** 的现代 Java P7 长期学习工程。

## 技术栈基线
`JDK 21 LTS` · `Spring Boot 3.4 / Spring 6` · `MySQL 8` · `Redis 7` · `Kafka` · `JFR / JOL / JMH / Resilience4j / OpenTelemetry`

## 仓库结构
```text
├── AGENTS.md                   # 常驻教学宪法（≤55行，全 Agent 通用）
├── CLAUDE.md                   # Claude Code 跨模型入口重定向
├── PROFILE.md                  # 动态学习者画像（≤50行，增量压缩）
├── graph.json                  # 知识图谱唯一数据源（SSOT：34 核心节点 + 5 DLC）
├── graph.data.js               # 供 map.html 离线加载的自动同步镜像
├── map.html                    # 零依赖交互式 DAG 知识地图（双击直接打开）
├── scripts/sync-map.ps1        # 同步 graph.json -> graph.data.js
├── .agents/skills/             # 渐进式按需加载 SOP
│   ├── start-node/SKILL.md     # 开课：校准探针 + 因果速讲 + 搭40行实验台并自测复现
│   ├── p8-defense/SKILL.md     # 结课：2轮 P8 生产约束压力答辩（建议切异构旗舰模型）
│   └── commit-node/SKILL.md    # 结算：点亮图谱 + 压缩画像 + 记录盲区
└── labs/                       # JDK 21 单模块极简实验台 + 按需中间件 Docker Compose
```

## 标准单节点通关闭环（1 节点 = 1 次全新会话）
1. **看地图选点**：双击打开 [map.html](./map.html)，挑选任意 `ready` 状态节点，点击「复制开课指令」。
2. **开课制课（推荐 Medium 挡位）**：新开对话发送 `开始 C1` → 回答 2 道 1 分钟校准探针 → 阅读极简因果卡片 → Agent 搭好并自测复现故障。
3. **外科手术实验（推荐 Low/Medium 挡位）**：亲自改写最核心 1~5 行代码，走完 **预测 → 破坏 → 观测指标 → 修复**。卡壳发送 `Hint 1/2/3`。
4. **P8 边界答辩（推荐切旗舰模型 High 挡位）**：发送 `P8答辩 C1`，通过 2 轮带真实生产约束的追问，并写下你自己的「一句话本质」。
5. **结算提交（推荐轻量快模型 Off/Low 挡位）**：发送 `结算 C1`，自动更新 `graph.json`、`graph.data.js`、`PROFILE.md`，刷新 `map.html` 见证节点点亮。
