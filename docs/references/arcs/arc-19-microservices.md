# Arc 19: 微服务治理

**核心问题**：服务拆开以后，谁来负责发现、配置、调用、限流、事务和发布秩序？

**P6 定位**：能搭建和维护常见 Spring Cloud Alibaba 微服务模块，理解 Nacos、Sentinel、Seata、Gateway、OpenFeign、Dubbo 3 的职责和边界。

---

## Concept Pool

**M1 — 注册配置与服务调用**
- Nacos service discovery：理解服务实例动态上下线时如何被发现。`[M1][P6-core]`
- Nacos config center：解释配置中心如何让配置变更脱离重新发版。`[M1][P6-medium]`
- OpenFeign：理解声明式 HTTP 调用如何简化服务间调用，也隐藏了超时和重试风险。`[M1][P6-core]`
- Spring Cloud LoadBalancer：理解客户端负载均衡如何选择实例。`[M1][P6-medium]`
- Dubbo 3：知道 RPC 与 HTTP 调用的差异，以及 Triple 协议的企业位置。`[M1][P6-medium]`

**M2 — 网关与流量治理**
- Spring Cloud Gateway：理解统一入口如何处理路由、鉴权、限流和灰度。`[M2][P6-core]`
- Gateway filter chain：解释请求在网关过滤器链中如何被增强。`[M2][P6-heavy]`
- Sentinel flow control：理解 QPS、并发线程数和热点参数限流。`[M2][P6-core]`
- circuit breaking：解释熔断保护下游和保护自己的差别。`[M2][P6-heavy]`
- fallback design：理解降级返回不能制造更大的业务错误。`[M2][P6-medium]`

**M3 — 分布式事务与一致性**
- Seata AT：理解代理数据源、undo_log 和全局事务的基本模型。`[M3][P6-heavy]`
- TCC：解释 Try/Confirm/Cancel 如何把业务资源预留显式化。`[M3][P6-heavy]`
- Saga：理解长事务拆成可补偿步骤的适用场景。`[M3][P6-medium]`
- local message table：理解本地消息表如何实现最终一致。`[M3][P6-core]`
- idempotency in services：用唯一键、状态机和版本号保护重试。`[M3][P6-core]`

**M4 — 发布与契约**
- canary release：理解小流量验证如何降低发布风险。`[M4][P6-core]`
- blue-green deployment：解释蓝绿切换的速度和资源成本。`[M4][P6-medium]`
- traffic coloring：理解流量染色如何做灰度和链路排查。`[M4][P6-heavy]`
- contract testing：知道服务契约如何防止提供方破坏调用方。`[M4][P6-medium]`
- service versioning：理解接口版本和服务版本如何避免联动发布。`[M4][P6-medium]`

## Milestones

- **M1**：服务发现与调用。学完后能解释 Nacos、OpenFeign、LoadBalancer、Dubbo 3 的协作边界。
- **M2**：流量入口。学完后能用 Gateway 和 Sentinel 设计基础流量治理。
- **M3**：一致性处理。学完后能在 Seata、TCC、Saga、本地消息表之间做 P6 级选择。
- **M4**：发布治理。学完后能设计灰度、契约和版本管理的基本方案。
