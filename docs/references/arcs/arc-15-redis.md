# Arc 15: Redis 实战

**核心问题**：Redis 为什么快，为什么又经常成为缓存一致性和热点问题的来源？

**P6 定位**：能选择数据结构、设计缓存策略、处理分布式锁和基本集群问题。Redis 内部编码阈值和源码作为 L3 Note。

---

## Concept Pool

**M1 — 数据结构与持久化**
- String/List/Hash/Set/ZSet：根据业务访问模式选择 Redis 数据类型。`[M1][P6-core]`
- internal encoding awareness：知道小对象和大对象编码会变化，细节作为 L3 Note。`[M1][P6-medium]`
- expiration：理解 TTL、惰性删除和定期删除的组合。`[M1][P6-medium]`
- eviction policy：解释内存满时淘汰策略如何影响业务。`[M1][P6-heavy]`
- RDB vs AOF：理解快照和追加日志的恢复取舍。`[M1][P6-medium]`

**M2 — 缓存策略**
- Cache-Aside：理解最常见读写缓存模式。`[M2][P6-core]`
- cache penetration：解释空值缓存和 Bloom Filter 解决不存在 key 攻击。`[M2][P6-heavy]`
- cache avalanche：理解大量 key 同时过期为什么压垮 DB。`[M2][P6-heavy]`
- cache breakdown：解释热点 key 失效时的互斥重建。`[M2][P6-heavy]`
- hot key：理解本地缓存、拆 key、读副本的取舍。`[M2][P6-heavy]`
- big key：知道大 key 对网络、阻塞和迁移的影响。`[M2][P6-core]`

**M3 — 一致性与锁**
- delayed double delete：理解缓存和 DB 写入顺序带来的短暂不一致。`[M3][P6-heavy]`
- binlog listener cache sync：知道用 binlog 同步缓存的适用场景。`[M3][P6-medium]`
- distributed lock basics：理解 `SET NX PX` 的基础语义。`[M3][P6-core]`
- Redisson watchdog：解释锁自动续期解决长任务超时问题，也带来边界风险。`[M3][P6-heavy]`
- lock fencing token：理解只靠锁不一定能防止过期后的旧请求写入。`[M3][P6-heavy]`

**M4 — 集群与客户端**
- master-replica replication：理解读扩展和复制延迟。`[M4][P6-medium]`
- Sentinel：解释主从切换和故障发现的边界。`[M4][P6-medium]`
- Redis Cluster hash slot：理解 16384 slot 如何分布 key。`[M4][P6-heavy]`
- cross-slot limitation：解释多 key 操作为什么受限。`[M4][P6-heavy]`
- pipeline：理解批量命令减少 RTT，但不等于事务。`[M4][P6-medium]`

## Milestones

- **M1**：数据结构选择。学完后能为业务场景选择 Redis 类型和持久化策略。
- **M2**：缓存防线。学完后能处理穿透、雪崩、击穿、热点和大 key。
- **M3**：一致性与锁。学完后能解释缓存 DB 一致性和分布式锁的边界。
- **M4**：集群意识。学完后能说明复制、哨兵、Cluster、pipeline 的适用场景。
