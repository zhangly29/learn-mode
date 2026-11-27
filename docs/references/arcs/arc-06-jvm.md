# Arc 6: JVM 内部机制

**核心问题**：线上 Java 服务出问题时，JVM 到底在背后做了什么？

**P6 定位**：能定位常见 OOM、GC、类加载、线程和 CPU 问题。GC 算法源码和调参公式作为 L3 Note。

---

## Concept Pool

**M1 — 运行时内存**
- heap：理解对象主要分配在哪里，以及 OOM 的常见原因。`[M1][P6-core]`
- stack：理解方法调用帧、局部变量和 `StackOverflowError`。`[M1][P6-medium]`
- metaspace：理解类元数据为什么从 PermGen 迁到本地内存。`[M1][P6-medium]`
- direct memory：解释 Netty/ByteBuffer 堆外内存为什么不在 heap 里。`[M1][P6-heavy]`
- native memory tracking：知道如何区分 heap OOM 和 native memory 问题。`[M1][P6-heavy]`

**M2 — GC 心智模型**
- generational hypothesis：理解分代 GC 为什么有效。`[M2][P6-core]`
- GC roots：解释对象为什么“可达”就不能回收。`[M2][P6-core]`
- young GC vs old GC：理解不同区域回收的触发和影响。`[M2][P6-medium]`
- G1 region model：理解 G1 为什么按 region 管理堆。`[M2][P6-heavy]`
- ZGC/Shenandoah awareness：知道低延迟 GC 解决什么问题，细节作为 L3 Note。`[M2][P6-medium]`

**M3 — GC 诊断**
- GC log reading：能从日志看出频率、暂停时间和回收效果。`[M3][P6-core]`
- allocation rate：理解对象创建速度如何压垮 young GC。`[M3][P6-heavy]`
- memory leak pattern：区分真正泄漏和缓存/队列增长。`[M3][P6-core]`
- heap dump basics：知道 dominator tree 和 retained size 用来定位保留链。`[M3][P6-heavy]`
- safepoint：理解 STW 不只来自 GC。`[M3][P6-medium]`

**M4 — 类加载与字节码**
- class loading phases：理解 loading/linking/initialization 的基本顺序。`[M4][P6-medium]`
- parent delegation：解释双亲委派解决类冲突和安全问题。`[M4][P6-heavy]`
- custom classloader：理解插件、容器、热部署为什么需要自定义加载器。`[M4][P6-medium]`
- bytecode basics：能读懂 `javap` 输出中的调用和字段访问主线。`[M4][P6-medium]`
- class initialization deadlock：知道类初始化锁可能造成死锁。`[M4][P6-heavy]`

**M5 — 生产诊断**
- jps/jcmd/jstack：定位进程、线程栈和死锁。`[M5][P6-core]`
- jmap/MAT：定位大对象和保留链。`[M5][P6-heavy]`
- JFR：理解低开销生产事件记录的用途。`[M5][P6-medium]`
- Arthas basics：用 dashboard/thread/trace/watch 观察运行时。`[M5][P6-core]`
- CPU spike SOP：把高 CPU 线程映射到 Java 栈。`[M5][P6-heavy]`

## Milestones

- **M1**：内存区域。学完后能把 OOM、StackOverflow、DirectMemory 问题映射到正确区域。
- **M2**：GC 模型。学完后能解释分代、可达性和主流收集器解决的问题。
- **M3**：GC 诊断。学完后能读 GC 日志和 heap dump 的关键线索。
- **M4**：类加载。学完后能解释类何时加载、何时初始化、为什么双亲委派存在。
- **M5**：线上排障。学完后能执行 CPU、死锁、内存问题的基本定位路径。
