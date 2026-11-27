# Arc 23: 企业级项目剧本

**核心问题**：如何把零散知识点串成能证明能力的真实项目？

**P6 定位**：用项目剧本组织学习：订单支付、秒杀、权限、库存、通知、数据同步、调度、AI 知识库。每个剧本都映射到多个 arc。

---

## Concept Pool

**M1 — 交易与库存**
- order-payment system：用订单状态机、支付回调、退款、对账串联事务和幂等。`[M1][P6-core]`
- inventory deduction：理解同步扣减、预扣减、流水和回滚一致性。`[M1][P6-heavy]`
- payment callback reliability：解释第三方回调为什么必须幂等和可补偿。`[M1][P6-heavy]`
- reconciliation：知道对账如何发现资金和状态不一致。`[M1][P6-medium]`

**M2 — 高并发剧本**
- flash sale architecture：用缓存、限流、异步下单、防超卖构建秒杀链路。`[M2][P6-core]`
- token bucket gate：理解令牌桶如何挡住突发流量。`[M2][P6-heavy]`
- Lua atomic stock：解释 Redis Lua 如何保证库存扣减原子性。`[M2][P6-heavy]`
- async order pipeline：用 MQ 削峰并保证最终一致。`[M2][P6-core]`

**M3 — 平台型项目**
- RBAC/OAuth2 permission system：把认证、授权、多租户、数据权限串成权限系统。`[M3][P6-core]`
- notification platform：用模板、通道、限流、重试、回执设计通知平台。`[M3][P6-heavy]`
- distributed scheduler：理解任务分片、失败补偿和调度高可用。`[M3][P6-medium]`
- data sync project：用 Canal/Flink CDC 同步 MySQL 到 ES 或数仓。`[M3][P6-heavy]`

**M4 — AI 项目**
- enterprise knowledge base：用 RAG、权限、文档解析、流式响应搭建企业知识库。`[M4][P6-core]`
- retrieval quality loop：通过评测集、重排和反馈改进检索质量。`[M4][P6-heavy]`
- token billing and limits：理解 AI 项目如何做成本和配额治理。`[M4][P6-medium]`
- AI safety review：对 prompt injection、数据泄漏和越权工具调用做评审。`[M4][P6-heavy]`

## Milestones

- **M1**：交易核心。学完后能用订单支付和库存剧本串联事务、状态机、幂等、对账。
- **M2**：高并发链路。学完后能解释秒杀系统每一层为什么存在。
- **M3**：平台能力。学完后能设计权限、通知、调度、数据同步这类可复用模块。
- **M4**：AI 项目落地。学完后能把 Spring AI/RAG/MCP 与传统后端工程能力组合起来。
