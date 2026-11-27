# Arc 5: 并发这道坎

**核心问题**：为什么多线程代码明明每行都对，合起来就错？

**P6 定位**：能识别可见性、原子性、顺序性问题，正确选择锁、并发工具和线程池。JMM 形式化证明作为 L3 Note。

---

## Concept Pool

**M1 — 并发 bug 分类**
- race condition：理解共享状态被交错执行破坏的根因。`[M1][P6-core]`
- visibility：解释一个线程写了，另一个线程为什么可能看不见。`[M1][P6-core]`
- atomicity：理解 `count++` 为什么不是一个原子操作。`[M1][P6-core]`
- ordering：理解编译器/CPU/JVM 重排序为什么可能改变观察结果。`[M1][P6-heavy]`
- happens-before：用少量规则解释“可见且有序”的边界。`[M1][P6-core]`

**M2 — 关键字与锁**
- synchronized：理解 monitor、互斥和可见性边界。`[M2][P6-core]`
- volatile：理解可见性和禁止特定重排序，但不提供复合原子性。`[M2][P6-core]`
- wait/notify：理解条件等待为什么必须配合循环检查。`[M2][P6-heavy]`
- lock escalation：知道偏向/轻量/重量级锁的演进动机，位级细节作为 L3 Note。`[M2][P6-medium]`
- ReentrantLock：理解显式锁、可中断、公平锁和条件队列。`[M2][P6-heavy]`

**M3 — 并发工具**
- Atomic classes：理解 CAS 解决什么问题，以及 ABA 为什么会出现。`[M3][P6-heavy]`
- LongAdder：理解热点计数为什么要分散到多个 cell。`[M3][P6-medium]`
- CountDownLatch：理解一次性门闩适合等待多个任务完成。`[M3][P6-light]`
- Semaphore：理解限流/资源池为什么是许可模型。`[M3][P6-medium]`
- ReadWriteLock：理解读多写少场景下的吞吐取舍。`[M3][P6-medium]`

**M4 — 线程池**
- ThreadPoolExecutor core model：理解 corePoolSize、queue、maxPoolSize 的执行顺序。`[M4][P6-core]`
- work queue choice：解释有界队列、无界队列、SynchronousQueue 的风险。`[M4][P6-heavy]`
- rejection policy：理解拒绝策略是保护系统而不是异常分支。`[M4][P6-medium]`
- pool sizing：知道 CPU-bound 和 IO-bound 线程池估算思路，精确计算作为 L3 Note。`[M4][P6-medium]`
- thread context leak：理解 MDC/ThreadLocal 在线程池复用下的污染。`[M4][P6-heavy]`

**M5 — 异步组合**
- CompletableFuture basics：理解 future 从阻塞等待变成链式组合。`[M5][P6-medium]`
- thenApply vs thenCompose：解释嵌套 future 为什么需要扁平化。`[M5][P6-medium]`
- exception handling：掌握 `exceptionally/handle/whenComplete` 的语义差异。`[M5][P6-medium]`
- executor selection：解释默认 ForkJoinPool 为什么可能污染业务隔离。`[M5][P6-heavy]`
- structured concurrency awareness：知道结构化并发想解决异步泄漏问题，JDK 细节作为 L3 Note。`[M5][P6-medium]`

## Milestones

- **M1**：并发问题分类。学完后能把 bug 归类为可见性、原子性或顺序性问题。
- **M2**：同步机制。学完后能说明 `synchronized`、`volatile`、`Lock` 分别保证什么、不保证什么。
- **M3**：并发工具选择。学完后能为计数、等待、限流、读写场景选择合适工具。
- **M4**：线程池治理。学完后能解释线程池参数如何保护系统，并识别常见配置坑。
- **M5**：异步编排。学完后能写出可控的 CompletableFuture 链并处理异常和线程隔离。
