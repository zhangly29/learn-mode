# Arc 22: AI 时代的 Java 后端

**核心问题**：大模型进入生产以后，Java 后端工程师需要掌握哪些新的工程边界？

**P6 定位**：能用 Spring AI 或 LangChain4j 接入 LLM，理解 RAG、向量数据库、MCP、Agent 和 AI 工程化的基本取舍。

---

## Concept Pool

**M1 — LLM 应用接入**
- Spring AI：理解 Java/Spring 项目接入大模型的官方抽象。`[M1][P6-core]`
- LangChain4j：知道 Java Agent/RAG 生态中的常见框架选择。`[M1][P6-medium]`
- prompt engineering：理解 prompt 是接口契约，不是随手写文案。`[M1][P6-core]`
- function calling/tool use：解释模型如何调用后端工具。`[M1][P6-heavy]`
- model gateway：理解统一模型入口、限流、审计和切换模型的价值。`[M1][P6-medium]`

**M2 — RAG**
- RAG pipeline：理解文档切分、Embedding、检索、重排、生成的主链路。`[M2][P6-core]`
- chunking strategy：解释切分大小和语义边界如何影响召回。`[M2][P6-heavy]`
- embedding model：理解向量化把文本变成可检索空间。`[M2][P6-medium]`
- vector database：比较 Milvus、Qdrant、Weaviate、PgVector、Redis Vector 的位置。`[M2][P6-medium]`
- reranking：知道重排如何提升检索质量。`[M2][P6-medium]`
- hallucination control：理解引用来源、检索约束和拒答策略。`[M2][P6-core]`

**M3 — Agent 与 MCP**
- Agent workflow：理解规划、工具调用、观察、迭代的基本循环。`[M3][P6-medium]`
- MCP：理解 Model Context Protocol 如何标准化工具和上下文接入。`[M3][P6-core]`
- tool schema design：解释工具参数设计为什么影响模型可靠性。`[M3][P6-heavy]`
- multi-agent awareness：知道多 Agent 协作适合拆分独立任务，不适合制造复杂度。`[M3][P6-medium]`

**M4 — AI 工程化**
- token cost control：理解 token 预算、缓存和限流。`[M4][P6-core]`
- prompt versioning：解释 prompt 变更为什么要像代码一样管理。`[M4][P6-medium]`
- AI observability：记录输入、输出、延迟、成本、工具调用和失败原因。`[M4][P6-heavy]`
- safety guardrails：理解敏感信息、越权工具调用和注入攻击的防线。`[M4][P6-heavy]`
- eval set：知道用评测集回归 AI 应用质量。`[M4][P6-medium]`

## Milestones

- **M1**：LLM 接入。学完后能用 Spring AI/LangChain4j 解释一次模型调用链。
- **M2**：RAG 主线。学完后能设计一个企业知识库的检索增强生成流程。
- **M3**：工具与 Agent。学完后能解释 MCP 和 tool use 如何连接后端能力。
- **M4**：AI 生产化。学完后能处理成本、观测、安全和质量回归。
