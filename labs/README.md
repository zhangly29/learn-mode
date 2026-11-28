# Surgical Labs 实验台约定（IntelliJ IDEA 指南）

## 1. 在 IntelliJ IDEA 中打开项目
- **推荐做法**：直接在 IDEA 中 `File -> Open` 选择本目录下的 [pom.xml](./pom.xml)（以 Maven Project 打开）；如果你打开的是仓库根目录 `F:\ai\learn-mode`，请在 IDEA 右侧或右键 `labs/pom.xml` 点击 **Add as Maven Project**。
- **Project SDK**：设置为 **JDK 21**（与 `pom.xml` 的 `<java.version>21</java.version>` 保持一致）。
- **控制台编码**：本工程统一使用 `UTF-8`；若 Windows 终端跑 Java 时中文乱码，优先直接在 IDEA 中点绿色 `▶` 运行，或加 `-Dfile.encoding=UTF-8`。

## 2. 实验代码组织与可读性规范
1. **包与命名映射**：每个节点对应独立包（如 `C1` → `src/main/java/com/learn/c1/`）；**一个最小知识单元对应一个独立类**（如 `Unit1VisibilityDemo.java`、`Unit2FalseSharingDemo.java`），均自带 `public static void main(String[] args)`，可在 IDEA 中一键点击绿色 `▶` **Run / Debug**。
2. **可读性优先（不压行数）**：保持正常缩进、逻辑分段空行、清晰中文注释（讲明每段背景意图、建议断点位置、以及 `// TODO [手术区]` 仅 1~3 行的核心改动）。
3. **全模块绿灯铁律**：所有实验类必须时刻保持可编译，绝不留存故意制造编译报错的代码，确保 IDEA 里任意一个节点的运行调试不受其他文件影响。
4. **JVM 参数说明**：如实验需要特定参数（如 `-XX:+UseZGC -XX:+ZGenerational`、`-XX:-DoEscapeAnalysis`），类注释顶部会给出可直接粘贴进 IDEA `Run/Debug Configurations -> VM options` 的完整参数串。

## 3. 中间件按需拉起（域 4 / 域 5 使用）
域 1~3 绝大部分实验纯 JDK 21 零外部依赖直接运行；进入数据库/缓存/Kafka 节点时再按 profile 拉起对应 Docker 容器：
- MySQL 8：`docker compose --profile mysql up -d`
- Redis 7：`docker compose --profile redis up -d`
- Kafka（KRaft 无 ZooKeeper）：`docker compose --profile kafka up -d`
