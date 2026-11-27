# Surgical Labs 实验台约定

1. **目录映射**：每个节点严格对应一个独立包，例如 `C1` → `src/main/java/com/learn/c1/`。
2. **极简原则**：每个核心实验类控制在 30~60 行，清晰标出 `// TODO [SURGERY]` 手术区（仅 1~5 行）。
3. **中间件按需拉起**：域 1~3 绝大部分实验纯 JDK 21 零外部依赖直接运行；进入域 4/5 时按 profile 拉起对应 Docker 容器：
   - MySQL 8：`docker compose --profile mysql up -d`
   - Redis 7：`docker compose --profile redis up -d`
   - Kafka（KRaft 无 ZooKeeper）：`docker compose --profile kafka up -d`
