# Arc 4: IO 的演进

**核心问题**：为什么 Java IO 从简单的 stream 走到 NIO、Selector、Netty？

**P6 定位**：能解释阻塞 IO 的线程成本、NIO 的缓冲区模型、Selector 多路复用和 Netty 抽象。epoll 细节作为 L3 Note。

---

## Concept Pool

**M1 — 传统 IO**
- byte stream vs character stream：理解字节和字符为什么不能混为一谈。`[M1][P6-medium]`
- decorator pattern in IO：解释 `BufferedInputStream` 这类包装为什么层层叠加。`[M1][P6-medium]`
- try-with-resources：理解资源释放为什么必须结构化。`[M1][P6-core]`
- buffering：解释缓冲区如何减少系统调用次数。`[M1][P6-medium]`

**M2 — BIO 到 NIO**
- BIO thread-per-connection：理解每连接一线程在高并发下为什么崩。`[M2][P6-core]`
- Buffer state machine：掌握 `position/limit/capacity` 和 `flip/clear/compact`。`[M2][P6-heavy]`
- Channel：理解双向通道为什么替代传统单向 stream 抽象。`[M2][P6-medium]`
- FileChannel transferTo：理解 zero-copy 解决了哪些用户态复制成本。`[M2][P6-heavy]`
- mmap：知道内存映射文件适合什么场景和风险。`[M2][P6-medium]`

**M3 — 多路复用**
- Selector：理解一个线程如何管理多个连接的 readiness 事件。`[M3][P6-core]`
- select/poll/epoll：理解演进方向，内核细节作为 L3 Note。`[M3][P6-medium]`
- Reactor pattern：理解 accept/read/write 事件如何被分发给 handler。`[M3][P6-heavy]`
- backpressure：解释写不出去时为什么不能无限堆内存。`[M3][P6-heavy]`

**M4 — Netty**
- EventLoopGroup：理解线程模型和 Channel 绑定关系。`[M4][P6-core]`
- ChannelPipeline：理解请求为什么经过一串 handler。`[M4][P6-medium]`
- ByteBuf：解释它相对 ByteBuffer 的读写指针、池化和引用计数优势。`[M4][P6-heavy]`
- codec：理解拆包、粘包和编解码为什么是网络框架核心。`[M4][P6-heavy]`
- Netty thread model：解释 boss/worker 分工和业务线程隔离。`[M4][P6-heavy]`

## Milestones

- **M1**：传统 IO 基础。学完后能解释 stream、buffer 和资源释放的基本取舍。
- **M2**：NIO 心智模型。学完后能正确使用 Buffer/Channel，并解释 zero-copy 的价值。
- **M3**：事件驱动网络。学完后能解释 Selector 和 Reactor 如何替代线程堆叠。
- **M4**：Netty 抽象。学完后能追踪一次请求穿过 EventLoop、Pipeline、ByteBuf 和 Handler。
