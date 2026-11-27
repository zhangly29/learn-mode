# Arc 10: Spring Boot 的魔法

**核心问题**：Spring Boot 为什么能让一个复杂 Spring 应用“开箱即跑”？

**P6 定位**：能解释启动流程、自动配置、starter、配置绑定和生产监控。完整 SpringApplication 源码作为 L3 Note。

---

## Concept Pool

**M1 — 启动流程**
- SpringApplication：理解 `main()` 后 Boot 做了哪些应用启动准备。`[M1][P6-medium]`
- embedded server：解释内嵌 Tomcat/Jetty 为什么改变部署方式。`[M1][P6-core]`
- application context refresh：理解容器刷新是 Bean 创建和扩展点执行的主线。`[M1][P6-heavy]`
- startup failure analysis：知道 Boot 如何把启动失败变成更可读的错误。`[M1][P6-medium]`

**M2 — 自动配置**
- auto-configuration：理解 Boot 根据 classpath 和配置条件装配 Bean。`[M2][P6-core]`
- conditional annotations：解释 `@ConditionalOnClass/Bean/MissingBean/Property` 的设计。`[M2][P6-heavy]`
- configuration properties：理解配置绑定如何替代散落的 `@Value`。`[M2][P6-core]`
- auto-configuration ordering：知道配置顺序会影响 Bean 是否被创建。`[M2][P6-medium]`
- override strategy：解释如何用自定义 Bean 接管默认配置。`[M2][P6-medium]`

**M3 — Starter 与配置体系**
- starter design：理解 starter 为什么把依赖和自动配置打包。`[M3][P6-core]`
- custom starter：掌握一个自定义 starter 的最小结构。`[M3][P6-heavy]`
- environment profiles：理解 profile 如何隔离环境配置。`[M3][P6-medium]`
- externalized configuration：解释配置来源优先级为什么重要。`[M3][P6-medium]`
- configuration metadata：知道 IDE 自动提示来自哪里。`[M3][P6-light]`

**M4 — 生产可观测入口**
- Actuator endpoints：理解健康、指标、信息端点的用途和暴露风险。`[M4][P6-core]`
- health indicator：解释如何把业务依赖纳入健康检查。`[M4][P6-medium]`
- Micrometer basics：理解指标如何从代码进入 Prometheus/Grafana。`[M4][P6-medium]`
- structured logging with MDC：理解 traceId/requestId 为什么要进日志上下文。`[M4][P6-core]`
- graceful shutdown：解释停机时为什么要拒绝新请求并等待旧请求。`[M4][P6-heavy]`

## Milestones

- **M1**：启动主线。学完后能解释 Boot 应用从 `main()` 到端口监听发生了什么。
- **M2**：自动配置。学完后能判断一个 Bean 为什么被创建、为什么没被创建。
- **M3**：Starter 能力。学完后能设计一个小型自定义 starter。
- **M4**：生产入口。学完后能配置健康检查、指标、日志上下文和优雅停机。
