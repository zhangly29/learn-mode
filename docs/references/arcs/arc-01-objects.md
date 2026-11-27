# Arc 1: 对象的真相

**核心问题**：每天 `new` 出来的对象，在 JVM 里到底是什么？

**P6 定位**：能解释对象布局、身份、引用和分派机制，足够支撑日常性能排查、集合正确性、代理理解和内存问题定位。JOL 位级计算属于 L3 Note。

---

## Concept Pool

**M1 — 对象头与压缩指针**
- Mark Word：理解对象头为什么要把 hash、锁状态、GC 年龄塞进同一块空间。`[M1][P6-heavy]`
- Mark Word 状态变化：解释 `hashCode()`、锁竞争、GC 标记为什么会互相影响。`[M1][P6-heavy]`
- Klass Pointer：对象如何找到自己的类元数据，以及压缩类指针解决了什么内存问题。`[M1][P6-medium]`
- Compressed oops：为什么 64-bit JVM 还想用 32-bit 引用，以及 shift-by-3 的基本模型。`[M1][P6-heavy]`
- 32GB 堆边界：理解压缩指针开关对内存占用的影响，具体计算作为课外备注。`[M1][P6-medium]`

**M2 — 字段布局与对象大小**
- 基本字段大小：知道 primitive、reference 在对象中如何占位，避免凭感觉估内存。`[M2][P6-light]`
- 对齐填充：理解 HotSpot 为什么按 8 字节对齐，以及小字段也会让对象变大。`[M2][P6-medium]`
- 字段重排：理解 JVM 为什么调整字段顺序来减少 padding。`[M2][P6-medium]`
- 继承布局：解释父类字段、子类字段和 gap filling 如何共同决定对象大小。`[M2][P6-medium]`
- 数组对象头：理解数组为什么比普通对象多长度字段，以及大数组内存如何估算。`[M2][P6-light]`

**M3 — 身份、拷贝与不可变**
- 对象分配路径：从 TLAB 到 Eden 的基本路径，知道为什么分配通常很快。`[M3][P6-medium]`
- shallow copy vs deep copy：解释复制对象时引用共享造成的业务 bug。`[M3][P6-medium]`
- immutable object：理解不可变对象为什么天然线程安全，以及为什么仍要防御性拷贝。`[M3][P6-medium]`
- equals/hashCode 契约：理解对象身份和逻辑相等的差别，这是集合正确性的基础。`[M3][P6-core]`
- escape analysis：知道对象可能被标量替换，避免把 JOL 结果当成所有运行时真相。`[M3][P6-medium]`

**M4 — 方法分派**
- overload 静态分派：解释编译期如何选择重载方法。`[M4][P6-medium]`
- override 动态分派：解释运行时接收者类型如何决定调用目标。`[M4][P6-medium]`
- vtable：理解普通虚方法查找为什么不需要每次全表搜索。`[M4][P6-heavy]`
- itable：理解接口调用为什么比类虚方法多一层间接性。`[M4][P6-medium]`
- JIT devirtualization：解释为什么多态在很多场景下几乎不贵。`[M4][P6-heavy]`

**M5 — 代理与调用成本**
- JDK dynamic proxy：理解接口代理、`InvocationHandler` 和 Spring AOP 的常见限制。`[M5][P6-heavy]`
- CGLIB proxy：理解子类代理为什么不能代理 `final` 方法。`[M5][P6-heavy]`
- proxy self-invocation：解释同类内部调用为什么绕过代理，这是 Spring 常见坑。`[M5][P6-core]`
- inline caching：理解单态、双态、多态调用点如何影响 JIT 优化。`[M5][P6-medium]`

**M6 — 引用类型与清理**
- strong reference：默认引用为什么会阻止对象被回收。`[M6][P6-light]`
- soft reference：理解它为什么不适合做可靠缓存。`[M6][P6-medium]`
- weak reference：理解 `WeakHashMap` 和 ThreadLocalMap Entry 的回收语义。`[M6][P6-medium]`
- phantom reference：理解它不是为了访问对象，而是为了清理通知。`[M6][P6-medium]`
- ReferenceQueue/Cleaner：理解对象清理从 `finalize` 走向 Cleaner 的原因。`[M6][P6-medium]`

**M7 — 对象知识的生产坑**
- ThreadLocalMap 泄漏：理解 weak key、strong value 和线程池复用如何制造内存泄漏。`[M7][P6-core]`
- InheritableThreadLocal：解释在线程池里继承上下文为什么容易错。`[M7][P6-medium]`
- @Contended 与 false sharing：理解缓存行竞争为什么会拖慢计数器。`[M7][P6-heavy]`
- SoftReference cache trap：解释为什么生产缓存更应使用 Caffeine/Guava Cache。`[M7][P6-heavy]`

## Milestones

- **M1**：对象头导航。学完后能解释对象头为什么存在，并能看懂 JOL 输出里的关键字段。
- **M2**：对象大小判断。学完后能预测普通对象、继承对象和数组的大致内存占用。
- **M3**：对象身份与生命周期。学完后能避免 equals/hashCode、拷贝和不可变对象相关的常见 bug。
- **M4**：分派机制。学完后能解释一次方法调用到底由编译器、JVM 和 JIT 谁来决定。
- **M5**：代理调用。学完后能解释 Spring AOP 代理选择、自调用失效和调用成本。
- **M6**：引用语义。学完后能判断不同引用类型适合什么清理场景。
- **M7**：生产坑串联。学完后能定位 ThreadLocal 泄漏、false sharing 和软引用缓存问题。
