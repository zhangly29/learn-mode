# Arc 20: 搜索与数据同步

**核心问题**：为什么数据库不适合承担所有搜索、日志和数据同步工作？

**P6 定位**：能解释 Elasticsearch、日志体系、CDC、Canal、Debezium、Flink CDC 和 ClickHouse 的典型场景与边界。

---

## Concept Pool

**M1 — Elasticsearch 搜索**
- inverted index：理解倒排索引为什么适合全文搜索。`[M1][P6-core]`
- analyzer：解释分词器如何影响搜索结果。`[M1][P6-medium]`
- mapping：理解字段类型设计为什么会决定查询能力。`[M1][P6-core]`
- DSL query：掌握 bool/filter/match/range 的基本组合。`[M1][P6-medium]`
- deep pagination：理解深分页为什么昂贵，以及 search_after 的思路。`[M1][P6-heavy]`
- shard/replica：解释分片和副本如何影响容量与可用性。`[M1][P6-heavy]`

**M2 — 日志检索与分析**
- ELK/EFK pipeline：理解日志从应用到 Elasticsearch/Kibana 的主链路。`[M2][P6-core]`
- Logstash vs Fluentd：知道采集和转换组件的基本取舍。`[M2][P6-medium]`
- Loki：理解轻量日志方案为什么按标签而不是全文索引。`[M2][P6-medium]`
- log sampling：解释采样如何控制成本又保留诊断价值。`[M2][P6-medium]`
- data masking：理解日志脱敏为什么是安全要求。`[M2][P6-core]`

**M3 — CDC 与同步**
- CDC concept：理解变更数据捕获为什么比业务双写更可控。`[M3][P6-core]`
- Canal：解释基于 MySQL binlog 的国内常见同步方案。`[M3][P6-core]`
- Debezium：理解 Kafka 生态下的 CDC 连接器模型。`[M3][P6-medium]`
- Flink CDC：知道实时数仓和湖仓同步为什么使用流式 CDC。`[M3][P6-heavy]`
- DataX/SeaTunnel：理解离线/批量同步工具的适用边界。`[M3][P6-medium]`
- sync correctness：解释断点续传、DDL 变更、数据校验为什么重要。`[M3][P6-heavy]`

**M4 — OLAP 与实时分析**
- ClickHouse：理解列式存储为什么适合分析查询。`[M4][P6-medium]`
- OLTP vs OLAP：解释业务库和分析库的职责边界。`[M4][P6-core]`
- Kafka Streams：知道轻量流处理适合什么场景。`[M4][P6-light]`
- Flink：理解实时计算在风控、推荐、指标中的位置。`[M4][P6-medium]`

## Milestones

- **M1**：搜索模型。学完后能解释 Elasticsearch 为什么适合搜索以及 mapping/shard 的关键取舍。
- **M2**：日志检索。学完后能设计结构化日志进入 ELK/Loki 的基础链路。
- **M3**：数据同步。学完后能在 Canal、Debezium、Flink CDC、DataX 间做场景选择。
- **M4**：分析视角。学完后能区分 OLTP、OLAP 和流处理的职责。
