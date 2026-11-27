# Arc 12: 数据访问层

**核心问题**：业务代码为什么不能直接随便开连接、拼 SQL、提交事务？

**P6 定位**：能解释连接池、事务代理、MyBatis 映射、分页和读写分离的常见问题。数据库内核细节放到 Arc 14。

---

## Concept Pool

**M1 — JDBC 与连接池**
- JDBC workflow：理解获取连接、预编译、执行、结果映射、释放的主路径。`[M1][P6-medium]`
- DataSource：解释为什么应用通过连接池拿连接而不是每次新建。`[M1][P6-core]`
- HikariCP model：理解 HikariCP 快的核心原因和连接复用模型。`[M1][P6-heavy]`
- pool sizing：知道连接池过大/过小的症状，精确公式作为 L3 Note。`[M1][P6-medium]`
- pool monitoring：理解 active/idle/pending/timeout 指标如何定位问题。`[M1][P6-core]`

**M2 — Spring 事务**
- @Transactional proxy：理解事务注解为什么依赖代理。`[M2][P6-core]`
- PlatformTransactionManager：解释 Spring 如何抽象不同事务资源。`[M2][P6-medium]`
- propagation：掌握 REQUIRED/REQUIRES_NEW/NESTED 等常见传播行为。`[M2][P6-heavy]`
- isolation：理解隔离级别与脏读、不可重复读、幻读的关系。`[M2][P6-heavy]`
- rollback rules：解释 checked exception 默认不回滚的坑。`[M2][P6-core]`
- transaction failure scenarios：识别自调用、非 public、异常吞掉、跨线程等失效场景。`[M2][P6-core]`

**M3 — MyBatis**
- SqlSessionFactory：理解配置如何生成会话工厂。`[M3][P6-medium]`
- Mapper proxy：解释接口为什么没有实现类也能执行 SQL。`[M3][P6-core]`
- XML vs annotation mapping：理解复杂 SQL 为什么通常放 XML。`[M3][P6-medium]`
- dynamic SQL：掌握条件查询、批量更新等动态 SQL 的边界。`[M3][P6-medium]`
- MyBatis cache：理解一级缓存和二级缓存为什么常被误用。`[M3][P6-heavy]`

**M4 — 数据访问增强**
- MyBatis-Plus BaseMapper：理解通用 CRUD 带来的效率和边界。`[M4][P6-light]`
- LambdaQueryWrapper：解释类型安全查询如何减少字段名错误。`[M4][P6-medium]`
- pagination plugin：理解分页插件如何改写 SQL。`[M4][P6-medium]`
- read-write splitting：理解 `AbstractRoutingDataSource` 如何按上下文选库。`[M4][P6-heavy]`
- replica lag：知道读写分离下读到旧数据的风险。`[M4][P6-heavy]`

## Milestones

- **M1**：连接治理。学完后能解释连接池为何存在，并用指标定位连接耗尽。
- **M2**：事务边界。学完后能判断 `@Transactional` 为什么生效或失效。
- **M3**：Mapper 机制。学完后能解释 MyBatis 接口、XML、动态 SQL 的运行模型。
- **M4**：访问增强。学完后能处理分页、通用 CRUD、读写分离和副本延迟风险。
