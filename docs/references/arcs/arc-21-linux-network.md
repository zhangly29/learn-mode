# Arc 21: Linux 与网络基本功

**核心问题**：Java 服务运行在 Linux 和网络之上，为什么只会看 Java 栈还不够？

**P6 定位**：能用常见 Linux/网络工具定位连接、端口、CPU、IO、DNS、TCP 状态和部署环境问题。

---

## Concept Pool

**M1 — Linux 排查基础**
- process observation：用 `top/htop/ps` 判断进程和线程资源占用。`[M1][P6-core]`
- file and permission：理解文件权限、目录权限和部署失败的关系。`[M1][P6-medium]`
- text processing：用 `grep/awk/sed` 快速筛日志。`[M1][P6-medium]`
- lsof：定位端口、文件句柄和 deleted file 占用。`[M1][P6-heavy]`
- strace awareness：知道系统调用跟踪能定位什么问题。`[M1][P6-medium]`

**M2 — 系统资源**
- CPU load：区分 CPU 使用率和 load average。`[M2][P6-core]`
- memory pressure：理解 free、page cache、swap 的基本判断。`[M2][P6-medium]`
- disk IO：用 `iostat` 判断磁盘瓶颈。`[M2][P6-medium]`
- network IO：用 `ss/netstat` 观察连接状态。`[M2][P6-core]`
- pidstat/vmstat：知道如何按进程观察 CPU、IO 和上下文切换。`[M2][P6-medium]`

**M3 — TCP/IP 与 HTTP**
- TCP handshake：理解三次握手和连接建立失败。`[M3][P6-core]`
- TCP close states：解释 TIME_WAIT、CLOSE_WAIT 和连接泄漏。`[M3][P6-heavy]`
- TCP flow/congestion control：知道滑动窗口和拥塞控制为什么影响吞吐。`[M3][P6-medium]`
- DNS：理解域名解析失败、缓存和 TTL 的影响。`[M3][P6-medium]`
- HTTP/TLS flow：理解 HTTPS 握手、证书和连接复用的主线。`[M3][P6-heavy]`

**M4 — 入口与负载均衡**
- Nginx reverse proxy：理解反向代理、静态资源和 upstream。`[M4][P6-core]`
- L4 vs L7 load balancing：解释四层和七层负载均衡的边界。`[M4][P6-medium]`
- CDN：理解静态内容为什么前置到边缘节点。`[M4][P6-light]`
- tcpdump：知道如何抓包验证网络假设。`[M4][P6-medium]`
- connection exhaustion：解释连接数耗尽如何拖垮 Java 服务。`[M4][P6-heavy]`

## Milestones

- **M1**：Linux 操作。学完后能在服务器上定位进程、日志、权限和端口问题。
- **M2**：资源判断。学完后能区分 CPU、内存、磁盘、网络瓶颈。
- **M3**：网络主线。学完后能解释 TCP/HTTP/TLS 的常见生产问题。
- **M4**：入口排查。学完后能理解 Nginx、负载均衡、CDN 和抓包的基本用途。
