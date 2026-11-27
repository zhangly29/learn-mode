# Java Mastery — Knowledge Map

> This file is an index for direct concept lookup. It does not define learning order.
> The learner may choose any concept from any arc. Prerequisites are scaffolding hints only.

## Arc Overview

| Arc | 中文主题 | 适合查找的问题 |
|-----|----------|----------------|
| 1 | 对象的真相 | 对象头、字段布局、equals/hashCode、代理、引用、ThreadLocal |
| 2 | Java 的后门 | 泛型擦除、反射、注解、String、异常设计 |
| 3 | 集合的设计哲学 | 集合选择、HashMap、并发集合、Stream、Optional |
| 4 | IO 的演进 | BIO、NIO、Buffer、Selector、Reactor、Netty |
| 5 | 并发这道坎 | JMM、锁、volatile、CAS、线程池、CompletableFuture |
| 6 | JVM 内部机制 | 内存区域、GC、类加载、字节码、生产诊断 |
| 7 | 设计的智慧 | SOLID、设计模式、重构、领域边界 |
| 8 | 现代 Java | records、sealed、pattern matching、virtual threads、JDK 迁移 |
| 9 | Spring 的灵魂 | IoC、Bean 生命周期、循环依赖、AOP |
| 10 | Spring Boot 的魔法 | 启动流程、自动配置、starter、Actuator |
| 11 | Web 请求全链路 | DispatcherServlet、参数绑定、异常处理、幂等、限流 |
| 12 | 数据访问层 | JDBC、连接池、事务、MyBatis、读写分离 |
| 13 | 安全与分布式入门 | Spring Security、JWT、RBAC、Web 安全、微服务代价 |
| 14 | 数据库深水区 | InnoDB、索引、MVCC、锁、死锁 |
| 15 | Redis 实战 | 数据结构、缓存策略、分布式锁、Redis Cluster |
| 16 | 消息队列 | MQ 选型、可靠投递、幂等消费、积压治理 |
| 17 | 工程能力 | 技术方案、code review、可观测性、容器化、性能闭环 |
| 18 | 系统设计基础 | 容量估算、SLO、扩展路径、迁移、一致性与存储选择 |
| 19 | 微服务治理 | Nacos、Sentinel、Seata、Gateway、OpenFeign、Dubbo 3、灰度发布 |
| 20 | 搜索与数据同步 | Elasticsearch、ELK/Loki、Canal、Debezium、Flink CDC、ClickHouse |
| 21 | Linux 与网络基本功 | Linux 排查、TCP/HTTP/TLS、Nginx、负载均衡、抓包 |
| 22 | AI 时代的 Java 后端 | Spring AI、LangChain4j、RAG、向量数据库、MCP、Agent、AI 工程化 |
| 23 | 企业级项目剧本 | 订单支付、秒杀、权限、通知、调度、数据同步、AI 知识库 |

## Lookup Rule

1. Search all arc files for the learner's concept name, Chinese keyword, or English alias.
2. Load the target arc file.
3. If the selected concept depends on another concept, teach the smallest prerequisite slice inline.
4. Return to the selected concept; do not convert the session into a linear curriculum.

## Bridge Hints

Use these only to enrich L0/L2 explanations or to provide comparisons.

| From | Useful Bridge |
|------|---------------|
| Arc 1 → Arc 3 | equals/hashCode 契约解释 HashMap 正确性 |
| Arc 1 → Arc 5 | Mark Word 帮助理解 synchronized 锁状态 |
| Arc 1 → Arc 9 | 代理分派帮助理解 Spring AOP |
| Arc 2 → Arc 9 | 反射和注解支撑 IoC/AOP |
| Arc 3 → Arc 15 | HashMap/缓存模型帮助理解 Redis key 设计 |
| Arc 4 → Arc 11 | BIO/NIO 解释 Web 容器线程模型 |
| Arc 4 → Arc 16 | backpressure 帮助理解 MQ 积压 |
| Arc 5 → Arc 12 | ThreadLocal 和代理解释事务上下文 |
| Arc 5 → Arc 16 | 幂等和并发控制解释消息重复消费 |
| Arc 6 → Arc 17 | JVM 诊断工具支撑生产事故处理 |
| Arc 7 → Arc 9 | Factory/Proxy/Observer/Template Method 在 Spring 中反复出现 |
| Arc 8 → Arc 5 | virtual threads 重新理解阻塞 IO 和线程成本 |
| Arc 10 → Arc 17 | Actuator/Micrometer 是可观测性的入口 |
| Arc 11 → Arc 13 | Filter chain 连接 Web 请求链路与 Spring Security |
| Arc 12 → Arc 14 | MyBatis SQL 最终落到 InnoDB 执行和锁 |
| Arc 13 → Arc 18 | 微服务代价引出一致性和存储选择 |
| Arc 13 → Arc 19 | 认证授权和网关治理共同构成微服务入口安全 |
| Arc 14 → Arc 18 | 数据库扩展路径需要理解索引、锁和 MVCC 成本 |
| Arc 14 → Arc 20 | binlog、索引和查询模型支撑 CDC 与 Elasticsearch 同步 |
| Arc 15 → Arc 18 | 缓存策略是扩展路径的一部分 |
| Arc 15 → Arc 23 | Redis Lua、分布式锁和热点治理支撑秒杀项目 |
| Arc 16 → Arc 18 | MQ 是削峰、解耦和最终一致性的工具 |
| Arc 16 → Arc 19 | 可靠消息和本地消息表支撑微服务最终一致 |
| Arc 16 → Arc 20 | Kafka 连接 CDC、日志和流处理链路 |
| Arc 17 → Arc 18 | 技术方案写法承载系统设计内容 |
| Arc 17 → Arc 21 | 生产排障离不开 Linux、网络和操作系统视角 |
| Arc 17 → Arc 22 | AI 工程化需要可观测、限流、测试和发布能力 |
| Arc 18 → Arc 19 | 系统设计中的服务拆分落到注册、网关、治理和发布 |
| Arc 18 → Arc 23 | 项目剧本把容量、SLO、一致性和迁移方法串成作品 |
| Arc 19 → Arc 23 | 微服务治理能力支撑企业项目从单体走向多服务 |
| Arc 20 → Arc 23 | 搜索和同步能力支撑数据同步系统、日志平台和 AI 知识库 |
| Arc 21 → Arc 17 | Linux/网络排查是工程稳定性的底座 |
| Arc 22 → Arc 23 | Spring AI/RAG/MCP 能力汇入企业 AI 知识库项目 |
