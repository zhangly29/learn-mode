# Arc 3: 集合的设计哲学

**核心问题**：为什么 Java 需要这么多集合，而不是一个万能容器？

**P6 定位**：能根据业务访问模式选择集合，解释 HashMap/ConcurrentHashMap/Stream 的常见坑。HashMap 概率推导作为 L3 Note。

---

## Concept Pool

**M1 — 集合选择**
- List vs Set vs Map：根据有序性、唯一性、键值访问选择容器。`[M1][P6-core]`
- ArrayList：理解连续数组带来的随机访问快、插入删除慢。`[M1][P6-medium]`
- LinkedList：解释为什么它很少是性能答案。`[M1][P6-medium]`
- HashSet：理解它本质依赖 HashMap 和 equals/hashCode。`[M1][P6-medium]`
- fail-fast iterator：理解并发修改为什么会触发 `ConcurrentModificationException`。`[M1][P6-heavy]`

**M2 — HashMap**
- hash spread：理解扰动函数为什么要混合高低位。`[M2][P6-medium]`
- power-of-two capacity：解释为什么容量是 2 的幂，索引用 `&` 替代 `%`。`[M2][P6-heavy]`
- put/get flow：能跟踪一次插入、冲突、覆盖和查询。`[M2][P6-core]`
- resize：理解扩容为什么贵，以及 JDK 8 如何拆分链表。`[M2][P6-heavy]`
- treeify threshold：知道链表转红黑树解决极端冲突，阈值推导作为 L3 Note。`[M2][P6-medium]`
- load factor 0.75：理解时间和空间之间的折中。`[M2][P6-medium]`

**M3 — 并发集合**
- Hashtable vs Collections.synchronizedMap：理解整表锁的简单与代价。`[M3][P6-medium]`
- ConcurrentHashMap：理解分段/桶级并发思想和读路径优化。`[M3][P6-heavy]`
- CopyOnWriteArrayList：理解读多写少场景下复制数组的取舍。`[M3][P6-medium]`
- BlockingQueue：理解生产者消费者模型中队列为什么是同步边界。`[M3][P6-core]`

**M4 — Stream 与 Optional**
- Stream pipeline：理解中间操作惰性和终止操作触发执行。`[M4][P6-medium]`
- map vs flatMap：解释嵌套数据展开为什么需要 flatMap。`[M4][P6-medium]`
- groupingBy/toMap：掌握分组和映射时的冲突处理。`[M4][P6-medium]`
- parallelStream trap：理解并行流为什么可能更慢或破坏线程上下文。`[M4][P6-heavy]`
- Optional boundary：理解 Optional 适合返回值，不适合字段和参数滥用。`[M4][P6-medium]`

## Milestones

- **M1**：集合选择。学完后能从访问模式出发选择集合，而不是背诵类名。
- **M2**：HashMap 心智模型。学完后能解释 put/get/resize 的主路径和常见性能坑。
- **M3**：并发容器。学完后能为读多写少、生产消费、共享 Map 选择合适容器。
- **M4**：声明式数据处理。学完后能写出可维护的 Stream，并避开并行流和 Optional 滥用。
