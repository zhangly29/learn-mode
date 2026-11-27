# Arc 11: Web 请求全链路

**核心问题**：一个 HTTP 请求进入 Spring 应用后，经历了哪些层次才变成业务结果？

**P6 定位**：能追踪 DispatcherServlet、参数绑定、返回转换、异常处理、幂等和限流。Servlet 规范细节作为 L3 Note。

---

## Concept Pool

**M1 — MVC 主链路**
- DispatcherServlet：理解前端控制器为什么统一接管请求。`[M1][P6-core]`
- HandlerMapping：解释 URL 如何找到 controller 方法。`[M1][P6-medium]`
- HandlerAdapter：理解 Spring 为什么需要适配不同 handler 调用方式。`[M1][P6-medium]`
- argument resolver：解释参数绑定如何把 HTTP 数据变成 Java 参数。`[M1][P6-heavy]`
- message converter：理解 JSON 请求/响应如何与对象互转。`[M1][P6-heavy]`

**M2 — API 设计**
- REST resource modeling：理解资源、方法和状态码的边界。`[M2][P6-medium]`
- unified response：解释统一响应体的便利和过度包装风险。`[M2][P6-medium]`
- validation：理解 Bean Validation 如何把输入错误前置。`[M2][P6-core]`
- global exception handling：解释异常如何转换成稳定 API 错误。`[M2][P6-core]`
- API versioning：知道版本演进如何避免破坏客户端。`[M2][P6-medium]`

**M3 — Web 生产问题**
- filter vs interceptor：理解 Servlet Filter 和 Spring Interceptor 的边界。`[M3][P6-core]`
- idempotency：解释重试、重复提交和幂等键如何保护写接口。`[M3][P6-heavy]`
- rate limiting：理解限流保护的是系统稳定性而不是惩罚用户。`[M3][P6-heavy]`
- pagination：解释分页为什么要限制大小并稳定排序。`[M3][P6-medium]`
- request context propagation：理解 traceId/userId 如何跨层传递。`[M3][P6-core]`

**M4 — WebFlux awareness**
- blocking MVC model：理解线程阻塞和同步调用的简单性。`[M4][P6-medium]`
- reactive model：知道 WebFlux 想解决高并发 IO 等待问题。`[M4][P6-medium]`
- backpressure in web：理解响应式背压的概念，不要求框架源码。`[M4][P6-light]`
- MVC vs WebFlux choice：能判断普通 CRUD 为什么通常不需要 WebFlux。`[M4][P6-medium]`

## Milestones

- **M1**：请求分发。学完后能追踪请求从 DispatcherServlet 到 controller 的主路径。
- **M2**：API 边界。学完后能设计稳定、可校验、可演进的接口。
- **M3**：生产保护。学完后能处理幂等、限流、分页和上下文传递。
- **M4**：模型选择。学完后能解释 MVC 与 WebFlux 的取舍。
