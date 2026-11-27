# Arc 16: 消息队列

**核心问题**：为什么系统要把一件事“先发消息，之后再做”，而不是直接同步调用？

**P6 定位**：能解释 MQ 的解耦、削峰、异步、可靠投递、顺序、幂等和积压处理。Kafka/RocketMQ 内核细节作为 L3 Note。

---

## Concept Pool

**M1 — MQ 基础选择**
- async messaging：理解异步消息解决同步链路过长和峰值冲击。`[M1][P6-core]`
- queue vs topic：解释点对点和发布订阅的差异。`[M1][P6-medium]`
- RabbitMQ exchange：理解 direct/topic/fanout/dead-letter 的用途。`[M1][P6-medium]`
- Kafka partition：理解分区带来的并行度和顺序边界。`[M1][P6-core]`
- RocketMQ feature awareness：知道延迟消息、事务消息等常见能力。`[M1][P6-medium]`
- MQ selection：根据吞吐、延迟、顺序、生态选择中间件。`[M1][P6-heavy]`

**M2 — 可靠投递**
- producer confirm：理解生产者如何知道 broker 收到了消息。`[M2][P6-core]`
- broker persistence：解释消息落盘和刷盘策略的可靠性取舍。`[M2][P6-heavy]`
- consumer ack：理解手动 ACK 如何保护消费失败场景。`[M2][P6-core]`
- retry and DLQ：解释重试和死信队列如何处理毒消息。`[M2][P6-heavy]`
- transactional outbox：理解本地事务和消息发送一致性的常用方案。`[M2][P6-heavy]`

**M3 — 消费语义**
- at-least-once：理解为什么重复消费几乎不可避免。`[M3][P6-core]`
- idempotent consumption：用业务唯一键或状态机处理重复消息。`[M3][P6-core]`
- ordering：解释全局顺序难、分区/队列内顺序可控。`[M3][P6-heavy]`
- exactly-once awareness：知道精确一次通常依赖约束场景，不是免费能力。`[M3][P6-medium]`
- consumer group rebalance：理解消费者变化为什么会触发分区重新分配。`[M3][P6-heavy]`

**M4 — 生产治理**
- backlog handling：理解积压时扩容消费者、限流生产者、降级业务。`[M4][P6-core]`
- message tracing：解释消息链路追踪如何定位丢失和延迟。`[M4][P6-medium]`
- delayed message patterns：比较 MQ 延迟、Redis ZSet、DB 轮询的取舍。`[M4][P6-heavy]`
- poison message isolation：理解坏消息为什么不能无限阻塞队列。`[M4][P6-medium]`
- schema evolution：知道消息字段演进如何兼容老消费者。`[M4][P6-medium]`

## Milestones

- **M1**：队列选择。学完后能解释 MQ 适合解决什么问题，并能初步选型。
- **M2**：可靠链路。学完后能设计生产者、broker、消费者三段可靠性。
- **M3**：消费语义。学完后能处理重复、顺序、重平衡和幂等。
- **M4**：生产治理。学完后能处理积压、毒消息、延迟消息和消息追踪。
