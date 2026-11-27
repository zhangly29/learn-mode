# Arc 8: 现代 Java

**核心问题**：Java 9-21 的新特性到底是在修复哪些老 Java 写法的痛点？

**P6 定位**：能在项目中合理使用现代语法和 API，让代码更安全、更短、更可维护。JEP 历史细节作为 L3 Note。

---

## Concept Pool

**M1 — 数据建模语法**
- var：理解局部类型推断适合减少噪音，不适合隐藏意图。`[M1][P6-light]`
- records：解释不可变数据载体为什么减少样板代码。`[M1][P6-core]`
- sealed classes：理解受控继承如何让模型边界更清晰。`[M1][P6-heavy]`
- pattern matching for instanceof：理解类型判断和转换合并的安全性。`[M1][P6-medium]`
- switch expression：解释表达式化 switch 如何减少遗漏和副作用。`[M1][P6-medium]`

**M2 — API 与集合增强**
- List.of/Set.of/Map.of：理解不可变小集合工厂的用途和限制。`[M2][P6-light]`
- Stream enhancements：掌握 `takeWhile/dropWhile/iterate` 等实用增强。`[M2][P6-medium]`
- Optional enhancements：理解现代 Optional API 如何表达边界。`[M2][P6-light]`
- String enhancements：掌握 `isBlank/lines/strip/formatted` 的实际价值。`[M2][P6-light]`
- HttpClient：理解 JDK 内置 HTTP 客户端替代老旧方案的意义。`[M2][P6-medium]`

**M3 — 并发与运行时演进**
- virtual threads：理解它解决阻塞 IO 线程成本，不是让 CPU 计算变快。`[M3][P6-core]`
- structured concurrency：知道它想解决子任务泄漏和取消传播问题。`[M3][P6-medium]`
- scoped values：理解它为什么尝试替代部分 ThreadLocal 场景。`[M3][P6-medium]`
- G1 default：知道现代 JDK 默认 GC 选择背后的延迟/吞吐折中。`[M3][P6-medium]`
- modular runtime awareness：理解模块化主要解决依赖边界和运行时裁剪。`[M3][P6-medium]`

**M4 — 迁移判断**
- source/target/release：理解编译兼容性三者差异。`[M4][P6-medium]`
- dependency compatibility：解释升级 JDK 前为什么要查依赖和反射访问。`[M4][P6-heavy]`
- illegal reflective access：理解强封装对老框架的影响。`[M4][P6-heavy]`
- modernization refactor：把 legacy POJO/if-else/null 处理改为现代写法。`[M4][P6-medium]`

## Milestones

- **M1**：现代语法建模。学完后能用 records、sealed、pattern matching 改善模型表达。
- **M2**：API 增强。学完后能识别哪些新 API 真能减少错误和样板。
- **M3**：运行时演进。学完后能解释 virtual threads 等新机制解决的真实问题。
- **M4**：升级迁移。学完后能评估从 JDK 8 迁移到现代 JDK 的主要风险。
