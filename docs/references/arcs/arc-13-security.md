# Arc 13: 安全与分布式入门

**核心问题**：为什么“能登录”不等于“系统安全”，为什么“拆成微服务”不等于“系统更好”？

**P6 定位**：能实现和解释常见认证授权、防注入、防 XSS/CSRF/CORS，并理解微服务拆分的基本代价。

---

## Concept Pool

**M1 — 认证**
- authentication vs authorization：区分“你是谁”和“你能做什么”。`[M1][P6-core]`
- Security Filter Chain：理解认证为什么发生在 controller 之前。`[M1][P6-core]`
- JWT structure：解释 header/payload/signature 的用途和边界。`[M1][P6-medium]`
- access token vs refresh token：理解短期访问和长期续期的分工。`[M1][P6-heavy]`
- OAuth2/OIDC：理解授权码、客户端、资源服务器和身份提供方的基本分工。`[M1][P6-heavy]`
- password hashing：理解 BCrypt/Argon2 为什么替代明文和普通 hash。`[M1][P6-core]`

**M2 — 授权**
- RBAC：理解 User/Role/Permission 模型如何表达权限。`[M2][P6-core]`
- method security：解释 `@PreAuthorize` 为什么比散落 if 更集中。`[M2][P6-medium]`
- PermissionEvaluator：理解对象级权限如何处理“只能操作自己的任务”。`[M2][P6-heavy]`
- least privilege：解释最小权限如何降低误操作和攻击面。`[M2][P6-medium]`

**M3 — Web 安全**
- SQL injection：理解参数化查询为什么能阻断拼接 SQL 攻击。`[M3][P6-core]`
- XSS：区分 stored/reflected/DOM XSS，理解输出编码和 CSP 的作用。`[M3][P6-heavy]`
- CSRF：解释浏览器自动带 cookie 为什么会导致跨站请求伪造。`[M3][P6-heavy]`
- SSRF：理解服务端代替攻击者访问内网资源的风险和防线。`[M3][P6-heavy]`
- CORS：理解浏览器同源策略、preflight 和服务端允许列表。`[M3][P6-medium]`
- security headers：知道常见响应头如何降低浏览器侧风险。`[M3][P6-light]`

**M4 — 分布式入门**
- monolith vs microservice：理解拆分带来的独立部署和分布式复杂度。`[M4][P6-core]`
- service discovery：解释服务实例动态变化时如何找到对方。`[M4][P6-medium]`
- API gateway：理解统一入口、鉴权、限流、路由的价值。`[M4][P6-medium]`
- distributed transaction awareness：知道本地事务不再覆盖跨服务操作。`[M4][P6-heavy]`
- idempotency in distributed calls：理解重试为什么必须配合幂等。`[M4][P6-core]`

## Milestones

- **M1**：认证链路。学完后能解释一次登录请求如何被 Spring Security 处理。
- **M2**：授权模型。学完后能设计角色权限和对象级权限的边界。
- **M3**：Web 攻防基础。学完后能解释 SQLi、XSS、CSRF、CORS 的根因和防线。
- **M4**：分布式意识。学完后能判断微服务拆分带来的收益和代价。
