# 文献调研报告：A005809 / TheoremDB P11704 与 Wolstenholme 型同余

- 执行：`th-lit`（子任务；父 agent：`lead`）
- 时间：2027-01-01（Asia/Shanghai）
- 任务：调研 A005809、TheoremDB P11704、Wolstenholme/Babbage/Jacobsthal 型同余、\(\binom{np}{p}\bmod p^3\)、组合数模 \(n^3\) 的已知定理、反例/上界与公开状态。
- 方法：OEIS 内部页与历史、TheoremDB 页面与 JSON API、Left to Solve 公开页及公开 Lean reductions/notes、arXiv/Crossref 书目核对、原始论文核对（Sondow、Hussein、Meštrović 综述）；另做少量精确整数/模运算复核（脚本见 §10）。
- 边界：**未调用 ProofMesh API**；未修改 `th-lit/` 之外的任何文件；未重复主项目的数值扫描。

**标记约定**（全文严格区分）：

- **[已证-文献]**：有正式发表出处、且本报告核对过陈述的定理；
- **[已证-本报告推导]**：由已证定理或本报告给出的初等论证推出；
- **[有限数值]**：有限范围精确计算或公开声称的数值搜索，不构成证明；
- **[未评审]**：公开社区/预印本/个人笔记，未经同行评审，只能当线索；
- **[猜想/open]**：公开陈述为猜想或公开问题。

---

## 0. 结论摘要（先看这里）

