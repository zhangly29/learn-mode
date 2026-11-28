# Java P7 Learn Mode — 渐进式单元学习系统 (v3.0)

基于 **原子单元闭环 + 对话式启发教学 + 高水准交互可视化 + IDEA 实验台 + Obsidian 双笔记** 的现代 Java P7 长期学习工程。

## 技术栈基线
`JDK 21 / 25 LTS` · `Spring Boot 3.x / 4.x` · `MySQL 8.4 LTS` · `Redis 7 / 8` · `Kafka 4.x` · `JFR / JOL / JMH / Resilience4j / OpenTelemetry`

## 仓库结构
```text
├── AGENTS.md                   # 常驻教学宪法（原则驱动，拒绝机械模板）
├── CLAUDE.md                   # Claude Code 跨模型入口重定向
├── PROFILE.md                  # 动态学习者画像（≤50行，增量压缩）
├── graph.json                  # 知识图谱唯一数据源（34 节点 · 119 原子单元 + 5 DLC）
├── graph.data.js               # 供 map.html 离线加载的自动同步镜像
├── map.html                    # 双层交互 DAG 知识地图（显示单元进度、直链可视化与笔记）
├── visuals/                    # 交互式 HTML 动态可视化台（随需生成，不计成本追求直观）
├── notes/                      # Obsidian 知识库（按节点分文件夹存放精炼笔记 + 完整对话实录）
├── scripts/
│   ├── sync-map.ps1            # 同步 graph.json -> graph.data.js
│   └── export-chat.ps1         # 清洗导出纯净版 Obsidian 对话实录
├── .agents/skills/             # 渐进式按需加载 SOP（含 .claude/skills 同步镜像）
│   ├── start-node/SKILL.md     # 单元教学：按单元特质定制对话节奏 + 可视化 + IDEA 实操
│   ├── p8-defense/SKILL.md     # 节点贯通：单元全亮后做多知识点串联与白板边界推演
│   └── commit-node/SKILL.md    # 单元/节点结算：点亮图谱 + 生成 Obsidian 双笔记 + 压缩画像
└── labs/                       # JDK 21 Maven 实验工程（直接导入 IntelliJ IDEA 运行调试）
```

## 标准单元与节点闭环（1 单元 ≈ 10~15 分钟专注会话）
1. **看地图选单元**：双击打开 [map.html](./map.html)，点击任意节点展开右侧单元清单，点击「复制 `开始 C1.1`」。
2. **单单元对话学透（推荐 Gemini 4 Hydrogen · Medium）**：新开会话发送 `开始 C1.1` → 导师结合交互动画 / 源码现象 / 架构推演与你多回合互动，只在 `C1.1` 内打通因果并完成 IDEA 调试思考。
3. **单元即时结算（推荐 Gemini 4 Carbon · Low）**：吃透后立刻发送 `结算 C1.1` → 点亮该单元圆点、在 `notes/C1/` 生成 Obsidian 精炼笔记与纯净对话实录。
4. **节点串联贯通（推荐 Gemini 4 Neon / Hydrogen · High / XHigh）**：当一个节点下的全部单元（如 `C1.1~C1.3`）都点亮后，开启 `贯通 C1` 把各单元拧成系统级直觉，最后 `结算 C1` 点亮整颗主节点。
