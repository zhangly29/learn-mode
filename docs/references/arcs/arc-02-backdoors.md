# Arc 2: Java 的后门

**核心问题**：Java 看起来是静态、类型安全、面向对象的语言，为什么又留了反射、注解、泛型擦除这些“后门”？

**P6 定位**：能看懂框架如何绕过普通 Java 代码路径完成发现、装配、代理和元数据处理。字节码细节作为 L3 Note。

---

## Concept Pool

**M1 — 泛型与类型边界**
- Type erasure：理解泛型为什么主要存在于编译期，运行时为什么看不到 `List<String>`。`[M1][P6-core]`
- bounded wildcard：理解 `? extends` 和 `? super` 解决读写方向问题。`[M1][P6-medium]`
- PECS 原则：把 Producer Extends Consumer Super 用在集合 API 设计中。`[M1][P6-medium]`
- bridge method：解释泛型擦除后 JVM 如何保持多态语义。`[M1][P6-heavy]`

**M2 — 反射与注解**
- Class metadata：理解 `Class<?>` 对象为什么是框架入口。`[M2][P6-medium]`
- Reflection access：理解反射如何读取字段、调用方法，以及为什么它绕过了普通调用路径。`[M2][P6-heavy]`
- Annotation retention：解释注解为什么有 SOURCE/CLASS/RUNTIME 三种保留策略。`[M2][P6-medium]`
- Meta-annotation：理解 `@Target`、`@Retention`、组合注解如何支撑 Spring 注解模型。`[M2][P6-medium]`
- Mini framework scan：理解扫描 classpath + 读取注解 + 反射实例化的最小框架闭环。`[M2][P6-heavy]`

**M3 — 字符串、异常与边界设计**
- String immutability：理解字符串为什么不可变，以及它如何影响安全、缓存和并发。`[M3][P6-core]`
- String pool：理解字面量池和 `intern()` 的基本行为，避免错误优化。`[M3][P6-medium]`
- Exception hierarchy：区分 checked/unchecked exception 的设计取舍。`[M3][P6-medium]`
- Business exception：设计业务异常层次，避免吞异常和到处抛 `RuntimeException`。`[M3][P6-medium]`
- Stack trace cost：理解异常不是普通分支控制工具。`[M3][P6-light]`

## Milestones

- **M1**：泛型边界。学完后能解释类型擦除为何存在，并能正确设计带通配符的集合 API。
- **M2**：框架后门。学完后能解释反射和注解如何支撑一个最小 IoC/JSON 框架。
- **M3**：语言边界设计。学完后能解释 String 和异常体系背后的工程取舍。
