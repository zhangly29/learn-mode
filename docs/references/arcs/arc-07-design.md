# Arc 7: 设计的智慧

**核心问题**：设计模式和原则到底是在解决什么维护痛苦，而不是背诵哪些名字？

**P6 定位**：能在代码评审和重构中识别职责混乱、耦合过高和扩展点缺失。DDD 大规模建模作为 L3 Note。

---

## Concept Pool

**M1 — 设计原则**
- SRP：理解一个类为什么不应该承担多个变化原因。`[M1][P6-core]`
- OCP：解释扩展开放、修改关闭背后的发布风险。`[M1][P6-medium]`
- LSP：理解继承破坏替换性会怎样污染调用方。`[M1][P6-medium]`
- ISP：解释胖接口为什么让实现类背负无关方法。`[M1][P6-light]`
- DIP：理解依赖抽象如何降低上层对细节的绑定。`[M1][P6-core]`
- composition over inheritance：解释组合为什么常比继承更稳。`[M1][P6-medium]`

**M2 — 创建与结构模式**
- Singleton：理解全局唯一对象的便利和测试/并发代价。`[M2][P6-medium]`
- Factory Method：解释创建逻辑从调用方搬出去的价值。`[M2][P6-medium]`
- Builder：理解复杂对象构造为什么需要分步且可读。`[M2][P6-medium]`
- Adapter：解释旧接口和新接口如何隔离变化。`[M2][P6-light]`
- Decorator：理解运行时叠加能力为什么比继承灵活。`[M2][P6-medium]`
- Proxy：理解访问控制、懒加载、AOP 为什么常用代理。`[M2][P6-core]`

**M3 — 行为模式**
- Strategy：理解算法变化如何从 if-else 中抽离。`[M3][P6-core]`
- State：解释状态机为什么比散落条件判断更安全。`[M3][P6-heavy]`
- Observer：理解事件通知如何降低发布者和订阅者耦合。`[M3][P6-medium]`
- Template Method：解释固定流程加可变步骤的设计。`[M3][P6-medium]`
- Chain of Responsibility：理解过滤器链、拦截器链背后的模式。`[M3][P6-core]`

**M4 — 重构与领域边界**
- code smell：识别长方法、过大类、重复逻辑和霰弹式修改。`[M4][P6-core]`
- refactoring safety：理解小步重构为什么需要测试保护。`[M4][P6-medium]`
- Entity vs Value Object：理解身份对象和值对象的建模差异。`[M4][P6-medium]`
- Aggregate Root：知道聚合边界用于保护一致性，不是随意套概念。`[M4][P6-heavy]`
- Domain Event：理解业务事件如何表达领域事实。`[M4][P6-medium]`

## Milestones

- **M1**：原则识别。学完后能在代码中指出 SOLID 违反点和维护风险。
- **M2**：创建与结构重构。学完后能用工厂、构建器、装饰器、代理解决具体耦合问题。
- **M3**：行为变化管理。学完后能把 if-else、状态分支、通知逻辑重构为清晰结构。
- **M4**：领域边界。学完后能做 P6 级别的小型领域建模和安全重构。
