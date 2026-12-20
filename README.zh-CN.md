# JSP-000530 · Erdős 654 的两个定点距离问题

[23 页完整英文证明](paper/main.pdf) · [证明对照表](paper/ProofMap.md) · [署名与来源](NOTICE.md) · [Lean 合并定理](lean/Solution.lean#L94) · [复核步骤 / Verification](lean/README.md) · [公理输出](lean/axioms.txt)

**[现行题页](https://www.erdosproblems.com/654)的两个问题分别答否、是。** 设平面上有 n 个互异点，任意圆至多含三个点，允许任意共线。中心 x 必须在点集 P 内。D(x) 数从 x 到其余点的不同正距离，f(n) 是所有合格 P 的最大 D(x) 的最小值。对充分大 n 有

$$
(1/3+c)n < f(n) \le \lceil 3n/4\rceil-1
$$

其中 c 是与 n 和 P 无关的正实数。下界非有效，最优系数仍未确定。上界对每个正整数 n 都成立。

## 证据与贡献

- **接近 n 的猜想。** [Feng 等，Remark 3.1 和 Theorem 3](https://arxiv.org/pdf/2601.22401v3) 报告 Aletheia 的反例。两轴上各放 m 对互为相反数的坐标，分别取 2 和 3 的幂，指数从 10 到 m+9。一个圆若在两轴各截两点，两对有符号坐标的乘积必须相等，故四点共圆不可能。任何中心在本轴上至多看见 2m−1 种距离，另一轴至多 m 种。n=4m 时共至多 3m−1，取 ε=1/4 已足以否定第一问。这一上界本身允许三分之一以上的固定增益。
- **突破三分之一。** Solved Conjectures 项目在 [2026-11-27 的 #968](https://github.com/1337isnot1337/solved-conjectures/pull/968) 公布任意共线情形的证明，署名依据见[项目说明](https://github.com/1337isnot1337/solved-conjectures/tree/3456562bf6997ea7fb9ecf439e1670c872ece665/results/erdos-general-position-pinned-distances)。该项目将这一证明归于 WadeDavis 研究会话与 Codex。[2026-12-02 的 #1249](https://github.com/1337isnot1337/solved-conjectures/pull/1249) 给出了 [Lean 证明](https://github.com/1337isnot1337/solved-conjectures/blob/3456562bf6997ea7fb9ecf439e1670c872ece665/lean/Conjectures/ErdosPinnedDistanceTheorem.lean)。给定题设，有绝对 η>0 和 N，使 n≥N 时总和严格超过 (1/3+η)n²。故上游已经解决第二问。项目内部复核和 Lean 核验均不等于期刊审稿或奖方裁定。
- **本仓库。** [Axes.lean](lean/Axes.lean) 用奇偶坐标对所有 n 形式化严格上界。横纵轴分别取 ⌈n/2⌉ 和 ⌊n/2⌋ 个点，每轴只需要该数量一半向上取整种绝对值。先例 [#348](https://github.com/TheJustinSunPrize/awards/pull/348) 已对 4m 使用奇偶坐标。[Solution.lean](lean/Solution.lean) 从上游结果证明正比例好中心和二次缺陷，再给出两个量词同时成立的合取。本地代码由 Xiru An（dawncx0825）使用 OpenAI Codex 编写，未把上游证明计作本仓库贡献。没有数学首解、单问 Lean 首证或独立外审声明。
- **有限估计。** [论文第 4 节](paper/main.pdf#page=3) 给出 Δ≥B−H。它独立于总和定理，仅作数学证明与整数验证，未作 Lean 形式化。

## 为什么共线不会在推导中被遗漏

记 tᵢ 为各中心大小为 i 的正半径组总数。按指定顶点数等腰三角形，T=Σa(L)b(L)=t₂+3t₃，Δ=n(n−1)−T=t₁+t₂。逐点有 3D(x)=n−1+2t₁(x)+t₂(x)。若一列点集最大值只有 n/3+o(n)，其逐点误差对所有中心一致。上游实际排除了更弱的平均值反设。

上游以局部关联界、最远点抽样、投影秩和有限次缩放递降排除近极值序列，详见[证明及三个附录](https://github.com/1337isnot1337/solved-conjectures/blob/3456562bf6997ea7fb9ecf439e1670c872ece665/results/erdos-general-position-pinned-distances/ARBITRARY-COLLINEARITIES.md)。一旦得到平均值界，2Δ≥2t₁+t₂>3ηn²+n。设 g 个中心超过 (1/3+η/2)n，则总和至多 (1/3+η/2)n²+gn，故 g>(η/2)n。这两步都由 Lean 的 JSP530.density 检查。

B 是每个方向的无序点对数比垂直方向多出的正部之和，H 是无序共线三元组数。每条中垂线最多配对 min(b,max(a−1,0)) 条底边和不同的中心对。反射迫使同一中垂线的底边共线。固定承载线上的最外端点对后，对称的内点对互不相交，可把重复底边的代价压到每条 m 点线至多 C(m−1,3)。中心对的代价至多 C(m−1,2)，两项相加正好是 C(m,3)。故 H=o(n²) 时保留方向估计。若 H 很大，该式可以失效为无信息的下界。线上最外端点至少给出 m−1 种距离。

## 版本和优先权

[1987 年原文第 168 页](https://www.renyi.hu/~p_erdos/1987-27.pdf#page=2) 的 (3) 与 (4) 先要求一般位置，随后提出只禁四点共圆、再放宽到只限制点集内圆心的两个版本。(5) 询问总和。上游定理涵盖一般位置的 (3)、只禁四点共圆的 (3) 和相应总和。原来的 (1+c)n/3 与现行常数相差因子 3。一般位置的 (4)、只限制点集内圆心至多三邻点的版本、一般位置加每个中心每个半径至多两邻点的近 n 版本都未在这里解决。[1988 年第 35 页 (6)](https://www.renyi.hu/~p_erdos/1988-32.pdf#page=4) 另问能否严格突破二分之一。

[1990 年 Erdős–Pach 第 267 页](https://doi.org/10.1007/BF02122780) 和 1997 年 Erdős 第 530 页的归属依据[题页](https://www.erdosproblems.com/654)、[论坛](https://www.erdosproblems.com/forum/thread/654)及 Feng 等的说明，未取得两页原始扫描。本文以现行两问及 [Formal Conjectures 的 parts.i、parts.ii](https://github.com/google-deepmind/formal-conjectures/blob/ecc6eb8fff91580c0a16ad135adae1d1323b2c35/FormalConjectures/ErdosProblems/654.lean) 为目标，不引入该文件的占位证明。

[旧研究](https://github.com/ketianzhang1-lang/jsp-000301-lean/blob/0cedcd9996abd02eb8b64393d4b879cbf8c6eceb/projects/jsp-000530/research/PROGRESS.md) 给出缺陷归约，证明保留同一对等距关系的三个中心必共线，且特定二次弯曲会破坏等距并产生共圆。[#5516](https://github.com/TheJustinSunPrize/awards/pull/5516) 的范围更正仅涉及第一问。另见 [#2364](https://github.com/TheJustinSunPrize/awards/pull/2364) 和 [#3173](https://github.com/TheJustinSunPrize/awards/pull/3173)。[奖方目录快照](https://github.com/TheJustinSunPrize/awards/blob/f6ef7124a8569d2549c2614c6cf64e8da9b32d5e/problems/catalog-0501-0600.md#JSP-000530) 仍标 Open / Lean No。目录状态与可验证的证明、优先权以及获奖资格分别判断。

## 复核

在仓库根执行 `python3 -B checks/check530.py`，对照 [results.txt](checks/results.txt)。脚本按整数行列式排除真共圆，保留四点共线，枚举 4×3 与 4×4 格中所有至少三点的子集，另测 n=1 至 128 的奇偶构造和退化例。有限验证不承担渐近证明。英文稿可在 paper 目录运行 `tectonic --keep-logs main.tex`。Lean 依赖、完整命令和署名见 [verification](lean/README.md)。

## 第 2 版同仓复核

正文第 1–5 页给出本项目两问的证明和 Lean 说明，第 6–22 页按原署名收录 Solved Conjectures 的完整下界证明和三个附录，第 23 页为许可。原始 Markdown 和 150 个 Lean 依赖模块已随仓库提供。进入 lean/ 后依次执行 `lake exe cache get` 和 `./verify.sh`，即可复核本地源码完整性、构建、两问的类型、公理依赖和内核重放。[结果记录](logs/README.md) 区分各项检查。
