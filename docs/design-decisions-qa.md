---
doc_type: architecture-decision-qa-log
project: java-p7-learn-mode
created_at: 2026-11-27
status: finalized
audience: AI Coding Agents & Learner
loading_policy: lazy-load-only (do NOT auto-inject on routine node sessions; read when modifying learning system design or auditing rationale)
---

# Design Decisions & Q&A Record (AI-Optimized Specification)

> **Purpose**: Preserves the complete requirements, constraints, rejected alternatives, and architectural decisions from the initial system design session. Any future AI agent reading this file must treat `Adopted` items as binding invariants and `Rejected` items as hard anti-patterns.

---

## 0. Canonical Learner Baseline

- **Background**: 4 years of work experience maintaining legacy JDK 8 multi-module Maven projects; familiar with basic Java 8 syntax and common Spring Boot annotations, lacking deep JVM/concurrency/modern Spring/storage/distributed systems internals.
- **Target State**: Modern Senior Java Backend Engineer (**P7**).
- **Historical Failure Root Causes**:
  1. *AI writes project, learner reads* -> zero agency, illusion of competence, zero dopamine feedback.
  2. *AI generates textbook outline for self-study* -> delayed gratification, overwhelming backlog, rapid abandonment.

---

## 1. Structured Q&A & Decision Log

### [Q1] Learning Paradigm & Feedback Loop

- **User Question / Context**: How to design a Java P7 learning method with strong participation, genuine mastery, and sustained positive feedback given the failure history above?
- **Causal Diagnosis**: Passive reading and catalog memorization fail because they lack falsifiable physical feedback and active decision-making.
- **Adopted**:
  - Invert roles: AI acts as **adversary / lab builder / P8 reviewer**; learner acts as **surgeon / troubleshooter / decision-maker**.
  - Every learning unit is a **30-60 minute closed loop** anchored on observable metric reversals (red->green tests, latency/QPS jumps, deadlock/OOM reproduction & elimination) plus P8 boundary questioning.
- **Rejected**:
  - Multi-week full-stack e-commerce clone projects (feedback loop too long).
  - Passive textbook/blog reading lists.
- **Materialized In**: `AGENTS.md`, `.agents/skills/start-node/SKILL.md`.

---

### [Q2] Cognitive Profile & Resolving the "No Scratch Wheels vs. Need Participation" Dilemma

- **User Constraints (7 Explicit Requirements)**:
  1. Time budget is not a constraint; optimize purely for quality.
  2. Needs **systemic, networked global visibility** (visual knowledge map showing mastered vs. remaining scope and dependencies).
  3. Values **historical causality and rationale (Why -> How -> Trade-off)** over memorizing definitions.
  4. Prefers **minimal, elegant "Hello World"-scale demos** that point directly to root mechanisms.
  5. Has 4 years experience and grasps concepts fast; **strongly dislikes verbose analogies, fluff, and over-packaging**.
  6. Must target **modern, industry-hot tech stack** rather than legacy JDK 8 habits.
  7. **Core Tension**: Writing frameworks/wheels from scratch in the AI era has negative ROI (syntax/boilerplate friction destroys flow), yet remaining a spectator yields no mastery.
- **Adopted ("Surgical Lab" Resolution)**:
  - **AI builds 95% of the minimal 30-60 line single-file testbed** (including load harness/probes) and verifies reproduction beforehand.
  - **Learner modifies only the critical 1-5 lines** (`// TODO [SURGERY]`) following a strict 4-step protocol: `Predict -> Break -> Observe Metrics -> Surgically Fix`.
  - **Mastery verification shifts from boilerplate coding to architectural trade-off defense** under production constraints.
  - **Tech Stack Baseline**: `JDK 21 LTS` (contrasted with JDK 8 & JDK 25 where relevant), `Spring Boot 3.x / Spring 6`, `MySQL 8`, `Redis 7`, `Kafka`, `JFR / JOL / JMH / Resilience4j / OpenTelemetry`.
  - **Visual Map**: Zero-dependency interactive local HTML DAG (`map.html`) backed by `graph.json`.
- **Rejected**:
  - Building mini-Spring / mini-RPC / thread-pool wheels from scratch.
  - Everyday-life analogies (e.g., comparing thread pools to restaurant chefs) and encyclopedia-style API dumps.
- **Materialized In**: `AGENTS.md`, `map.html`, `graph.json`, `labs/pom.xml`.

---

### [Q3] Sustainability, Quality Control, Adaptive Difficulty & Model Routing

