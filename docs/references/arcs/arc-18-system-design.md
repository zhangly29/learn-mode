# Arc 18: 系统设计基础

**核心问题**：面对一个要增长的业务系统，P6 工程师如何做出有数字、有边界、有取舍的局部设计？

**P6 定位**：能参与系统设计，负责局部模块方案，做容量估算、SLO 选择、扩展路径、迁移方案和一致性判断。全局平台战略和跨组织架构治理属于 L3 Note 或更深层架构工作。

---

## Concept Pool

**M1 — 容量与性能估算**
- QPS estimation：从 DAU、峰值比例、读写比估算请求量。`[M1][P6-core]`
- latency budget：把端到端延迟拆到网关、服务、DB、缓存等环节。`[M1][P6-heavy]`
- Little's Law awareness：用 `L = λW` 理解线程、连接、队列容量，推导作为 L3 Note。`[M1][P6-medium]`
- tail latency：理解 p99 比平均值更能暴露用户体验问题。`[M1][P6-heavy]`
- headroom：解释为什么容量不能跑到 100%。`[M1][P6-medium]`
- bottleneck identification：用 RED/USE 指标判断瓶颈在服务、DB、缓存还是外部依赖。`[M1][P6-core]`

**M2 — SLO 与错误预算**
- SLI：选择真正代表用户体验的指标。`[M2][P6-core]`
- SLO：把目标写成可衡量承诺，而不是“尽量稳定”。`[M2][P6-core]`
- SLA：理解外部赔付合同通常比内部 SLO 更宽。`[M2][P6-medium]`
- error budget：知道 99.9% 大约意味着每月 43.2 分钟不可用，计算作为 L3 Note。`[M2][P6-medium]`
- burn rate alerting：理解快速燃烧和慢速燃烧为什么要不同窗口。`[M2][P6-heavy]`
- nines cost curve：解释多一个 9 往往带来显著成本上升。`[M2][P6-medium]`

**M3 — 扩展路径**
- vertical scaling：理解升配简单但有天花板。`[M3][P6-medium]`
- read replica：解释读扩展和复制延迟之间的取舍。`[M3][P6-heavy]`
- caching decision：判断缓存和读副本分别适合什么读压力。`[M3][P6-core]`
- partitioning：理解单库分区先于分库分表的常见路径。`[M3][P6-medium]`
- sharding：知道分片解决容量，也引入跨分片查询和事务成本。`[M3][P6-heavy]`
- shard key choice：解释高基数、均匀性、查询局部性为什么重要。`[M3][P6-heavy]`

**M4 — 演进式架构**
- evolutionary architecture：理解系统设计必须允许逐步变化。`[M4][P6-medium]`
- Strangler Fig：解释用新模块逐步替换旧模块的迁移方式。`[M4][P6-core]`
- Anti-Corruption Layer：理解防腐层如何隔离旧模型污染新模型。`[M4][P6-heavy]`
- traffic shifting：用 1%/10%/50%/100% 灰度和指标门控降低风险。`[M4][P6-heavy]`
- Branch by Abstraction：知道长期迁移可以先抽象再替换实现。`[M4][P6-medium]`
- rollback criteria：明确什么时候回滚，而不是等出事再讨论。`[M4][P6-core]`

**M5 — 一致性与存储选择**
- CAP precise meaning：理解 CAP 只在网络分区时强迫选择。`[M5][P6-heavy]`
- PACELC awareness：知道无分区时也要在 latency 和 consistency 间取舍。`[M5][P6-medium]`
- consistency spectrum：区分强一致、读己之写、最终一致等常见模型。`[M5][P6-core]`
- idempotency keys：理解重试安全是分布式设计基础。`[M5][P6-core]`
- read-after-write techniques：用主库读、sticky session、version token 缓解读旧数据。`[M5][P6-heavy]`
- storage by workload：根据一致性、查询模式、延迟选择 Postgres/Redis/Kafka 等。`[M5][P6-heavy]`

## Milestones

- **M1**：容量估算。学完后能为一个模块做粗略 QPS、延迟预算和瓶颈判断。
- **M2**：可靠性目标。学完后能定义 SLI/SLO，并解释为什么不是所有系统都需要 99.99%。
- **M3**：扩展路径。学完后能从升配、读副本、缓存、分区、分片中选择下一步。
- **M4**：渐进迁移。学完后能设计一个有灰度、有防腐层、有回滚标准的迁移方案。
- **M5**：一致性选择。学完后能为不同子场景选择存储和一致性模型，并说明代价。
