# Arc 17: 工程能力

**核心问题**：一个 P6 Java 工程师如何把“代码能跑”提升到“服务可维护、可诊断、可交付”？

**P6 定位**：能写清技术方案、做有效 code review、接入可观测性、容器化服务、执行一次性能优化闭环。

---

## Concept Pool

**M1 — 技术方案**
- design doc structure：理解背景、目标、非目标、方案、风险、发布计划的顺序。`[M1][P6-core]`
- option comparison：用明确维度比较 2-3 个方案，而不是凭偏好拍板。`[M1][P6-core]`
- risk assessment：理解 likelihood × impact 如何帮助排序风险。`[M1][P6-medium]`
- rollout plan：解释灰度、回滚、开关为什么属于设计的一部分。`[M1][P6-heavy]`
- C4 lightweight diagrams：用少量图表达上下文、容器和组件关系。`[M1][P6-medium]`

**M2 — Code Review 与事故处理**
- review intent：理解 review 是发现风险，不是挑格式。`[M2][P6-core]`
- constructive feedback：写出具体、可执行、带理由的评审意见。`[M2][P6-medium]`
- LGTM criteria：知道什么情况下可以通过，什么必须挡住。`[M2][P6-medium]`
- incident SOP：理解发现、止血、定位、修复、复盘的顺序。`[M2][P6-core]`
- postmortem：写出无责复盘中的时间线、根因和行动项。`[M2][P6-medium]`

**M3 — 可观测性**
- logs/metrics/traces：区分三大支柱分别回答什么问题。`[M3][P6-core]`
- structured logging：理解 JSON 日志和字段化查询的价值。`[M3][P6-medium]`
- MDC correlation id：解释请求 ID 如何串起跨层日志。`[M3][P6-core]`
- Micrometer metrics：理解 Counter/Timer/Gauge 的基本使用。`[M3][P6-medium]`
- RED/USE methods：用 Rate/Errors/Duration 和 Utilization/Saturation/Errors 看服务。`[M3][P6-heavy]`
- OpenTelemetry basics：理解 trace/span/context propagation 的主线。`[M3][P6-heavy]`

**M4 — 容器化与交付**
- Dockerfile layering：理解镜像层缓存和构建速度。`[M4][P6-medium]`
- multi-stage build：解释构建环境和运行环境为什么要分离。`[M4][P6-medium]`
- JVM container awareness：理解容器内存限制下 JVM 参数为什么重要。`[M4][P6-heavy]`
- Kubernetes Pod/Deployment/Service：掌握最小运行单元、滚动更新和服务发现。`[M4][P6-medium]`
- readiness/liveness probes：解释流量接入和进程存活为什么要分开。`[M4][P6-core]`
- graceful shutdown in container：理解 SIGTERM 后如何保护请求和消息消费。`[M4][P6-heavy]`
- Jenkins/GitLab CI：理解构建、测试、镜像、部署、回滚的流水线主线。`[M4][P6-core]`
- SBOM 与镜像安全：知道依赖清单、漏洞扫描和 Trivy/Snyk 在供应链安全中的位置。`[M4][P6-heavy]`

**M5 — 测试体系**
- JUnit 5：掌握现代 Java 单元测试的结构和断言边界。`[M5][P6-core]`
- Mockito/AssertJ：理解 mock 隔离和可读断言的用途。`[M5][P6-medium]`
- Spring Boot Test：知道集成测试如何启动最小必要上下文。`[M5][P6-medium]`
- Testcontainers：理解用真实中间件容器替代脆弱 mock 的价值。`[M5][P6-heavy]`
- contract testing awareness：知道契约测试如何保护服务间 API。`[M5][P6-medium]`

**M6 — 性能工程**
- benchmark pitfalls：理解预热、死代码消除、常量折叠为什么会骗你。`[M6][P6-heavy]`
- JMH basics：能写一个不太离谱的 Java microbenchmark。`[M6][P6-medium]`
- load testing：理解 wrk/k6/JMeter 压测要看吞吐、延迟、错误率。`[M6][P6-medium]`
- profiling：用 async-profiler/JFR 找 CPU、分配、锁热点。`[M6][P6-core]`
- optimize-measure loop：解释优化必须重新测量，不靠感觉验收。`[M6][P6-core]`

## Milestones

- **M1**：方案表达。学完后能写出 P6 级别的小型技术方案和 rollout plan。
- **M2**：协作质量。学完后能做有效 code review，并参与事故复盘。
- **M3**：可观测性。学完后能让服务具备日志、指标、追踪三类诊断信号。
- **M4**：部署交付。学完后能解释容器化 Java 服务的关键运行边界。
- **M5**：测试体系。学完后能用单元、集成和容器化测试保护模块质量。
- **M6**：性能闭环。学完后能完成一次“测量-定位-优化-复测”的基本流程。
