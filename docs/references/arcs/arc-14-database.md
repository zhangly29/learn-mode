# Arc 14: 数据库深水区

**核心问题**：为什么 SQL 写对了，数据库还是可能慢、锁住、读到“不符合直觉”的结果？

**P6 定位**：能解释 InnoDB 存储、索引、事务、MVCC 和锁的常见行为，足够定位慢查询和死锁。源码级页结构推导作为 L3 Note。

---

## Concept Pool

**M1 — InnoDB 存储与日志**
- clustered index：理解 InnoDB 表数据为什么按主键组织。`[M1][P6-core]`
- secondary index：解释二级索引为什么需要回表。`[M1][P6-core]`
- buffer pool：理解内存缓存页如何影响查询性能。`[M1][P6-heavy]`
- redo log：解释崩溃恢复为什么需要物理重做日志。`[M1][P6-heavy]`
- undo log：理解回滚和 MVCC 版本链的基础。`[M1][P6-heavy]`
- binlog：解释复制和点位恢复为什么依赖逻辑日志。`[M1][P6-medium]`

**M2 — 索引与查询**
- B+Tree：理解为什么数据库索引用树而不是 HashMap。`[M2][P6-core]`
- leftmost prefix：解释联合索引为什么有最左前缀规则。`[M2][P6-core]`
- covering index：理解覆盖索引如何减少回表。`[M2][P6-medium]`
- index condition pushdown：知道存储层过滤如何减少回表。`[M2][P6-medium]`
- EXPLAIN basics：能看懂 type/key/rows/Extra 的主要信号。`[M2][P6-core]`
- index invalidation cases：识别函数、隐式转换、前置通配符等失效场景。`[M2][P6-heavy]`

**M3 — 事务与 MVCC**
- ACID：理解四个性质分别保护什么。`[M3][P6-medium]`
- isolation levels：解释 RC/RR/Serializable 的读现象差异。`[M3][P6-heavy]`
- read view：理解 MVCC 如何判断版本是否可见。`[M3][P6-core]`
- current read vs snapshot read：解释普通 select 和加锁读为什么结果不同。`[M3][P6-heavy]`
- phantom read in InnoDB：理解 RR 下 next-key lock 如何处理幻读。`[M3][P6-heavy]`

**M4 — 锁与死锁**
- record lock：理解锁住索引记录的场景。`[M4][P6-medium]`
- gap lock：解释间隙锁为什么防止插入。`[M4][P6-heavy]`
- next-key lock：理解记录锁 + 间隙锁如何组合。`[M4][P6-heavy]`
- deadlock analysis：能从 `SHOW ENGINE INNODB STATUS` 找等待链。`[M4][P6-core]`
- lock wait timeout：区分锁等待超时和死锁自动回滚。`[M4][P6-medium]`

## Milestones

- **M1**：存储与日志。学完后能解释数据页、buffer pool、redo/undo/binlog 的基本职责。
- **M2**：索引判断。学完后能为查询设计索引并读懂 EXPLAIN 的核心信号。
- **M3**：事务可见性。学完后能预测不同隔离级别下的读结果。
- **M4**：锁与死锁。学完后能解释锁范围并分析常见死锁。