- **User Questions (4 Long-Horizon Engineering Challenges)**:
  1. How to prevent starting from zero when AI agents have no persistent memory?
  2. How to guarantee consistently high teaching quality despite high variance across models?
  3. How to dynamically scale difficulty as learner capability grows?
  4. What is the optimal strategy for choosing AI models and reasoning effort levels (recognizing that "most expensive + max thinking" is often suboptimal)?
- **Adopted**:
  1. **Memory -> External Git State Machine + Cold Start Per Node**:
     - Never reuse one giant conversation (avoids Context Rot / instruction drift).
     - Start a fresh session per node; auto-load `<2k tokens` of state: `AGENTS.md` (read-only constitution), `graph.json` (SSOT progress & learner's one-line essences), `PROFILE.md` (strict `<=50 lines` cap via LSM-style Compaction). Historical `labs/` are lazy-loaded only when cross-referenced.
  2. **Quality Floor -> Deterministic Harness**:
     - *Physical Evidence Anchoring*: every claim ties to real terminal metrics/GC logs/JOL/JFR/`EXPLAIN`.
     - *Fixed Delivery Contract*: `Why` -> `How (diagram + 3 invariants)` -> `Trade-off` -> `Surgical Lab` -> `P8 Defense`.
     - *Authoring/Teaching Decoupling*: AI must compile and run the lab itself to prove the bug/contrast reproduces before handing it over.
  3. **Dynamic Difficulty -> 3 Adaptive Valves**:
     - *Axiom Skipping*: any node marked `mastered` in `graph.json` is strictly forbidden from being re-explained; reference it directly as shared terminology.
     - *1-Minute Diagnostic Probe*: 2 targeted questions at session start to prune already-known basics.
     - *4-Tier Level Progression (`L1 Mechanism` -> `L2 Root-Cause Diagnostics` -> `L3 Trade-off Decisions` -> `L4 Chaos & Evolution`)* + `blind_spots` feedback loop (failed defense points are recorded and re-tested covertly in later related nodes).
  4. **Model & Reasoning Routing Matrix**:
     | Stage | Recommended Model Tier | Reasoning Effort | Rationale |
     | :--- | :--- | :--- | :--- |
     | Top-level design / deep theory / P8 defense | Flagship reasoning model (prefer **cross-vendor heterogeneous audit**) | `High` | High logic density; breaks single-model echo chamber |
     | `start-node` (causal brief + surgical lab authoring) | Strong coding model | `Medium` | Best accuracy/speed sweet spot; avoids over-engineering 40-line demos |
     | Lab interactive guidance / `Hint 1-3` / Q&A | Fast instruction-following model | `Low / Medium` | Preserves fast flow; prevents unsolicited essay-length spoilers |
     | `commit-node` (JSON update / profile compaction) | Lightweight fast model | `Off / Low` | Deterministic structured edits at minimal latency/cost |
- **Rejected**:
  - Single long-running chat thread as memory.
  - Defaulting to max reasoning effort on every turn (causes latency spikes, flow disruption, and spoiler essays).
- **Materialized In**: `AGENTS.md`, `PROFILE.md`, `.agents/skills/*/SKILL.md`.

---

### [Q4] System Form Factor Selection

- **User Question**: Should this system be built as a custom AI Agent, a Skill suite, a full software project, or plain `AGENTS.md`/Markdown files?
- **Adopted (Three-Layer Decoupled Architecture)**:
  - **Runtime**: Reuse mature off-the-shelf Coding Agents (zero custom agent infra).
  - **Always-On Layer**: Ultra-thin `AGENTS.md` (`<=55 lines`, plus `CLAUDE.md` redirect) containing only ironclad rules, 3-tier hint protocol, and a 3-row skill routing table.
  - **Progressive Disclosure Layer**: 3 atomic skills under `.agents/skills/` (`start-node`, `p8-defense`, `commit-node`) loaded strictly on demand to eliminate context dilution and align cleanly with model/effort switching.
  - **Data & Execution Layer**: `graph.json` + `graph.data.js` mirror (offline `file://` safe via `scripts/sync-map.ps1`), static `map.html`, and minimal single-module Maven `labs/` + profiled `docker-compose.yml`.
- **Rejected**:
  - Custom Agent framework (LangGraph/Dify/custom API loop) -> meta-work trap; inferior coding/shell ergonomics.
  - Full-stack learning web application -> zero-ROI boilerplate liability.
  - Monolithic 300+ line `AGENTS.md` -> wastes tokens and degrades instruction adherence.
- **Materialized In**: Repository root layout, `AGENTS.md`, `CLAUDE.md`, `.agents/skills/*`, `scripts/sync-map.ps1`.

---

### [Q5] Knowledge Architecture & Reference Audit (`./references/arcs/`)

- **User Inputs**:
  1. Agreed with disciplined subtraction: build a rock-solid foundation first, add extensions later.
  2. Selected **Kafka** as the primary MQ stack.
  3. Provided prior knowledge map (`./references/arcs/`, 23 Arcs / 450+ items) strictly as reference without biasing judgment.
- **Audit of Reference Map (`./references/arcs/`)**:
  - *Weaknesses avoided*: Encyclopedia bloat (450+ trivial concepts causing backlog fatigue), explicitly scoped to P6 with core P7 internals downgraded to optional L3 notes, passive "understand/explain" phrasing without lab anchors.
  - *High-value gaps absorbed into core*:
    1. OS / TCP / Container cgroup limits (`J6`)
    2. Spring Web full request pipeline & Security Filter Chain (`S3`)
    3. JMH measurement rigor / JIT pitfalls (merged into `J2`)
    4. Capacity modeling / Little's Law / SLO (`A4`) & legacy monolith zero-downtime migration / Strangler Fig (merged into `A3`).
- **Adopted (Physics-Driven DAG Curriculum)**:
  - Organized around 3 physical engineering walls: **Compute & Memory Wall** (`D1-D2`) -> **IO & State Wall** (`D3-D4`) -> **Network & Consensus Wall** (`D5-D6`).
  - **34 Core Foundation Nodes across 6 Domains**:
    - `D1` Concurrency & Hardware Causality (`C1`–`C6`, 6 nodes)
    - `D2` Modern JVM, OS Boundary & Observability (`J1`–`J6`, 6 nodes)
    - `D3` Modern Spring Boot 3 & Web Internals (`S1`–`S6`, 6 nodes)
    - `D4` Storage Engine & Cache Internals: MySQL 8 & Redis 7 (`D1`–`D6`, 6 nodes)
    - `D5` Distributed Coordination & Kafka (`M1`–`M5`, 5 nodes)
    - `D6` P7 Architecture, Capacity & Evolution (`A1`–`A5`, 5 nodes; `A5` = end-to-end 200->5000+ QPS capstone)
  - **9 Explicit Cross-Domain Causal Edges** connecting low-level mechanisms to architecture outcomes (e.g., `J3 GC STW -> M1 Distributed Split-Brain`, `D4 InnoDB WAL -> M3 Kafka Sequential Log`, `C5 ThreadLocal -> S4 Spring Tx & A2 OTel Trace`).
  - **5 Optional DLC Packs (Locked until foundation complete)**: `EXP1` Microservices Governance, `EXP2` Search & CDC, `EXP3` NIO/Netty Internals, `EXP4` AI Backend (Spring AI/RAG/MCP), `EXP5` P7 System Design Playbooks.
- **Rejected**:
  - Outdated interview trivia (JDK 7 HashMap cycle, CMS, Spring XML, legacy Netflix Cloud).
  - Mixing microservices governance, ES, Netty, and AI engineering into the foundational pass.
- **Materialized In**: `graph.json`, `graph.data.js`, `map.html`.

---

### [Q6] Bootstrap & Repository Initialization

- **User Directive**: Skip local environment probing; materialize the entire workspace skeleton directly, initialize Git repository, and configure remote `https://github.com/zhangly29/learn-mode.git`.
- **Executed State**:
  - Verified `graph.json` integrity (`34` core + `5` DLC, `9` cross-edges, `0` invalid refs, acyclic topological count `39/39`).
  - Initialized `main` branch with initial commit `e37fec0` (`chore: bootstrap Java P7 surgical learning workspace`) and set `origin` to `https://github.com/zhangly29/learn-mode.git` (not auto-pushed).

---

## 2. Quick-Reference System Invariants (For Future Agents)

| Invariant ID | Hard Rule | Enforced By |
| :--- | :--- | :--- |
| `INV-01` | Always read `PROFILE.md` + `graph.json` at session cold start; never re-teach `mastered` nodes. | `AGENTS.md` |
| `INV-02` | Never ask learner to write boilerplate or scratch wheels; learner edits only 1-5 surgical lines. | `AGENTS.md`, `start-node` |
| `INV-03` | AI must run & verify bug/contrast reproduction before presenting a lab. | `start-node` |
| `INV-04` | Never give spoiler fixes unprompted; obey `Hint 1 -> Hint 2 -> Hint 3` escalation strictly. | `AGENTS.md` |
| `INV-05` | Keep `PROFILE.md <= 50 lines` via compaction; always run `scripts/sync-map.ps1` after editing `graph.json`. | `commit-node` |
| `INV-06` | One node per fresh session; route model & reasoning level per stage (`Medium` / `Low` / `High` / `Off`). | `AGENTS.md`, all 3 Skills |


---

## 3. v2.0 Recalibration & Superseding Decisions (2026-11-28)

### Field Failure Findings (After 2 Live Dry Runs on `C1`)
1. **Cold-start ambush quiz**: `start-node` Step 2 forced 2 hard boundary questions before any teaching even though `PROFILE.md` recorded `L1` (no concurrency/JVM depth yet).
2. **Unreadable code-golfed labs**: Enforcing a literal `30-60 lines single-file` limit caused the agent to merge multiple experiments (`visibility` + `falseSharing`) into one compressed class with zero comments, zero blank lines, and multi-statement single lines (observed in leftover `C1Lab.class`), plus Windows GBK string literal issues.
3. **Robotic slogan dumps without pedagogy or story**: `<= 5 lines` / `<= 120 chars` caps suppressed genuine technical background, necessity, and step-by-step teaching flow, turning the mentor into a cold definition machine.
4. **IDE mismatch**: The learner writes, debugs, and runs code inside **IntelliJ IDEA**, not raw `javac` CLI invocations.

### Adopted v2.0 Superseding Rules (Applied to `AGENTS.md`, `PROFILE.md`, `README.md`, `labs/README.md`, and all 3 Skills)
- **Human Mentor Persona**: Replace "adversary examiner" tone and arbitrary word/line caps with a warm, logical senior-architect teacher who explains **full historical background, necessity, causality, and trade-offs** (still rejecting cheesy analogies and encyclopedia API dumps).
- **No Cold Ambush Quizzes**: Start nodes with a clear **micro-unit roadmap** anchored in familiar JDK 8 patterns and proceed straight into Unit 1.
- **Micro-Unit Spiral + Synthesis (`Approach 1 + 2` Hybrid)**: Split nodes into 2-4 atomic units. Complete **each unit one at a time** (full causal story -> learner confirms/questions -> standalone IDEA-friendly Demo with 1-3 surgical lines / breakpoint observation). Follow with **intra-node synthesis** after all units, and **cross-node synthesis** across related nodes/domains.
- **IDEA-First Lab Standard**: Drop the 30-60 line cap. Require **one unit per standalone runnable class** under standard Maven `labs/src/main/java/com/learn/<node>/`, clean formatting, blank lines, rich Chinese comments (intent + debugger breakpoint hints), UTF-8 safety, and **always-green `mvn compile` across the whole module**.
- **Calibrated Whiteboard Defense**: Keep `p8-defense` rigor and one-line essence, reframed as a collaborative whiteboard synthesis calibrated strictly to `L1~L4` level.
- **Explicit Gemini Routing & Context Hygiene**: Locked concrete Gemini model tiers (`Gemini 4 Hydrogen / Carbon / Neon / Flash`) and thinking levels into `AGENTS.md` with a strict ban on downgrading teaching/lab subagents to `flash`/`flash_lite`; removed superseded `docs/references/arcs/` (already absorbed into `graph.json`) while retaining `design-decisions-qa.*.md` as lazy-only ADR records excluded from routine sessions.
- **Obsidian Dual-Note Archiving**: Added `notes/` vault directory and `scripts/export-chat.ps1` so `commit-node` generates both a structured Obsidian summary note (`<ID>-<title>.md`) and a cleaned full Q&A chat transcript (`<ID>-<title>-chat.md`) with YAML frontmatter, callouts, and `[[wikilinks]]`, while isolating `notes/` from routine new-node sessions to avoid context pollution.


---

## 4. v3.0 Unit-Centric & Anti-Template Architecture (2026-11-28)

### Live Dry-Run Findings (`C1-teaching-record-20261128.md`)
1. **Wall-of-text monologue**: Even after removing char limits, `start-node` dumped the entire unit explanation, diagram, and lab prompt in Turn 1 before the learner could respond.
2. **Coarse session boundary**: Without sub-unit tracking in `graph.json`, finishing Unit 1 could not trigger `commit-node`, forcing the AI straight into Unit 2 and stretching sessions into exhausting 30+ minute marathons.
3. **Template fatigue risk**: Replacing long essays with rigid turn-count scripts ("3-4 turns, 1 step + 1 diagram + 1 question") merely creates short-essay monotony across units of vastly different density and difficulty.
4. **Shallow lab homework**: Asking the learner to paste deterministic console output back to the AI wastes time on copy-paste busywork instead of stimulating debugging, source inspection, and causal reasoning.
5. **Under-powered visuals & map**: Static ASCII was insufficient for dynamic hardware/concurrency/MVCC/GC state machines, and `map.html` lacked granular unit visibility for targeted review.

### Adopted v3.0 Architecture
- **Two-Tier Knowledge Graph (`graph.json` + `map.html`)**: Split all 34 core nodes by true conceptual density (2-5 units per node, **111 granular atomic units** total—e.g. `C3` AQS & Modern Locks = 5 units; `C2/J3/J6/S4/D1/D3/D5/M1/M3` = 4 units; `S5/A2` = 2 units) rather than lazy uniform 3-unit padding, plus per-node `synthesis` checkpoints. Upgraded `map.html` to visualize unit completion pips, unit-level commands, interactive visualizers, IDEA lab paths, and Obsidian note links.
- **One Atomic Unit Per Session**: Sessions focus strictly on **1 unit (~10-15 min)** and end immediately with `commit-node` (`结算 C1.1`), generating `notes/<NodeId>/<UnitId>-...md` + `-chat.md` via upgraded `scripts/export-chat.ps1`. Multi-unit integration happens separately via `贯通 <NodeId>` (`p8-defense`).
- **Principle-Driven Pedagogy (Zero Scripted Turn Counts)**: `AGENTS.md` and `start-node` ban both one-shot monologues and fixed turn/word templates. Mentors select the best mode per unit (`surprise`, `visual`, `evolution`, `benchmark`), pause to listen and adapt, and never ask learners to copy-paste predictable terminal outputs.
- **Uncompromised Interactive Visualizers (`visuals/`)**: When dynamic internals are hard to picture from text alone, mentors build standalone interactive HTML visualizers under `visuals/<node>/` and link them directly in `graph.json`, `map.html`, and Obsidian notes alongside Mermaid diagrams.


---

## 5. v3.2 External Cross-Review Synthesis & Precision Fixes (2026-11-28)

### Audited Inputs (`docs/review/claude_review_v3.md` & `codex_review_v3.md` retained)
1. **Namespace Collision Fixed**: Renamed domain codes from `D1..D6` to `DOM1..DOM6` so storage nodes `D1..D6` remain unambiguous across routing commands and notes.
2. **Technical Accuracy Fixes**:
   - `D3.4`: Clarified InnoDB never escalates row locks to table locks; unindexed updates lock scanned records and gaps along the clustered index path (contrasting RR vs RC).
   - `A4.1`: Clarified `L = λW` yields steady-state *mean* concurrency; pool upper bounds must combine `A4.1` with `A4.2` load-test knee and DB saturation.
   - `C6.2`: Clarified carrier pinning stalls only when blocking occurs inside `synchronized` monitors exhausting carrier threads, contrasted against JDK 24/25 JEP 491.
3. **Closed Dangling Cross-References & Practical Gaps (119 Total Units)**:
   - `D4.4` / `D4.5`: MySQL Binlog replication lag mechanics + PITR / RPO / RTO disaster recovery.
   - `D5.1`: Designated canonical home for `epoll`; split `D5.4` (eviction) vs `D5.5` (persistence); added `D5.6` (Redis async replication, Sentinel split-brain, Cluster slots).
   - `J6.3`: Container CPU quotas, CFS throttling spikes, and `ActiveProcessorCount` pitfalls.
   - `M3.4`: Offset vs DB transaction commit window, poison-pill DLQ, and Kafka 4.x KIP-848; `S3.2` added object-level authorization (IDOR); `A3.3` added legacy JDK 8 multi-module upgrade + regression proof.
4. **Unit Re-Balancing & Modern Syntax Policy**:
   - Split overloaded `C1.3` (`C1.3` Reordering/DCL + `C1.4` JMM/HB), `A2.2` (`A2.2` OTel propagation + `A2.3` sampling), and `D6.3` (`D6.3` SingleFlight + `D6.4` multi-level cache/Binlog stale window); folded biased-locking deprecation into `C3.1`.
   - **Explicit ADR Decision**: Modern Java syntax (`record`, `sealed`, pattern matching, text blocks) is intentionally omitted as standalone nodes and woven naturally into lab demos.
   - Updated stack baseline (`Spring Boot 3.x / 4.x`, `Kafka 4.x`, `MySQL 8.4 LTS`, `Redis 7 / 8`), added 4 high-value `crossEdges`, and aligned `A5` around end-to-end bottleneck proof + business correctness validation.
