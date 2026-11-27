# Arc 9: Spring 的灵魂

**核心问题**：Spring 为什么能把对象创建、依赖关系和横切逻辑从业务代码里拿走？

**P6 定位**：能解释 IoC、Bean 生命周期、循环依赖、AOP 和常见扩展点。Spring 源码完整调用链作为 L3 Note。

---

## Concept Pool

**M1 — IoC 与 Bean**
- IoC container：理解对象创建权为什么从业务代码转移到容器。`[M1][P6-core]`
- BeanDefinition：解释 Spring 为什么先描述 Bean，再创建 Bean。`[M1][P6-heavy]`
- dependency injection：理解构造器注入、setter 注入、字段注入的取舍。`[M1][P6-core]`
- Bean scope：解释 singleton/prototype/request 等作用域如何影响状态管理。`[M1][P6-medium]`
- ApplicationContext：理解它比 BeanFactory 多了哪些应用级能力。`[M1][P6-medium]`

**M2 — 生命周期与扩展点**
- Bean lifecycle：理解实例化、属性填充、初始化、销毁的大致顺序。`[M2][P6-core]`
- BeanPostProcessor：解释为什么它是框架增强 Bean 的关键入口。`[M2][P6-heavy]`
- InitializingBean/@PostConstruct：理解初始化回调的时机和边界。`[M2][P6-medium]`
- FactoryBean：解释“生产 Bean 的 Bean”解决什么创建问题。`[M2][P6-heavy]`
- ApplicationEvent：理解事件发布如何解耦业务扩展。`[M2][P6-medium]`

**M3 — 循环依赖与代理**
- circular dependency：理解属性注入下循环依赖为什么能被部分解决。`[M3][P6-heavy]`
- three-level cache：解释三级缓存为什么与提前暴露代理有关。`[M3][P6-core]`
- constructor cycle failure：理解构造器循环依赖为什么无法靠提前暴露解决。`[M3][P6-heavy]`
- early proxy exposure：解释 AOP 代理与循环依赖交织时的问题。`[M3][P6-heavy]`

**M4 — AOP**
- proxy-based AOP：理解 Spring AOP 为什么基于代理而不是修改原始类。`[M4][P6-core]`
- JDK vs CGLIB selection：解释接口代理和子类代理的选择。`[M4][P6-heavy]`
- pointcut/advice：理解切点和通知把“在哪做”和“做什么”分离。`[M4][P6-medium]`
- self-invocation failure：解释同类内部调用为什么绕过 AOP。`[M4][P6-core]`
- transaction as AOP：理解事务注解本质是代理增强。`[M4][P6-core]`

## Milestones

- **M1**：容器入口。学完后能解释 IoC/DI 为什么让对象关系可管理。
- **M2**：生命周期扩展。学完后能说明 Bean 在创建过程中哪些点可以被框架或业务插入。
- **M3**：循环依赖。学完后能解释三级缓存能解决什么、不能解决什么。
- **M4**：AOP 代理。学完后能定位代理选择、自调用失效和事务不生效问题。