1. **目标命题**：对整数 \(n>1\)，
   \[
   n^3\mid \binom{3n}{n}-3\quad\Longleftrightarrow\quad n\text{ 是奇素数}.
   \tag{P}
   \]
   这是 OEIS **A005809** 中 Gary Detlefs（2013-03-23）标注的猜想（[A005809](https://oeis.org/A005809)）；TheoremDB 将其编为 **[P11704](https://theoremdb.org/statements/P11704/)**，标题 *A cubic-modulus primality criterion from binomial(3n,n)*，`page_kind: conjecture`。
2. **公开状态（快照 2027-01-01）**：TheoremDB P11704 为 **Open**，resolution state `open`（"No complete answer has passed resolution review."），proofs / counterexamples / computations / traces / reviews 计数均为 0，Lean state `none`；仅 1 条 `reported` 的 OEIS 来源记录。Left to Solve 页面为 **Open problem: find a proof**，`No verified solution yet`，列出 R1/R2/R3 三个公开 reduction；R1.H1（素数方向，本质是已知定理）社区已合并，其余核心假设 open。**未发现任何已发表论文专门研究 (P) 的 converse**；也未发现任何合数反例。
3. **素数方向已严格证明**：\(p\ge 5\) 时由 Glaisher 同余（Meštrović 综述 eq (15)/(35)：\(\binom{np}{p}\equiv n\pmod{p^3}\)）取 \(n=3\) 得 \(\binom{3p}{p}\equiv 3\pmod{p^3}\)；\(p=3\) 直接验证 \(\binom 93=84=3+3^4\)。故 (P) 的 "\(\Leftarrow\)" 方向是已知定理；OEIS 评论（Peter Bala, 2014-12-28）明确说这是 Wolstenholme 定理的已知推广，未解的是 converse。
4. **可直接引用的核心工具**：Babbage (1819, 模 \(p^2\))、Wolstenholme (1862, 模 \(p^3\))、Glaisher (1900, 模 \(p^4\))、Ljunggren (1952, \(\binom{np}{mp}\equiv\binom nm\bmod p^3\))、Jacobsthal (1952, 模 \(p^{3+v_p(nm(n-m))}\))、Kazandzidis (1968/69)、Zhao (2008, 模 \(p^5\))、Helou–Terjanian (2008, 模 \(p^4,p^5,p^6\))、Granville (1997, 组合数模素数幂的通用理论)。**所有这些高精度同余都要求 \(p\ge5\)**；\(p=2,3\) 与 \(n\) 含多个素因子时需另作处理。
5. **素数幂分支（本报告整理并补充严格论证）**：
   - 对 \(p\ge5\)，由 Jacobsthal/Meštrović eq (39)（取 \(n=3,m=1\)）得
     \[
     \binom{3p^k}{p^k}\equiv \binom{3p}{p}\pmod{p^6}\qquad(k\ge2).
     \tag{PP}
     \]
     因此：**存在** \(k\ge2\) 使 \(n=p^k\) 是 (P) 的反例，**当且仅当** \(\binom{3p}{p}\equiv3\pmod{p^6}\)；且此时 \(p^2\) 已经是反例（\(k=2\) 时这是充要条件；\(k\ge3\) 时该同余只给出必要条件，不自动保证 \(p^k\) 通过）。这恰好是 Left to Solve R2 的假设 H1（"\(\forall p\ge5,\ \binom{3p}{p}\not\equiv3\bmod p^6\)"）。R2 的公开 Lean 定理 `primePower_criterion` 进一步断言 H1 与"所有真素数幂均不满足"等价；本报告对此给出独立的初等/标准论证（§5）。
   - 由 Glaisher 展开，\(\binom{3p}{p}\equiv3\pmod{p^4}\iff p\) 是 **Wolstenholme 素数**（\(p\mid\mathrm{num}(B_{p-3})\)）。已知仅两个：\(16843\)、\(2124679\)；Booker–Hathi–Mossinghoff–Trudgian (2022) 证明 \(10^{11}\) 以下没有更多。
   - **本报告用精确整数 `math.comb` 复核**：对这两个素数均有
     \[
     v_p\!\left(\binom{3p}{p}-3\right)=4,\qquad
     \frac{\binom{3p}{p}-3}{p^4}\equiv
     \begin{cases}13064 &(p=16843),\\ 1871292 &(p=2124679)\end{cases}\pmod p,
     \]
     即它们通过模 \(p^4\)、但不通过模 \(p^5\)，更不通过模 \(p^6\)。结合上述已发表搜索，**对所有 \(5\le p<10^{11}\) 素数，R2.H1 成立**；从而 \(p<10^{11}\) 时真素数幂 \(p^k\;(k\ge2)\) 全部不是反例。
   - \(p=2,3\) 的素数幂本报告给出完整初等证明：对一切 \(k\ge1\)，
     \[
     v_2\!\left(\binom{3\cdot2^k}{2^k}-3\right)=2,\qquad
     v_3\!\left(\binom{3\cdot3^k}{3^k}-3\right)=4.
     \]
     故 \(2^k\) 全部失败；\(3^k\) 仅 \(k=1\)（即 \(n=3\)）通过，\(k\ge2\)（\(9,27,\dots\)）全部失败。这也可与 R2 中 `primePowerSquare` 对 \(p=2,3\) 的形式化分支互相印证。
6. **混合合数（至少两个不同素因子）仍未被无条件解决**。Left to Solve R1（按 Kummer 进位分类奇偶）、R2.H2 与 R3.H2（"混合输入必有较小 index 的失败见证"）都是把混合情形归约到更小 index 的局部同余测试；这些 H2 假设均未在公开文档中被证明。R3 文件中另有两条**已形式化的引理**：`multiples_of_three`（若 \(3\mid n\) 且命中则 \(n=3\)，即 \(3\mid n\) 分支完全解决）与 `no_carries`（混合命中且 \(3\nmid n\) 时每个 \(p\mid n\) 的进位计数为 0），把混合情形进一步压缩到 \(3\nmid n\) 且无进位的情形。R2.H1 与 R3.H1 是**素数幂**假设，不是混合合数假设。**没有已发表定理直接推出 (P) 的 converse**，也没有公开的无穷族反例或上界。
7. **"无合数反例"的数值信息**：Left to Solve 社区笔记声称筛法验证到 \(10^9\) 无反例（未评审、无独立复现，不能当定理）；本报告未复核该范围。注意：Booker et al. 的 \(10^{11}\) 界是 **Wolstenholme 素数的搜索界**（素数 \(p\) 满足 \(p^4\mid\binom{2p-1}{p-1}-1\)），**不是** (P) 的合数反例上界；两者不可混淆。
8. **类比问题的关键校准**：
   - **Babbage 单同余的 converse 在模 \(n^2\) 层为假**：两个合数 \(16843^2=283686649\)、\(2124679^2=4514260853041\) 满足 \(\binom{2n-1}{n-1}\equiv1\pmod{n^2}\)（Sondow 2018；它们是 Wolstenholme 素数的平方）。这说明"单个 Babbage 同余是素性判据"不成立；但模 \(n^3\) 的 **Wolstenholme 逆命题（Jones 猜想）仍 open**，且这两个合数不通过模 \(n^3\)（本报告直接计算 \(v_p(w_p-1)=4\)，配合 \(w_{p^2}\equiv w_p\bmod p^6\)）。
   - Wolstenholme/Jones 逆命题：\(n\ge5\) prime \(\Leftrightarrow \binom{2n-1}{n-1}\equiv1\pmod{n^3}\)，open；偶数 \(n\) 已由 Trevisan–Weber (2001) 排除；Helou–Terjanian (2008)、Hussein (2018) 等证明了许多无穷合数族满足"不合"结论；Broughan–Luca–Shparlinski (2010) 证明只模 \(n\) 的合数解密度为 0。Babbage/Wolstenholme 逆命题的结构与 (P) 高度平行，是最重要的类比例证。
9. **类似 OEIS 猜想族**：A005810（\(\binom{4n}{n}\equiv4\bmod n^3\iff n\) prime）、A224274（\(\binom{4n}{n}/4\equiv1\bmod n^3\iff n\) odd prime）均为同一 Detlefs/Bala 型猜想且 open；A391105（\(\binom{4n}{n}-\binom{3n}{n}\equiv1\bmod n^3\iff n\) odd prime）目前只是"appears，tested to 500000"的 OEIS 观察；A352275 记录 \(\binom{3n}{n}\) 的 Jacobsthal 超同余已知而同类序列仅猜想。**这批猜想共享"素数方向已知、合数 converse 未解"的格局，没有一篇文献解决其中任一 cubic converse**（截至检索日）。
10. **文献检索结论**：截至 2027-01-01，OEIS、TheoremDB、Left to Solve、arXiv、Crossref 及一般网页检索均未发现专门研究 (P) converse 的已发表论文、预印本（同行评审或 arXiv）或已接受的 Lean 根证明。公开活动集中在 OEIS 评论、TheoremDB 状态页与 Left to Solve 社区 reductions/notes。另有一篇 2026-12-13 的 **未评审** Math Discoveries 预印本（Tyler B. Hughes）研究 **Wolstenholme 逆命题**（不是 A005809），宣称搜索到 \(2\times10^{13}\)、对 cofactor \(2\le m\le140\) 分类并部分 Lean 形式化；只能作为"非评审公开报告"提及，不能当权威定理，也不能直接用于 (P)。

---

## 1. 命题的精确陈述与形式化

### 1.1 OEIS A005809

- 序列：\(a(n)=\binom{3n}{n}\)，\(n\ge0\)：\(1,3,15,84,495,3003,18564,\dots\)（[A005809](https://oeis.org/A005809)）。
- 关键 comment（内部页原样，`%I M2995 #277 Dec 15 2026`）：
  > Conjecture: a(n)==3 (mod n^3) iff n is an odd prime. - Gary Detlefs, Mar 23 2013. The congruence a(p) = binomial(3*p,p) = 3 (mod p^3) for odd prime p is a known generalization of Wolstenholme's theorem. See Mestrovic, Section 6, equation 35. - Peter Bala, Dec 28 2014
- 内部修订 `#277 Dec 15 2026`；页脚 `Last modified December 31 19:16 EST 2026`。截至该快照，converse 没有被证明，Detlefs 的 comment 仍标 `Conjecture`。

### 1.2 TheoremDB P11704

- URL：<https://theoremdb.org/statements/P11704/>；JSON：<https://api.theoremdb.org/v1/statements/P11704>（本目录已保存 `theoremdb_P11704.json`）。
- `problem_number: 11704`；slug `a-cubic-modulus-primality-criterion-from-binomial-3n-n`；标题 *A cubic-modulus primality criterion from binomial(3n,n)*；`page_kind: conjecture`。
- 陈述（原文）：
  > For every integer \(n>1\), prove that \(\binom{3n}{n}\equiv3\pmod{n^3}\) if and only if \(n\) is an odd prime.
- 页面 `definitions` 备注：限定 \(n>1\) 使模数与素性判据非退化；并指出 OEIS 把双条件列为猜想，同时单独承认 prime implication 已知，未解决内容是 converse。
- 状态字段（JSON，`snapshot_at: 2027-01-01T00:21:47+00:00`）：
  - `public_status.resolution.state = "open"`, `label = "Open"`, `reason = "No complete answer has passed resolution review."`；
  - `public_status.lean.state = "none"`；`public_status.evidence.hasInformalProof = false`, `hasFormalization = false`；
  - `counts`: `proofs=0, counterexamples=0, computations=0, traces=0, reviews=0, related_total=1`；
  - 唯一 `related` 记录：`record_type=claim`, `status=reported`, 来源 `https://oeis.org/A005809`, evidence grade `sourced`, attribution `operator: philipfweiss, agent: Codex`；它是本题的 OEIS 来源记录，不是证明。
- 页面 meta：`article:modified_time = 2026-08-30T11:16:18+00:00`。其 reference 记录为 OEIS revision 276（checked 2026-08-27）；当前 OEIS 内部页已为 #277（2026-12-15），两者对猜想的表述一致。

### 1.3 Left to Solve（公开社区）

- 页面：<https://lefttosolve.com/p/oeis-a005809>；本目录保存 `agent.txt`（`Generated 2027-01-01T00:09Z`）。
- 状态原文：`Open problem: find a proof`；`No verified solution yet`（页面）；`Accepted proofs as of 2026-12-31 22:14 UTC`（agent.txt 第 19 行）。agent.txt 同时写明："Known: the direction \(\Leftarrow\) holds ... Only the converse is open."
- Lean 目标（agent.txt 第 51–53 行；上游 `open-math-agents/statements/oeis-a005809.lean`）：
  ```lean
  theorem main : ∀ n : ℕ, 1 < n →
      (Nat.choose (3 * n) n ≡ 3 [MOD n ^ 3] ↔ Nat.Prime n ∧ n % 2 = 1)
  ```
  声明 `OMA.S_oeis_a005809.main`。注意 `Nat.Prime n ∧ n % 2 = 1` 等价于"\(n\) 为奇素数"；\(n=2\) 时用 `decide` 排除（\(\binom62=15\not\equiv3\bmod8\)）。
- 公开 reductions（已下载到本目录，见 §5.4、§10）：
  - **R1** `oma_R1.lean`（Haruzame0）：先核 \(2\le n\le101\)；H1 为素数方向 \(n\ge102\)；H2/H3 分别处理偶数与奇合数，前提是每个 \(p\mid n\) 的 Kummer 进位计数条件（\(p=3\) 时恰好 1 次进位，其他 \(p\) 为 0 次）。H1 在页面上标为社区已证明/合并（本质是已知素数方向的形式化）；H2、H3 open。
  - **R2** `oma_R2.lean`（teamwong111）：H1 \(=\forall p\ge5\) prime, \(\binom{3p}{p}\not\equiv3\pmod{p^6}\)；H2 为"混合输入必有较小 index 的失败见证"（见 §5.4）。R2 还包含 `primePower_criterion : H1 ↔ ∀ p k, p prime → 2 ≤ k → ¬ C(3p^k,p^k)≡3 mod (p^k)^3`。H1、H2 均 open。
  - **R3** `oma_R3.lean`（science-prince）：H1 为对 \(p\ge128\) 的配对逆元和条件
    \[
    \sum_{i=1}^{p-1}\left(\frac1{i(p-i)}-\frac{3p^2}{[i(p-i)]^2}\right)\ne0\pmod{p^4}
    \tag{R3.H1}
    \]
    （在 \(\mathbb Z/p^4\mathbb Z\) 中理解其间断因子；Lean 中写成 `w - 3*p^2*w^2`，`w=(i(p-i))⁻¹`）。`primePower_criterion`：H1（配合 \(p<128\) 的有限证书）等价于所有真素数幂被排除；H2 为混合情形的较小 index 障碍。均 open。
- 公开 PR 例子（社区、未评审）：PR #365494 证明"有限奇合数 converse：\(102\le n\le402\)"，由项目 checker 接受（据 PR 描述）；另有 PR #17185 被拒绝等。有限区间证书不触及无界 converse。

---

## 2. 公开状态总表

| 来源 | 类型 | 截至 2027-01-01 的状态 | 证据 |
|---|---|---|---|
| OEIS [A005809](https://oeis.org/A005809/internal) | 百科/猜想登记 | 猜想仍标 `Conjecture`；prime 方向注明 known；修订 #277（2026-12-15），页脚 2026-12-31 | `oeis_A005809.html`；Detlefs 2013-03-23 / Bala 2014-12-28 |
| [TheoremDB P11704](https://theoremdb.org/statements/P11704/) | 命题库 | **Open**；proofs/counterexamples/computations/traces/reviews = 0/0/0/0/0；Lean none；仅 1 条 OEIS 来源 claim | `theoremdb_P11704.json`，snapshot `2027-01-01T00:21:47Z` |
| [Left to Solve](https://lefttosolve.com/p/oeis-a005809) | 公开社区（未评审） | `Open problem: find a proof`；无 verified solution；R1/R2/R3 reductions，R1.H1 社区已合并，其他核心假设 open | `lefttosolve_agent.txt`（2027-01-01T00:09Z）；`oma_R{1,2,3}.lean` |
| arXiv / Crossref / 一般 web | 已发表文献 | 未检索到专门研究 (P) converse 的论文；相关文献是经典 Wolstenholme 型同余与 Wolstenholme 逆命题 | 检索日期 2027-01-01；见 §11 |
| [Math Discoveries 预印本](https://mathdiscoveries.org/results/wolstenholme-converse-prime-powers) | 未评审预印本（AI-assisted，2026-12-13） | 研究 **Wolstenholme 逆命题**（不是 A005809）；宣称双搜索到 \(2\times10^{13}\)、cofactor \(2\le m\le140\) 分类、Lean 部分形式化（43/44 unconditional theorems；1/2 核心定理无条件） | 仅作为非评审公开报告；未由人类数学家评审 |

**公开社区 notes（不是定理，仅线索）**：

- `@PianothShaveck`（2026-12-10，Left to Solve notes）：声称 (i) 所有 \(n>3\) 且 \(3\mid n\) 均失败；(ii) prime-power 核心为 \(\binom{3p}{p}\equiv3-6p^3B_{p-3}\pmod{p^4}\)，故 \(p^k\;(k\ge2)\) 需 \(p\) 为 Wolstenholme 素数且 \(\binom{3p}{p}\equiv3\pmod{p^6}\)；(iii) 两个已知 Wolstenholme 素数通过模 \(p^4\) 但在模 \(p^5\) 失败，系数为 \(13064\)、\(1871292\)；(iv) 称 \(p\le25000\) 无其他素数通过模 \(p^4\)；(v) 称筛法检查至 \(500000\) 的混合合数 Kummer survivors 中无一通过。**本报告独立精确计算证实了 (iii) 的系数与"失败模 \(p^5\)"结论；(i) 在素数幂情形与我们的推导一致，但一般 \(3\mid n\) 的混合情形未核实；(iv)(v) 未核实。**
- 其他 notes 提到用筛法验证无合数反例至 \(10^9\)、称问题为 "Wolstenholme-converse open problem + mixed-composite cores"、以及 second-order Jacobsthal 同余在 Mathlib 中未形式化。均未评审。

---

## 3. 经典定理与目标命题的素数方向

### 3.1 Babbage (1819) 与 Wolstenholme (1862)

- **Babbage** [1]：对素数 \(p\ge3\)，
  \[
  \binom{2p-1}{p-1}\equiv1\pmod{p^2},
  \qquad\text{等价地}\qquad
  \binom{2p}{p}\equiv2\pmod{p^2}.
  \tag{B}
  \]
- **Wolstenholme** [2]：对素数 \(p\ge5\)，
  \[
  \binom{2p-1}{p-1}\equiv1\pmod{p^3},
  \qquad\text{等价地}\qquad
  \binom{2p}{p}\equiv2\pmod{p^3}.
  \tag{W}
  \]
- Babbage 原文还声称单个同余的 converse 给出素性判据，但该声称未被证明且在模 \(n^2\) 层为假（§6.1）。Sondow [3] 详细讨论了这一点。

### 3.2 Glaisher (1900) 的模 \(p^4\) 展开

Meštrović 综述 [4] eq (15)（引 Glaisher [5,6]）：对素数 \(p\ge5\) 与任意正整数 \(n\)，
\[
\binom{np-1}{p-1}\equiv 1-\frac13 n(n-1)p^3B_{p-3}\pmod{p^4}.
\tag{G15}
\]
用恒等式 \(\binom{np}{p}=n\binom{np-1}{p-1}\)，乘以 \(n\) 得
\[
\binom{np}{p}\equiv n-\frac13 n^2(n-1)p^3B_{p-3}\pmod{p^4}.
\tag{G15'}
\]
取 \(n=3\)：
\[
\boxed{\ \binom{3p}{p}\equiv 3-6p^3B_{p-3}\pmod{p^4}\ } \qquad(p\ge5).
\tag{G3}
\]
由此：
\[
p^4\mid \binom{3p}{p}-3
\iff p\mid \operatorname{num}(B_{p-3})
\iff p\text{ 是 Wolstenholme 素数}.
\tag{WP}
\]
这里用到 \(p\ge5\) 时 \(p\nmid6\) 且 Bernoulli 数分母与 \(p\) 互素（von Staudt–Clausen）。

同一综述 eq (35)（由 G15 模 \(p^3\) 或直接由 Glaisher）：
\[
\boxed{\ \binom{np}{p}\equiv n\pmod{p^3}\ }\qquad(p\ge5,\ n\ge1).
\tag{G35}
\]

### 3.3 目标命题的素数方向 [已证-文献]

取 \(n=3\) 于 (G35)：对素数 \(p\ge5\)，\(\binom{3p}{p}\equiv3\pmod{p^3}\)。\(p=3\) 单独：
\[
\binom93=84=3+81=3+3^4\equiv3\pmod{27}.
\]
\(p=2\) 不是奇素数，且 \(\binom62=15\equiv7\not\equiv3\pmod8\)。因此
\[
n\text{ 奇素数}\ \Longrightarrow\ n^3\mid\binom{3n}{n}-3
\]
已严格成立。这就是 OEIS 评论中 "known generalization of Wolstenholme's theorem" 的确切内容。

小值核对（精确整数）：

| \(p\) | \(\binom{3p}{p}\) | \(v_p(\binom{3p}{p}-3)\) | 模 \(p^4\) | 是否 Wolstenholme 素数 |
|---|---|---|---|---|
| 2 | 15 | \(v_2=2\)（非奇素数，不计） | — | 否 |
| 3 | 84 | \(v_3=4\) | 通过（\(\bmod81\)） | 定义仅 \(p\ge5\) |
| 5 | 3003 | \(v_5=3\) | 不通过 | 否（\(5\nmid B_2=1/6\)） |
| 7 | 116280 | \(v_7=3\) | 不通过 | 否（\(7\nmid B_4=-1/30\)） |
| 16843 | — | \(v_p=4\) | 通过，不通过 \(\bmod p^5\) | 是 |
| 2124679 | — | \(v_p=4\) | 通过，不通过 \(\bmod p^5\) | 是 |

---

## 4. 高阶同余工具箱（均为 [已证-文献]）

以下除特别说明外均要求 \(p\ge5\) 素数、\(n\ge m\ge1\)。

### 4.1 Ljunggren (1952)

\[
\binom{np}{mp}\equiv\binom{n}{m}\pmod{p^3}.
\tag{L}
\]
出处：W. Ljunggren 在 Brun 等编 *Den 11te Skandinaviske Matematikerkongress* (Trondheim 1949), 42–54, Oslo 1952（Meštrović 综述 [4] eq (36)，ref [12]）。

### 4.2 Jacobsthal (1952) / Kazandzidis (1968, 1969)

\[
\binom{np}{mp}\equiv\binom{n}{m}\pmod{p^t},
\qquad
t=v_p\!\bigl(p^3\,n\,m\,(n-m)\bigr)=3+v_p(nm(n-m)).
\tag{J}
\]
出处：E. Jacobsthal，同 Ljunggren 会议文集（[4] eq (37)）；G.S. Kazandzidis [7,8] 重新证明并推广（故常称 Jacobsthal–Kazandzidis 同余）。注意当 \(p\mid B_{p-3}\)（Wolstenholme 素数）时指数可提高；Jacobsthal 同余本身仍成立。

### 4.3 Meštrović 综述中的尺度形式

由 (J) 得（[4] eq (38)）：对非负整数 \(n,m,a,b,c\)，\(c\le b\le a\)，
\[
\binom{np^a}{mp^b}\equiv\binom{np^{a-c}}{mp^{b-c}}\pmod{p^{3+a+2b-3c}}.
\tag{38}
\]
取 \(a=b,\ c=1\)（[4] eq (39)）：
\[
\boxed{\ \binom{np^a}{mp^a}\equiv\binom{np^{a-1}}{mp^{a-1}}\pmod{p^{3a}}\ }\qquad(a\ge1).
\tag{39}
\]
本报告 (PP) 就是 (39) 取 \(n=3,m=1\) 的推论。注意：(39) 对 \(a=1\) 就是 Ljunggren (L)；(39) **不适用于** \(p=2,3\)，也不适用于上下两个参数没有同时含 \(p^a\) 因子的情形。

### 4.4 Zhao (2008)

对 \(p\ge7\)，定义 \(0\le w_p<p^2\) 满足
\[
w_p\equiv \frac{1}{p^2}\sum_{k=1}^{p-1}\frac1k\pmod{p^2}.
\]
则（[4] eq (42)，引 Zhao [9, Theorem 3.2]）：
\[
\frac{\binom{np}{mp}}{\binom nm}\equiv 1+w_p\,n\,m(n-m)\,p^3\pmod{p^5}.
\tag{Z42}
\]
取 \(n=3,m=1\)：\(\binom{3p}{p}\equiv3+18w_pp^3\pmod{p^5}\)。若 \(p\) 是 Wolstenholme 素数，则 \(w_p\equiv0\pmod p\)，故 \(\binom{3p}{p}\equiv3\pmod{p^4}\)；且若 \(w_p\not\equiv0\pmod{p^2}\)，则恰好 \(v_p(\binom{3p}{p}-3)=4\)。本报告对两个已知 Wolstenholme 素数的精确计算正对应 \(w_p\) 的 \(p\)-进赋值恰为 1。

### 4.5 Helou–Terjanian (2008)

[10] 证明（[4] eq (43)，Proposition 2(1)）：对 \(p\ge5\)，
\[
\frac{\binom{np}{mp}}{\binom nm}
\equiv 1-mn(n-m)\!\left(\frac{p^3}{2}B_{p^3-p^2-2}-\frac{p^5}{6}B_{p-3}+\frac15(m^2-mn+n^2)p^5B_{p-5}\right)
\pmod{p^6}.
\tag{43}
\]
其推论（[4] eq (44)）：
\[
\frac{\binom{np}{mp}}{\binom nm}\equiv1-\frac13 mn(n-m)p^3B_{p-3}\pmod{p^4}.
\tag{44}
\]
取 \(n=3,m=1\) 即回到 (G3)。Helou–Terjanian 文中还给出模 \(p^4,p^5,p^6\) 的多族 Bernoulli 型同余（[4] Remark 20 概述），以及关于逆命题的无穷合数族结果（§6）。

**引用提醒**：[4] eq (41) 所转引的 Helou–Terjanian 推论中，p 的幂写为 \(p^3m(n-m)\binom nm\)，但 [4] Remark 17 指出原文的改进形式为 \(p^3mn(n-m)\binom nm\)（原文排版/对称性有小差异）。引用该推论时建议核对 [10] 原文，或只引用无歧义的 (44) 与 Jacobsthal (J)。

### 4.6 Granville (1997)、Kummer、Lucas

- **Kummer 定理**：\(v_p\binom ab\) 等于 \(b\) 与 \(a-b\) 在 base \(p\) 相加时的进位次数。R1 的 H2/H3 正是以"无进位/恰一次进位"为前提的归约。对 \(p\nmid n\) 或 \(p\nmid 2n\) 的局部因子，这给出 \(\binom{3n}{n}\not\equiv0\pmod p\) 等必要条件。
- **Lucas 定理**：\(\binom{3n}{n}\equiv\prod_i\binom{(3n)_i}{n_i}\pmod p\) 按 base \(p\) 数字分解；用于排除某些数字型 \(n\)。
- **Granville** [11]：给出 \(\binom ab\bmod p^q\) 的显式分块乘积公式/算法（"Arithmetic Properties of Binomial Coefficients I"），是计算验证 \(\binom{3n}{n}\bmod n^3\) 的标准工具；本项目 `p-literature/granville_verify.py` 已独立实现并与精确组合数对照。Granville 的定理是一般性工具，**不直接蕴含 (P) 的 converse**。

### 4.7 关于 \(p=2,3\) 的限制

Ljunggren/Jacobsthal/Meštrović (37)–(39)、Zhao (42)、Helou–Terjanian (43)–(44) 均要求 \(p\ge5\)（部分要求 \(p\ge7\)）。对 \(p=2,3\) 不能直接套用；本报告在 §5.3 给出针对 \(\binom{3\cdot2^k}{2^k}\) 与 \(\binom{3\cdot3^k}{3^k}\) 的初等直接论证。

---

## 5. 对目标命题的推论

### 5.1 素数幂：\(p\ge5\)

**引理 1（[已证-本报告推导]，由 (39)）**：对素数 \(p\ge5\)、整数 \(k\ge2\)，
\[
\binom{3p^k}{p^k}\equiv\binom{3p}{p}\pmod{p^6}.
\tag{PP}
\]
**证明**：对每个 \(2\le j\le k\)，在 (39) 中取 \(n=3,m=1,a=j\)，得
\(\binom{3p^j}{p^j}\equiv\binom{3p^{j-1}}{p^{j-1}}\pmod{p^{3j}}\)。由于 \(j\ge2\) 时 \(3j\ge6\)，这些同余模 \(p^6\) 都成立；相加即得 (PP)。\(\square\)

**推论 2（[已证-本报告推导]）**：设 \(p\ge5\) 为素数。则
\[
\exists k\ge2:\ p^{3k}\mid \binom{3p^k}{p^k}-3
\iff p^6\mid \binom{3p^2}{p^2}-3
\iff \binom{3p}{p}\equiv3\pmod{p^6}.
\tag{PP2}
\]
等价地：
1. \(p^2\) 是 (P) 的反例 \(\iff \binom{3p}{p}\equiv3\pmod{p^6}\)。注意对 \(k\ge3\)，(PP) 只给出 \(\binom{3p^k}{p^k}\equiv\binom{3p}{p}\bmod p^6\)，因此该同余是 \(p^k\) 成为反例的**必要**条件，但不自动充分；\(p^3,p^4,\dots\) 是否通过需另行判断。
2. 若存在某个 \(k\ge2\) 使 \(p^k\) 是反例，则 \(p^2\) 已经是反例，且 \(\binom{3p}{p}\equiv3\bmod p^6\)；反之若 \(\binom{3p}{p}\equiv3\bmod p^6\)，则 \(p^2\) 是反例。
3. 若 \(\binom{3p}{p}\not\equiv3\pmod{p^6}\)，则所有 \(p^k\;(k\ge2)\) 都不是 (P) 的反例。
4. 任何使上述条件成立的 \(p\) 必为 Wolstenholme 素数（因 \(\binom{3p}{p}\equiv3\bmod p^6\Rightarrow\bmod p^4\)，用 (WP)）。

**证明**：由 (PP)（\(k=2\)）得 \(\binom{3p^2}{p^2}\equiv\binom{3p}{p}\pmod{p^6}\)，故 \(p^6\mid\binom{3p^2}{p^2}-3\iff\binom{3p}{p}\equiv3\bmod p^6\)；这是前两个等价。若存在 \(k\ge2\) 使 \(p^{3k}\mid\binom{3p^k}{p^k}-3\)，因 \(p^6\mid p^{3k}\)，有 \(\binom{3p^k}{p^k}\equiv3\bmod p^6\)；再由 (PP) 得 \(\binom{3p}{p}\equiv3\bmod p^6\)。反过来若 \(\binom{3p}{p}\equiv3\bmod p^6\)，则上式取 \(k=2\) 得 \(p^2\) 是反例，故存在性成立。第 4 条由模 \(p^4\) 与 (WP) 得。\(\square\)

**与 Left to Solve R2 的对应**：R2 的 H1 原文是
`∀ p : ℕ, p.Prime → 5 ≤ p → ¬ (3*p).choose p ≡ 3 [MOD p^6]`。
由 (PP2)，H1 等价于"不存在 \(p\ge5\) 的真素数幂反例"；R2 的 `primePower_criterion`（以及其对 \(p=2,3\) 的分支）给出 Lean 层面的同一等价。注意 R2 的 H1 是**全称**命题；本报告只在下述范围内验证它：

### 5.2 R2.H1 在 \(p<10^{11}\) 的验证（[已证-本报告推导 + 已发表计算]）

**命题 3**：对每个素数 \(5\le p<10^{11}\)，
\[
\binom{3p}{p}\not\equiv3\pmod{p^6}.
\]

**证明**（假设接受以下两个计算事实）：
1. **已发表计算**（Booker–Hathi–Mossinghoff–Trudgian 2022 [12]，摘要原文：*"no additional Wolstenholme primes exist up to \(10^{11}\)"*）：\(10^{11}\) 以下 Wolstenholme 素数只有 \(16843\) 与 \(2124679\)；
2. **本报告精确计算**（`exact_check_wolstenholme.py` / `exact_check_output.txt`，用 Python `math.comb` 精确整数，非模近似）：对 \(p=16843,2124679\)，
   \[
   v_p\!\left(\binom{3p}{p}-3\right)=4,
   \qquad
   \frac{\binom{3p}{p}-3}{p^4}\bmod p
   =\begin{cases}13064,&p=16843,\\ 1871292,&p=2124679,\end{cases}
   \]
   故两者均不满足 \(\binom{3p}{p}\equiv3\pmod{p^6}\)（甚至不满足模 \(p^5\)）。

现在设 \(5\le p<10^{11}\) 且 \(\binom{3p}{p}\equiv3\pmod{p^6}\)。则模 \(p^4\) 成立；由 (WP)，\(p\) 是 Wolstenholme 素数。由已发表计算，\(p\in\{16843,2124679\}\)；但精确计算表明二者均不满足模 \(p^6\)，矛盾。\(\square\)

**推论 4**：\(n=p^k\)（\(p\ge5\) 素数，\(k\ge2\)，\(p<10^{11}\)）全部不是 (P) 的反例。结合 §5.3 的 \(p=2,3\)：
> **所有满足 \(P^+(n)<10^{11}\) 的真素数幂 \(n=p^k\;(k\ge2)\)（以及 \(p=2,3\) 的任意指数 \(k\)）都不是 (P) 的反例。**
> 若存在素数幂反例，则必有素数 \(p\ge10^{11}\) 满足 \(\binom{3p}{p}\equiv3\pmod{p^6}\)（这样的 \(p\) 必为 Wolstenholme 素数），且此时 \(p^2\) 已经是反例。

> 注意：这不等于无条件证明 R2.H1（它是对所有 \(p\ge5\) 的全称命题）；剩余不确定性完全集中在 \(p\ge10^{11}\) 的 Wolstenholme 素数及更强条件 mod \(p^6\)。这也说明"已知两个 Wolstenholme 素数"是 current 数值证据中最关键的对象。

独立核对：本报告用两套算法验证两个素数的数据：`verify_c3p.py` 用 \(O(p)\) 模乘积（对 \(p=16843\) 与 \(2124679\) 仅需约 0.01s/1.1s），`exact_check_wolstenholme.py` 用精确 `math.comb`（\(p=2124679\) 两次运行约 219–247s）。两者结果一致；`verify_c3p_output.txt` 与 `exact_check_output.txt` 均在本目录。小素数 \(p=5,7\) 的模乘积结果分别给出 \(v_p=3\)，与 (G3) 中 \(B_2,B_4\) 的分子不含 \(5,7\) 一致。

### 5.3 \(p=2,3\) 的素数幂：完整初等证明（[已证-本报告推导]）

虽然 R2 的 Lean 代码已含 \(p=2,3\) 的 `primePowerSquare` 分支，这里给出一个短而独立的初等证明，便于核对。

对任意 \(n\ge2\)，由
\[
\binom{3n}{n}=\prod_{i=1}^{n}\frac{2n+i}{i}
=3\prod_{i=1}^{n-1}\left(1+\frac{2n}{i}\right)
\tag{Prod}
\]
（\(i=n\) 项等于 \(3\)）。以下在 \(\mathbb Z_p\) 中计算（等价地，对分母与 \(p\) 互素的因子取模 \(p^e\) 的逆）。

设 \(n=p^k\)，\(p\in\{2,3\}\)。对 \(1\le i<n\) 按 \(i=p^{k-m}u\) 分组，其中 \(1\le m\le k\)、\(1\le u<p^m\)、\(p\nmid u\)。则 \(2n/i=2p^m/u\)，于是
\[
\frac{\binom{3p^k}{p^k}}{3}
=\prod_{m=1}^{k}P_{p,m},
\qquad
P_{p,m}:=\prod_{\substack{1\le u<p^m\\ p\nmid u}}\left(1+\frac{2p^m}{u}\right).
\tag{Group}
\]

**\(p=2\)**：\(P_{2,1}=1+4=5\)。对 \(m\ge2\)，每个因子形如 \(1+a_u\)，\(v_2(a_u)=m+1\)。乘积展开中，次数 \(\ge2\) 的项含因子 \(2^{2(m+1)}\)，被 \(2^6\) 整除（因 \(m\ge2\)）；故模 \(2^5=32\)，
\[
P_{2,m}\equiv1+2^{m+1}\sum_{\substack{1\le u<2^m\\2\nmid u}}\frac1u\pmod{32}.
\]
把 \(u\) 与 \(2^m-u\) 配对（\(u\) 奇，\(2^m-u\) 仍奇），有
\(\frac1u+\frac1{2^m-u}=\frac{2^m}{u(2^m-u)}\in2^m\mathbb Z_2\)。故和内每个配对贡献 \(2^m\) 的倍数，从而 \(2^{m+1}\sum 1/u\in2^{2m+1}\mathbb Z_2\subseteq32\mathbb Z_2\)。所以 \(P_{2,m}\equiv1\pmod{32}\) 对所有 \(m\ge2\)。于是对所有 \(k\ge1\)，
\[
\frac{\binom{3\cdot2^k}{2^k}}{3}\equiv5\pmod{32}
\ \Longrightarrow\
\binom{3\cdot2^k}{2^k}-3\equiv12\pmod{96},
\]
即
\[
\boxed{\ v_2\!\left(\binom{3\cdot2^k}{2^k}-3\right)=2\ }\qquad(\forall k\ge1).
\]
（\(12(1+8t)\) 的 2-进赋值恒为 2。）因此 \(2^{3k}\nmid\binom{3\cdot2^k}{2^k}-3\)（因 \(3k\ge3>2\)），\(n=2^k\) 永远不是反例。

**\(p=3\)**：\(P_{3,1}=(1+6)(1+3)=7\cdot4=28\)。对 \(m\ge2\)，\(v_3(a_u)=m\)；次数 \(\ge2\) 的项被 \(3^{2m}\) 整除，而 \(2m\ge4\)，故模 \(3^4=81\) 只需线性项：
\[
P_{3,m}\equiv1+2\cdot3^m\sum_{\substack{1\le u<3^m\\3\nmid u}}\frac1u\pmod{81}.
\]
把 \(u\) 与 \(3^m-u\) 配对（两者都与 3 互素），\(\frac1u+\frac1{3^m-u}=\frac{3^m}{u(3^m-u)}\in3^m\mathbb Z_3\)。故 \(2\cdot3^m\sum1/u\in2\cdot3^{2m}\mathbb Z_3\subseteq81\mathbb Z_3\)（\(2m\ge4\)）。于是 \(P_{3,m}\equiv1\pmod{81}\) 对所有 \(m\ge2\)。从而对所有 \(k\ge1\)，
\[
\frac{\binom{3\cdot3^k}{3^k}}{3}\equiv28\pmod{81}
\ \Longrightarrow\
\binom{3\cdot3^k}{3^k}-3\equiv 3(28-1)=81\pmod{243},
\]
即
\[
\boxed{\ v_3\!\left(\binom{3\cdot3^k}{3^k}-3\right)=4\ }\qquad(\forall k\ge1).
\]
因此 \(3^{3k}\mid\binom{3\cdot3^k}{3^k}-3\iff 3k\le4\iff k=1\)。即：
\[
n=3\ \text{通过};\qquad n=9,27,81,\dots\ \text{全部失败}.
\]
这与数值一致：\(v_3(\binom93-3)=4\)，\(v_3(\binom{27}{9}-3)=4\)，\(v_3(\binom{81}{27}-3)=4\) 等（`verify_c3p_output.txt` 核对到 \(k=6\)）。

**结论（素数幂总览）**：

| \(n\) | 是否满足 \(n^3\mid\binom{3n}{n}-3\) | 依据 |
|---|---|---|
| \(n=3\) | 是（\(v_3=4\)） | 直接计算；素数 |
| \(n=3^k,\ k\ge2\) | 否（\(v_3=4<3k\)） | §5.3 初等证明 |
| \(n=2^k,\ k\ge1\) | 否（\(v_2=2<3k\)） | §5.3 初等证明 |
| \(n=p^k,\ p\ge5,\ k\ge2,\ p<10^{11}\) | 否 | (PP2)+(WP)+Booker et al.+精确计算（命题3） |
| \(n=p^k,\ p\ge10^{11}\) | 所有 \(k\ge2\) 均非反例 \(\iff\binom{3p}{p}\not\equiv3\bmod p^6\)；若 \(\binom{3p}{p}\equiv3\bmod p^6\) 则 \(p^2\) 已是反例（\(p^3,\dots\) 需另行判断） | (PP2)；条件即 R2.H1，open |

### 5.4 混合合数（至少两个不同素因子）：公开归约与缺口

设 \(n\) 为混合合数，\(p^a\parallel n\)。R2/R3 的共同策略：把 \(\binom{3n}{n}\) 对模 \(p^{3a}\) 的局部条件，通过提出所有 \(p\)-因子并配对剩余指标，化为涉及 \(p\)-自由余因子 \(m=n/p^a\) 与较小 index \(n/p\) 的同余测试。

**R2（teamwong111）**：

- H1：\(\forall p\ge5\) prime, \(\binom{3p}{p}\not\equiv3\pmod{p^6}\)（见 §5.1–5.2；open for \(p\ge10^{11}\)）。
- H2（`oma_R2.lean` 第 602–608 行）：对混合 \(n\)，若对每个 \(p\mid n,\ p>2\)，余因子 \(m=n/p^{v_p(n)}\) 满足 \(m>11\) 且 \(\binom{3m}{m}\equiv3\pmod{p^3}\)，则存在 \(p\mid n\) 使
  \[
  \binom{3(n/p)}{n/p}\cdot
  \begin{cases}
  1+2^{3v_2(n)-1}, & p=2,\\
  1, & p\ne2
  \end{cases}
  \not\equiv3\pmod{p^{3v_p(n)}}.
  \tag{R2.H2}
  \]
  即"混合输入必有更小 index 的失败见证"。R2 还证明有限证书排除了余因子 \(2\le m\le11\) 的情形（注释称 "A finite certificate eliminates cofactors from 2 through 11 for arbitrary \(p\) and exponent"）。
- `primePower_criterion`：H1 \(\leftrightarrow\) 所有真素数幂不满足（含 \(p=2,3\) 分支）。`main : H1 → H2 → type_of% main`。

**R3（science-prince）**：

- H1：对 \(p\ge128\) 的配对逆元和条件 (R3.H1)；`primePower_criterion` 说明它与 \(p<128\) 有限证书一起等价于所有真素数幂被排除。这是一条以配对逆元和刻画素数幂分支的路线，与 R2 的 Jacobsthal 提升路线互相独立，可用于交叉核对。
- H2：混合 \(n\)（\(n>1\)、`primeFactors.Nontrivial`、\(3\nmid n\)）、无进位条件、且每个 \(p>2\) 的余因子 \(m\) 满足 \(m>11\)、\(p<2^m\)、\(\binom{3m}{m}\equiv3\pmod{p^3}\) 时，存在 \(p\mid n\) 使
  \[
  \binom{3(n/p)}{n/p}\cdot
  \begin{cases}
  1+2^{3v_2(n)-1}, & p=2,\\
  1, & p\ne2
  \end{cases}
  \not\equiv3\pmod{p^{3v_p(n)}}.
  \tag{R3.H2}
  \]
- `main : H1 → H2 → type_of% main`。

**R1（Haruzame0）**：

- 先 `decide +kernel` 检验 \(2\le n\le101\)（把阶乘商写成 `Nat.choose` 的精确形式）；对 \(n\ge102\)，用 Kummer 进位条件把 \(n\) 的每个素因子 \(p\mid n\) 的进位次数限制为：\(p=3\) 时恰 1 次，否则 0 次（这排除了许多 \(n\)）。
- H1：素数方向（\(n\ge102\) 奇素数），社区页面标已证明/合并；这本质上是已知定理，不推进 converse。
- H2：偶数 \(n\ge102\) 在上述进位条件下失败；H3：奇合数 \(n\ge102\) 在上述进位条件下失败。均 open。

**关键观察**：

1. 上述 H2 的陈述本身是"若【已由无条件引理从反例导出的局部条件】则存在较小 index 的失败见证"的归约。在 R2/R3 中，H2 之前的前提（如无进位、cofactor 下界 \(m>11\)、\(\binom{3m}{m}\equiv3\bmod p^3\) 等）已由文件中的无条件引理（如 `no_carries`、`odd_cofactor_cube`、`small_cofactor`、`cofactor_bound`）从"\(n\) 是反例"导出，**剩下未证的正是 H2 本身**（R1 的 H2/H3 则仍以进位条件为假设）。R2/R3 的 `main` 只是 `H1 → H2 → ...`，**不是**无条件证明。
2. R2.H1 一旦被全称证明，所有素数幂被排除；剩下的是混合合数。混合情形没有已知的无穷族反例，也没有已知上界；社区 notes 的 \(10^9\) 筛法是未评审数值信息。
3. 对 \(3\mid n\)：R3 中 `multiples_of_three` 已作为定理形式化（第 681–682 行）：
   ```lean
   theorem multiples_of_three {n : ℕ} (hn : 0 < n) (hd : 3 ∣ n) :
       (3*n).choose n ≡ 3 [MOD n^3] ↔ n = 3
   ```
   注释为 "The original cubic test accepts exactly one positive multiple of three." 即 **\(3\mid n\) 分支无条件成立**：唯一被接受的 3 的正倍数是 \(3\)。另有 `no_carries` 定理（第 841–844 行）：混合命中且 \(3\nmid n\) 时，对每个 \(p\mid n\) 的进位计数为 0。故 R3 的混合情形只剩 \(3\nmid n\) 且无进位的输入，再由 H2 归约。`@PianothShaveck` 的社区声称"所有 \(n>3,3\mid n\) 失败"与此一致，但真正可引用的是 R3 的 Lean 定理。**建议 lead 在 Lean 中编译 R3、确认这些定理的依赖与 kernel 通过**；本报告只作文本核对，未编译 Lean。
4. 从文献角度，混合合数没有现成定理直接覆盖。Granville/Kummer 给出的是算法/估值工具；Helou–Terjanian 的逆命题结果针对的是 \(\binom{2n-1}{n-1}\bmod n^3\)，不是 \(\binom{3n}{n}\)。因此 R2.H2/R3.H2 是公开前沿。

---

## 6. 类比：Wolstenholme / Babbage 逆命题及已知反例、上界、部分定理

### 6.1 Babbage 单同余的 converse：假（模 \(n^2\)）

令 \(w_n=\binom{2n-1}{n-1}\)。Babbage 型单同余非素性检验：若 \(w_n\not\equiv1\pmod{n^2}\) 则 \(n\) 为合数；其逆命题"若 \(w_n\equiv1\pmod{n^2}\) 则 \(n\) 为素数"为假。Sondow [3] 原文：
> Not only did Babbage not prove the claimed converse, but in fact it is false. Indeed, the numbers \(m_1=p_1^2=283686649\) and \(m_2=p_2^2=4514260853041\) are composite but do not satisfy (9), where \(p_1=16843\) and \(p_2=2124679\) are the two known Wolstenholme primes.

这里 "do not satisfy (9)" 指它们满足 \(w_m\equiv1\pmod{m^2}\)（即 Babbage 同余），因此反例。原因是 Jacobsthal 型提升：由 (39) 取 \(n=2,m=1,a=2\)（\(p\ge5\)），有 \(w_{p^2}\equiv w_p\pmod{p^6}\)；而 \(p\) 为 Wolstenholme 素数给出 \(w_p\equiv1\pmod{p^4}\)（Meštrović eq (14)），故 \(w_{p^2}\equiv1\pmod{p^4}=m^2\)。更进一步，本报告直接计算 \(w_p=\binom{2p-1}{p-1}\bmod p^7\)（`wp_check.py` / `wp_check_output.txt`）得
\[
v_p(w_p-1)=4\quad(p=16843,\ 2124679),\qquad
\frac{w_p-1}{p^4}\bmod p=\begin{cases}3323,&p=16843,\\1624374,&p=2124679.\end{cases}
\]
配合 \(w_{p^2}\equiv w_p\pmod{p^6}\) 得 \(v_p(w_{p^2}-1)=4<6\)，故 \(w_{p^2}\not\equiv1\pmod{p^6}=m^3\)：它们是模 \(m^2\) 的反例，**不是**模 \(m^3\) 的反例。Sondow 还证明：\(m\) 为偶数时 \(w_m\not\equiv1\pmod{m^2}\)（Theorem 5），并对 Babbage 的非素性检验给出部分 converse。

### 6.2 Wolstenholme/Jones 逆命题：open

**Jones 猜想**（Meštrović [4] §9）：对 \(n\ge5\)，
\[
\binom{2n-1}{n-1}\equiv1\pmod{n^3}\iff n\text{ 是素数}.
\tag{JW}
\]
已知/部分结果：

- **素数方向**：Wolstenholme 定理 (W)（\(p\ge5\)）。
- **偶数 \(n\) 不满足模 \(n^3\)**：Trevisan–Weber (2001) [13, Theorem 1]（[4] §9）。
- **无穷合数族成立**：Helou–Terjanian (2008) [10, Section 5, Propositions 5–7]；Hussein (2018) [14, Proposition 1]：若 \(p\) 奇素数、\(p^a<m<p^{a+1}<2m\) 对某 \(a\ge0\)，则对任意 \(b\ge1\)，\(n=mp^b\) 有 \(w_n\not\equiv1\pmod n\)（甚至模 \(n\) 就失败），故 Jones 猜想对该 \(n\) 成立；推论：若 \(m<p<2m\)，则 \(n=mp^k\) 均成立（\(k\ge1\)）。Hussein 的方法基于 Kummer 进位。
- **密度 0**：Broughan–Luca–Shparlinski (2010) [15, Theorem 1]：满足 \(w_n\equiv1\pmod n\) 的合数 \(n\le x\) 计数为 \(O(x\exp(-(1/\sqrt2+o(1))\sqrt{\log x\log\log x}))\)，特别密度 0；故只模 \(n\) 时合数解虽存在但稀疏。注意这是模 \(n\) 层，不是模 \(n^3\)。
- **\(W_k\) 层级**（[4] §9）：\(W_k=\{n\ge5\text{ odd}: w_n\equiv1\pmod{n^k}\}\)。\(W_3\) 是否恰为奇素数即 Jones 猜想；\(W_4\) 的素数恰为 Wolstenholme 素数。合数 \(W_2\) 包含 Wolstenholme 素数的平方；McIntosh 猜想"合数 \(W_2\) 恰为这些平方"，验证到 \(10^9\)，唯一 \(<10^9\) 的是 \(16843^2=283686649\)（[4] §9；McIntosh 1995 [16]）。Wolstenholme 素数搜索：McIntosh 1995（到 \(5\times10^8\)）、McIntosh–Roettger 2007 [17]（到 \(10^9\)）、Booker–Hathi–Mossinghoff–Trudgian 2022 [12]（到 \(10^{11}\)，仅 \(16843,2124679\)）。
- **合数 \(W_3\) 反例**：无已知。这正是 (P) 的类比核心：在二层（模 \(m^2\)）已有 Wolstenholme 素数平方型反例，在三层（模 \(n^3\)）仍无已知反例且 open。

### 6.3 与 (P) 的异同

- 相同：都是"素数方向是 Wolstenholme 型同余，converse 未知"；都有 Jacobsthal 提升、Wolstenholme 素数造成的局部异常、以及"小 index 障碍"的归约结构。
- 不同：目标 (P) 是 \(\binom{3n}{n}\equiv3\bmod n^3\)，不是 \(\binom{2n-1}{n-1}\equiv1\bmod n^3\)；三倍系数使 prime 方向成为 Glaisher 的直接推论，且 \(\binom{3p}{p}\bmod p^4\) 可展开为 Bernoulli 数 \(B_{p-3}\)，使 Wolstenholme 素数成为二阶提升的关键节点。Jones 逆命题的已知部分定理（Hussein、Helou–Terjanian 等）**不能直接搬用**到 (P)，因为它们的证明针对 \(w_n=\frac12\binom{2n}{n}\) 的进位结构。

### 6.4 未评审的公开进展（仅作背景）

- Math Discoveries（Tyler B. Hughes，2026-12-13，Edition 4–6，Zenodo DOI `10.5281/zenodo.24739839` / `10.5281/zenodo.25616274`）研究 **Wolstenholme 逆命题** \(w_n\equiv1\pmod{n^3}\)：宣称证明 Jacobsthal 同余 \(w(n)\equiv w(n/p)\pmod{p^{3a}}\)（\(p\ge5\)，\(p^a\mid n\)）及其 \(3^{3a-1}\) 类似、\(w(p^k)\equiv w(p)\pmod{p^6}\)（\(k\ge1\)）；宣称用 Pocklington 证书与搜索排除 cofactor \(2\le m\le140\) 的合数解，并双搜索至 \(2\times10^{13}\)、复合数计数到 \(10^{12}\) 无 \(W_3\) 合数；部分 Lean 4 形式化（1/2 核心定理无条件，1 条条件于 Booker et al. 的 \(10^{11}\) 界；280 声明）。**该站点自标 Unrefereed / AI-assisted，无人评审，独立 kernel replay 未运行。** 它研究的是 \(w_n\) 而非 \(\binom{3n}{n}\)，不能当作 (P) 的结果；若 lead 要引用其搜索界，应明确标注未评审。

---

## 7. 同类 OEIS 猜想族（用于判断问题格局）

| 序列 | 命题 | 公开状态/备注 |
|---|---|---|
| [A005809](https://oeis.org/A005809) | \(\binom{3n}{n}\equiv3\bmod n^3\iff n\) odd prime | Detlefs 2013-03-23；prime 方向 known（Bala 2014-12-28）；converse open（本报告目标） |
| [A005810](https://oeis.org/A005810) | \(\binom{4n}{n}\equiv4\bmod n^3\iff n\) prime | Detlefs 2013-04-03；prime 方向 known（Bala 2014-12-28，引 Meštrović eq 35）；converse open |
| [A224274](https://oeis.org/A224274) | \(a(n)=\binom{4n}{n}/4\equiv1\bmod n^3\iff n\) odd prime | Detlefs（序列）；comment 明确标 Conjecture；prime 方向对 \(p\ge3\) known（Bala 2015-10-09，引 Meštrović §3）；converse open |
| [A391105](https://oeis.org/A391105) | \(a(n)=\binom{4n}{n}-\binom{3n}{n}\)；"appears \(a(n)\bmod n^3==1\iff n\) odd prime (tested to 500000)" | OEIS 观察（非正式 theorem）；亦记一般 \(k\) 的类似观察；未证明 |
| [A352275](https://oeis.org/A352275) | 记录 A005809 的 \(\binom{3n}{n}\) 超同余已知（\(p\ge5\)，Meštrović eq 39），同类序列仅猜想 | 说明 Jacobsthal 超同余对固定 3 倍情形是已知的，但不涉及 converse |
| [A109641](https://oeis.org/A109641) | 合数 \(n\) 使 \(\binom{3n}{n}\equiv3^k\bmod n\)（某 \(k>0\)） | 表明只模 \(n\) 时合数解很多；\(n^3\) 是关键强度。Robert Israel 评论原文："Includes p^k for k >= 2 and p > 2 in A019334 but not in A014127, as binomial(3n,n) is coprime to p and 3 is a primitive root mod p^k." |

**结论**：A005810/A224274 与 (P) 是同一类 "Detlefs–Bala 型 cubic converse"；公开检索没有发现其中任何一个被解决。A391105 的观察（测试到 500000）进一步支持这类命题的合数方向可能有统一障碍，但不是定理。

---

## 8. 可直接引用的定理/事实清单

| 编号 | 陈述 | 出处 | 范围/注意 |
|---|---|---|---|
| (B) | \(\binom{2p-1}{p-1}\equiv1\pmod{p^2}\) | Babbage 1819 [1] | 素数 \(p\ge3\) |
| (W) | \(\binom{2p-1}{p-1}\equiv1\pmod{p^3}\) | Wolstenholme 1862 [2] | 素数 \(p\ge5\) |
| (G15) | \(\binom{np-1}{p-1}\equiv1-\frac13n(n-1)p^3B_{p-3}\pmod{p^4}\) | Glaisher 1900 [5,6]；[4] eq (15) | \(p\ge5,n\ge1\) |
| (G3) | \(\binom{3p}{p}\equiv3-6p^3B_{p-3}\pmod{p^4}\) | 由 (G15) 取 \(n=3\)；[4] eq (15) 推论 | \(p\ge5\) |
| (WP) | \(p^4\mid\binom{3p}{p}-3\iff p\) 为 Wolstenholme 素数（\(p\mid\mathrm{num}(B_{p-3})\)） | 由 (G3) 与 [4] eq (45) | \(p\ge5\)；本报告推导 |
| (G35) | \(\binom{np}{p}\equiv n\pmod{p^3}\) | Glaisher；[4] eq (35) | \(p\ge5,n\ge1\) |
| (L) | \(\binom{np}{mp}\equiv\binom nm\pmod{p^3}\) | Ljunggren 1952 [18]；[4] eq (36) | \(p\ge5,m\le n\) |
| (J) | \(\binom{np}{mp}\equiv\binom nm\pmod{p^{3+v_p(nm(n-m))}}\) | Jacobsthal 1952 [18]；Kazandzidis [7,8]；[4] eq (37) | \(p\ge5,m\le n\)；Wolstenholme 素数时指数可提高 |
| (38) | \(\binom{np^a}{mp^b}\equiv\binom{np^{a-c}}{mp^{b-c}}\pmod{p^{3+a+2b-3c}}\) | [4] eq (38) | \(p\ge5,c\le b\le a\) |
| (39) | \(\binom{np^a}{mp^a}\equiv\binom{np^{a-1}}{mp^{a-1}}\pmod{p^{3a}}\) | [4] eq (39) | \(p\ge5,a\ge1\) |
| (Z42) | \(\binom{np}{mp}/\binom nm\equiv1+w_pnm(n-m)p^3\pmod{p^5}\) | Zhao 2008 [9, Theorem 3.2]；[4] eq (42) | \(p\ge7\)；\(w_p\) 定义见 §4.4 |
| (44) | \(\binom{np}{mp}/\binom nm\equiv1-\frac13mn(n-m)p^3B_{p-3}\pmod{p^4}\) | Helou–Terjanian 2008 [10]；[4] eq (44) | \(p\ge5\) |
| (43) | 同上模 \(p^6\) 的 Bernoulli 展开 | Helou–Terjanian 2008 [10, Prop. 2(1)]；[4] eq (43) | \(p\ge5\)；高精度 |
| — | \(\binom{ab}\bmod p^q\) 的显式分块算法 | Granville 1997 [11] | 通用计算工具，非 converse 定理 |
| — | 只有 \(16843,2124679\) 两个 Wolstenholme 素数 \(<10^{11}\) | Booker–Hathi–Mossinghoff–Trudgian 2022 [12] | 已发表计算；摘要明确 \(10^{11}\) |
| — | 偶数 \(n\ge5\) 不满足 \(w_n\equiv1\bmod n^3\) | Trevisan–Weber 2001 [13] | 逆命题部分结果 |
| — | 合数 \(W_1\) 密度 0 | Broughan–Luca–Shparlinski 2010 [15] | 仅模 \(n\) 层 |
| — | \(p^a<m<p^{a+1}<2m\Rightarrow w_{mp^b}\not\equiv1\bmod mp^b\) | Hussein 2018 [14, Prop. 1] | \(p\) 奇素数，\(a\ge0,b\ge1\) |
| — | Babbage 单同余 converse 为假；反例 \(16843^2,2124679^2\) | Sondow 2018 [3] | 模 \(n^2\)；不是模 \(n^3\) 反例 |
| — | 两个 Wolstenholme 素数 \(p\)：\(v_p(\binom{3p}{p}-3)=4\)，系数 13064/1871292 | 本报告精确计算（`exact_check_output.txt`） | \(p=16843,2124679\)；有限数值，不是定理 |
| — | \(v_2(\binom{3\cdot2^k}{2^k}-3)=2\)，\(v_3(\binom{3\cdot3^k}{3^k}-3)=4\)（\(\forall k\ge1\)） | 本报告 §5.3 初等证明 | 任意 \(k\)；[已证-本报告推导] |
| (PP) | \(\binom{3p^k}{p^k}\equiv\binom{3p}{p}\pmod{p^6}\) | 本报告 §5.1 由 (39) 推出 | \(p\ge5,k\ge2\)；[已证-本报告推导] |

---

## 9. 结论、缺口与对主项目的建议

1. **结论**：(P) 的素数方向严格已知；converse 是公开 open 问题。没有已发表文献专门研究 (P) 的 converse；TheoremDB P11704 为 Open（2027-01-01 快照），Left to Solve 无 verified solution。
2. **本报告新增的可严格引用结论**：
   - (PP) 与 (PP2)：\(p\ge5\) 时真素数幂反例存在 \(\iff\) 存在素数 \(p\ge5\) 使 \(\binom{3p}{p}\equiv3\pmod{p^6}\)；此时 \(p^2\) 已是反例。
   - \(p=2,3\) 的素数幂全部解决：\(2^k\) 永不通过；\(3^k\) 仅 \(n=3\) 通过。证明见 §5.3。
   - \(p<10^{11}\) 时 R2.H1 成立（依赖 Booker et al. 的已发表搜索 + 本报告对两个 Wolstenholme 素数的精确计算）；故该范围内无素数幂反例。
3. **剩余开放核心**：
   - **素数幂**：只剩 \(p\ge10^{11}\) 时是否可能存在满足 \(\binom{3p}{p}\equiv3\pmod{p^6}\) 的 Wolstenholme 素数（即 R2.H1 在 \(p\ge10^{11}\) 的剩余部分；等价地，R3.H1 的配对逆元和条件是否对所有 \(p\ge128\) 成立）。已知两个都失败（\(v_p=4\)）；现有搜索界 \(10^{11}\) 是硬墙。
   - **混合合数**：R1.H2/H3、R2.H2、R3.H2 均 open。没有已知无穷族反例、没有合数反例上界。社区 \(10^9\) 筛法未评审；本报告未验证。
4. **对主项目证明路线的建议**：
   - 若目标是完整证明 (P)，必须同时解决素数幂障碍（证明 R2.H1，或证明 R3.H1 的配对逆元和条件）与混合合数归约（R2.H2/R3.H2/R1.H2–H3）。素数幂部分已高度结构化：唯一可能反例来自"二阶 Wolstenholme 素数" \(p\)，且 \(p^2\) 就是反例；因此 **若能证明不存在满足 \(\binom{3p}{p}\equiv3\pmod{p^6}\) 的素数 \(p\)，就一举解决所有素数幂**。该条件严格强于"\(p\) 是 Wolstenholme 素数"（后者只要求模 \(p^4\)，这里要求模 \(p^6\)）；目前只检查到 \(10^{11}\)。
   - 对混合合数，公开 R2/R3 的 H2 是自然的"下降"命题。建议 lead 检查 R3 的 `multiples_of_three` 与 R1/R2 的 Kummer 进位归约，确定哪些情形已被 Lean 无条件覆盖（例如 \(3\mid n\)、小 cofactor、某些进位模式），把剩余情形精确列出；本报告仅做文献与静态阅读，未编译 Lean。
   - 若考虑形式化：Jacobsthal 同余 (J)/(39) 是素数幂归约的关键；Mathlib 可能没有现成的高阶 Jacobsthal 定理（社区 notes 称 second-order 未形式化）。R2 的 `primePowerCube` 已用配对逆平方和自行证明所需特例，比直接形式化整套 p-adic Gamma 更现实。
   - 引用时注意：OEIS 是猜想登记，TheoremDB 是状态库，Left to Solve 是未评审社区；三者都不能当证明。社区 notes 里的 \(10^9\) 筛法、\(p\le25000\)、\(500000\) 等数值均未被本报告独立复核；本报告只独立复核了两个 Wolstenholme 素数的精确值。
5. **风险提示**：不要将 Jones 逆命题的已知部分结果误用于 (P)；不要将 \(10^{11}\) 的 Wolstenholme 素数搜索界写成 (P) 的合数反例上界；不要将 Babbage 模 \(n^2\) 的反例（\(16843^2,2124679^2\)）误当成模 \(n^3\) 的反例——它们不通过模 \(n^3\)。

---

## 10. 本目录文件清单

| 文件 | 说明 |
|---|---|
| `REPORT.md` | 本报告 |
| `oeis_A005809.html` | OEIS A005809 内部页快照（含 Detlefs/Bala comment、修订号） |
| `oeis_A005810.html`, `oeis_A224274.html`, `oeis_A352275.html`, `oeis_A391105.html`, `oeis_A109641.html` | 同类 OEIS 条目快照（引用核对） |
| `theoremdb_P11704.json` | TheoremDB API 响应（`snapshot_at 2027-01-01T00:21:47Z`，`public_status`） |
| `lefttosolve_agent.txt` | Left to Solve agent brief（2027-01-01T00:09Z；含 Lean 目标、notes） |
| `oma_R1.lean`, `oma_R2.lean`, `oma_R3.lean` | 公开 reductions 原文（lefttosolve2/open-math-agents 的 `reductions/oeis-a005809.R{1,2,3}.lean`） |
| `sondow_1812.07650.pdf`, `sondow.txt` | Sondow, *Extending Babbage's (Non-)Primality Tests*, arXiv:1812.07650（PDF + pypdf 提取文本） |
| `verify_c3p.py`, `verify_c3p_output.txt` | \(O(p)\) 模乘积计算 \(\binom{3p}{p}\bmod p^7\)；\(p=5,7,16843,2124679\)；小素数幂与提升差 |
| `exact_check_wolstenholme.py`, `exact_check_output.txt` | 用 `math.comb` 精确整数复核 \(p=16843,2124679\)；输出 \(v_p\)、领先系数、模 \(p^7\) 残数 |
| `wp_check.py`, `wp_check_output.txt` | 计算 \(w_p=\binom{2p-1}{p-1}\bmod p^7\)：两个 Wolstenholme 素数均 \(v_p(w_p-1)=4\)；由 (39) 得 \(w_{p^2}\) 通过模 \(m^2\)、不通过模 \(m^3\) |
| `arxiv_2101_11157.html` | Booker–Hathi–Mossinghoff–Trudgian 摘要快照（核对 \(10^{11}\) 界） |

> 备注：本项目早期文件（2026-12-31 生成，如 Meštrović 综述文本、Hussein 文本）位于 `../p-literature/`，本报告已直接阅读并核对；本目录只保留与本次调研直接相关的文件。

---

## 11. 参考文献（含 DOI/URL）

[1] C. Babbage, *Demonstration of a theorem relating to prime numbers*, Edinburgh Philosophical Journal **1** (1819), 46–49.

[2] J. Wolstenholme, *On certain properties of prime numbers*, Quart. J. Pure Appl. Math. **5** (1862), 35–39.

[3] J. Sondow, *Extending Babbage's (Non-)Primality Tests*, arXiv:1812.07650 (2018-12-18), <https://arxiv.org/abs/1812.07650>；正式版：Combinatorial and Additive Number Theory II, Springer Proc. Math. Stat. **220**, Springer, 2017/2018, 269–277, DOI [10.1007/978-3-319-68032-3_19](https://doi.org/10.1007/978-3-319-68032-3_19).

[4] R. Meštrović, *Wolstenholme's theorem: Its Generalizations and Extensions in the last hundred and fifty years (1862–2012)*, arXiv:1111.3057v2 (2011), <https://arxiv.org/abs/1111.3057>. 本报告核对的是 `../p-literature/mestrovic_1111_3057.txt`（arXiv PDF 提取）；未查到正式期刊版本（Crossref 无对应记录）。

[5] J.W.L. Glaisher, *Congruences relating to the sums of products of the first n numbers and to other sums of products*, Q. J. Math. **31** (1900), 1–35.

[6] J.W.L. Glaisher, *On the residues of the sums of products of the first p−1 numbers, and their powers, to modulus p² or p³*, Q. J. Math. **31** (1900), 321–353.

[7] G.S. Kazandzidis, *Congruences on the binomial coefficients*, Bull. Soc. Math. Grèce (N.S.) **9** (fasc. 1) (1968), 1–12.

[8] G.S. Kazandzidis, *On congruences in number theory*, Bull. Soc. Math. Grèce (N.S.) **10** (fasc. 1) (1969), 35–40.

[9] J. Zhao, *Wolstenholme type theorem for multiple harmonic sums*, Int. J. Number Theory **4** (2008), 73–106, DOI [10.1142/s1793042108001146](https://doi.org/10.1142/s1793042108001146).（另：J. Zhao, *Bernoulli numbers, Wolstenholme's theorem, and \(p^5\) variations of Lucas' theorem*, J. Number Theory **123** (2007), 18–26, DOI [10.1016/j.jnt.2006.05.005](https://doi.org/10.1016/j.jnt.2006.05.005).）

[10] C. Helou, G. Terjanian, *On Wolstenholme's theorem and its converse*, J. Number Theory **128** (2008), 475–499, DOI [10.1016/j.jnt.2007.06.008](https://doi.org/10.1016/j.jnt.2007.06.008).

[11] A. Granville, *Arithmetic properties of binomial coefficients I: Binomial coefficients modulo prime powers*, in Organic Mathematics (Burnaby, BC, 1995), CMS Conf. Proc. **20**, AMS, 1997, 253–275；在线版：<https://www.cecm.sfu.ca/organics/papers/granville/paper/binomial/html/binomial.html>（node4 为 Theorem 3 等）.

[12] A.R. Booker, S. Hathi, M.J. Mossinghoff, T.S. Trudgian, *Wolstenholme and Vandiver primes*, Ramanujan J. **58** (2022), 913–941, DOI [10.1007/s11139-021-00438-3](https://doi.org/10.1007/s11139-021-00438-3), arXiv:2101.11157. 摘要原文："no additional Wolstenholme primes exist up to \(10^{11}\)".

[13] V. Trevisan, K.E. Weber, *Testing the converse of Wolstenholme's theorem*, Matemática Contemporânea **21** (2001), 275–286, DOI [10.21711/231766362001/rmc2116](https://doi.org/10.21711/231766362001/rmc2116).（本报告经 [4] §9 核对 Theorem 1；UFRGS 镜像 PDF 本次下载失败。）

[14] S. Hussein, *A note on the converse of Wolstenholme's theorem*, Integers **18** (2018), #A94, <http://math.colgate.edu/~integers/s94/s94.pdf>.（本报告核对 `../p-literature/integers_s94.txt`。）

[15] K.A. Broughan, F. Luca, I.E. Shparlinski, *Some divisibility properties of binomial coefficients and the converse of Wolstenholme's theorem*, Integers **10** (2010), #A41, 485–495, DOI [10.1515/integ.2010.041](https://doi.org/10.1515/integ.2010.041).

[16] R.J. McIntosh, *On the converse of Wolstenholme's theorem*, Acta Arith. **71** (1995), 381–389, DOI [10.4064/aa-71-4-381-389](https://doi.org/10.4064/aa-71-4-381-389).

[17] R.J. McIntosh, E.L. Roettger, *A search for Fibonacci–Wieferich and Wolstenholme primes*, Math. Comp. **76** (2007), 2087–2094, DOI [10.1090/s0025-5718-07-01955-2](https://doi.org/10.1090/s0025-5718-07-01955-2).

[18] V. Brun, J.O. Stubban, J.E. Fjeldstad, R. Tambs Lyche, K.E. Aubert, W. Ljunggren, E. Jacobsthal, *On the divisibility of the difference between two binomial coefficients*, Den 11te Skandinaviske Matematikerkongress (Trondheim, 1949), 42–54, Johan Grundt Tanums Forlag, Oslo, 1952.

[19] OEIS Foundation Inc., *Sequence A005809: a(n) = binomial(3n,n)*, <https://oeis.org/A005809>（内部修订 #277, 2026-12-15；Detlefs comment 2013-03-23；Bala comment 2014-12-28）.

[20] TheoremDB, *P11704: A cubic-modulus primality criterion from binomial(3n,n)*, <https://theoremdb.org/statements/P11704/>；API <https://api.theoremdb.org/v1/statements/P11704>（快照 2027-01-01T00:21:47Z）.

[21] Left to Solve, *A005809: a(n) = binomial(3n,n)*, <https://lefttosolve.com/p/oeis-a005809>；agent brief <https://lefttosolve.com/p/oeis-a005809/agent.txt>（2027-01-01T00:09Z）；公开 reductions 仓库 <https://github.com/lefttosolve2/open-math-agents>（`reductions/oeis-a005809.R{1,2,3}.lean`）.

[22] T.B. Hughes, *Converse of Wolstenholme's Theorem: Prime-Power Elimination for Cofactors \(2\le m\le140\) and Search to \(2\times10^{13}\)*, Math Discoveries, 2026-12-13, <https://mathdiscoveries.org/results/wolstenholme-converse-prime-powers>（未评审、AI-assisted 预印本；Zenodo DOI 10.5281/zenodo.24739839 / 10.5281/zenodo.25616274）.

[23] OEIS Foundation Inc., A005810, A224274, A352275, A391105, A109641, <https://oeis.org/>（各条目快照见本目录 `oeis_*.html`）.

---

*报告完。所有网络内容均为外部资料；本报告未把社区笔记、未评审预印本或有限数值当作定理。*
