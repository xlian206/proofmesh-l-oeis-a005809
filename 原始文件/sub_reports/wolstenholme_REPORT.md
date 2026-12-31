# Wolstenholme 定理逆命题及 C(3n,n) ≡ 3 (mod n³) 的证明技术调研

日期：2026-12-31
任务：研究 Wolstenholme 定理逆命题与类似二项式同余的已知证明技术，寻找可用于
「n>1 时 n³ | C(3n,n)−3 当且仅当 n 为奇素数」合数情形的工具。

---

## 0. 核心结论（先看这里）

1. **文献中没有找到 C(3n,n) 猜想的证明或反例。** OEIS A005809 只记载了 Gary Detlefs
   (2013) 的猜想，以及 Peter Bala (2014) 指出素数方向是 Wolstenholme 型推广
   （Meštrović 综述 §6 的 (35) 式）。检索中没有发现针对 C(3n,n) 的专文。
2. **最接近的逆命题（Jones 猜想 / CWT）仍是公开未解问题**：若 n≥5 且
   C(2n−1,n−1) ≡ 1 (mod n³)，是否必有 n 为素数？目前没有证明，也不知道合数反例。
   因此 C(3n,n) 的完整合数方向**至少和 CWT 一样难**；但本问题有更强的可操作结构
   （见第 3 节），可以把“已核实范围”推进到 300000 并化成几个明确子问题。
3. **本报告最关键的可用结论**（均为可形式化/可验证的命题）：
   - `C(3n,n) = 3·C(3n−1,n−1)`，且
     `C(3n−1,n−1) = ∏_{k=1}^{n−1}(3n−k)/k = (−1)^{n−1}∏_{k=1}^{n−1}(1−3n/k)`。
     这就是把 n³ | C(3n,n)−3 化为一个“调和乘积 ≡ 1”的问题。
   - **Jacobsthal–Kazandzidis 迭代**：p≥5 素数，n = p^e m（p∤m），则
     `C(3n,n) ≡ C(3m,m) (mod p^{3e})`。
     所以 p^{3e} | C(3n,n)−3 **当且仅当** p^{3e} | C(3m,m)−3。
     （p-adic 条件完全归约到去掉 p^e 后的余因子 m。）
   - **素数处展开（已数值验证）**：p≥5 素数时
     `C(3p,p) ≡ 3 − 6p³B_{p−3} (mod p⁴)`。
     因而 v_p(C(3p,p)−3)=3，除非 p 是 Wolstenholme 素数（p | numerator B_{p−3}）；
     p=3 时 v₃(C(9,3)−3)=4。
   - **素数幂的精确归约**：n=p^e（e≥2, p≥5）时，
     `C(3p^e,p^e) ≡ C(3p,p) (mod p^{3e})`，
     故 n=p^e 是解 ⇔ p^{3e} | C(3p,p)−3。
     特别地，n=p² 是反例 ⇔ p⁶ | C(3p,p)−3。
     由展开式，v_p≥5 必要条件为 p² | numerator(B_{p−3})；
     v_p≥6 还需要更高阶条件。已知两个 Wolstenholme 素数 16843、2124679 处
     直接算出 v_p(C(3p,p)−3)=4（不是 ≥6），故 p² 不是反例。
     **这是本问题最硬的障碍**：若要证明对所有素数 p 都有 v_p ≤ 5，等价于排除
     “p⁶ | C(3p,p)−3”的素数，目前无已知方法。
   - **2-adic 引理**：n=2^e ⇒ v₂(C(3n,n)−3)=2（对 e≥1 恒成立），故 2^e 全灭。
   - **3-adic 引理（已验证 n<1500，待一般证明）**：
     - 3 | n 且 n 不是 3 的幂 ⇒ v₃(C(3n,n)−3)=1；
     - n=3^e（e≥1）⇒ v₃(C(3n,n)−3)=4。
     因此所有 n>3 且 3 | n 的合数都失败（4 < 3e 对 e≥2；1 < 3e）。
   - **模 p 障碍（计算观察，尚未证明一般情形）**：对 p≥5 | n，令 m=n/p^{v_p(n)}，
     则 C(3n,n) ≡ C(3m,m) (mod p)（Lucas/Kummer）。数值扫描：
     - 奇数合数 n≤300000：124003 个中 123852 个被某个 p≥5 的
       `C(3n,n) ≢ 3 (mod p)` 直接排除；151 个“幸存者”里，
       除 3 的幂/含因子 3 的数/素数幂之外，只有 **791 = 7·113** 一个混合数；
     - 偶数合数 n≤300000，n 非 2 的幂、3∤n：99982 个**全部**被某个 p≥5 的
       mod p 障碍排除；
     - 这些扫描仅需 Lucas 定理，可秒级复现（脚本见本目录 scan.py / scan2.py / scan_even.py）。
4. **最可行的路线**：见第 5 节。核心是把合数分成
   (a) 3 的倍数（用 3-adic 引理全灭）；
   (b) 2 的幂（用 2-adic 引理全灭）；
   (c) 其余：先找 p≥5 | n 使 C(3n,n) ≢ 3 (mod p)（Kummer 进位/Lucas，数值上几乎全灭）；
   (d) 剩余素数幂 p^e（e≥2）：归约到 p^{3e} | C(3p,p)−3，由 B_{p−3} 与 Wolstenholme
       素数控制；e=2 的潜在反例要求 p⁶ | C(3p,p)−3，**目前是公开难题**。
5. **未证/障碍**：
   - 素数幂 p² 的反例性 ⇔ p⁶ | C(3p,p)−3；排除它需要高阶 Bernoulli/Wolstenholme
     型同余，现有文献只到 Wolstenholme 素数（mod p⁴ / p⁶ 等价条件）层面，
     没有“无素数满足 p⁶ | C(3p,p)−3”的定理；
   - mod p 障碍的“全灭”只是到 3·10⁵ 的计算事实，没有一般证明；
   - 3-adic 引理尚未写出对所有 n 的严格证明（数值到 1500，规律极干净）。

---

## 1. 文献研读

> 说明：Helou–Terjanian 原文在 ScienceDirect 需订阅（本环境只取到 403/paywall），
> 以下关于其结论的表述来自 Meštrović 综述、OEIS A244214 与 Hussein (2018) 的引用；
> McIntosh (1995)、Trevisan–Weber (2001) 的原文也未直接下载，细节同样来自二手引用
> （Meštrović §9、OEIS、mathdiscoveries 的 Lean 项目 README）。Meštrović 综述
> arXiv:1111.3057v2 全文与 Hussein 2018 全文已实际读取并抽取。

### 1.1 Helou–Terjanian, *On Wolstenholme's theorem and its converse*
J. Number Theory 128 (2008), no. 3, 475–499. DOI: 10.1016/j.jnt.2007.06.008
（ScienceDirect PII S0022314X07001771）。

- 证明 CWT 对**许多无限族合数**成立（Meštrović §9 Remark 30 引其 Section 5,
  Propositions 5–7）。Hussein (2018) 的 Corollary 1 指出：Helou–Terjanian
  Proposition 5 的 part 4 是“m < p < 2m 时 n=mp^k 满足 w_n ≠ 1 (mod n)”。
- 给出加强的 Jacobsthal 型同余（Meštrović (41)）：p≥5 素数，m≤n，
  `C(np,mp) ≡ C(n,m) (mod p^s)`，其中 s 是 p 在
  `p³ m(n−m) C(n,m)` 中的幂次；Remark 17 说 p-adic 方法可把模数改进为
  p 在 `p³ mn(n−m) C(n,m)` 中的幂次。
  **对 C(3n,n) 的用途**：取 n→3m, m→m，可把 C(3pm,pm) 与 C(3m,m) 的模 p 幂次
  再提高一个 C(3m,m) 因子；当 p | C(3m,m) 时可能多出 p 的幂次（需小心使用）。
- 他们使用了调和数 H_k 的 p-adic 估值、Kummer 进位、以及按 n 的素因子分解来分类。

### 1.2 McIntosh, *On the converse of Wolstenholme's Theorem*
Acta Arith. 71 (1995), 381–389. DOI: 10.4064/aa-71-4-381-389。

- 定义条件 (C_r)：w_n := C(2n−1,n−1) ≡ 1 (mod n^r)。Jones 猜想即 W₃ 只有素数。
- 穷搜 n<10⁹：
  - W₃ 中无合数；
  - W₂ 中唯一合数是 283686649 = 16843²（16843 是第一个 Wolstenholme 素数）；
  - W₁ 中非素数幂的合数：27173=29·937，2001341=787·2543；另有一个 >10⁹ 的
    16024189487=69239·231433（McIntosh p.385）。
- p² 是 CWT（mod p³）反例 ⇔ p 满足 Wolstenholme 同余 mod p⁶（p.387）。
- 猜想：W₂ 的合数恰好是 Wolstenholme 素数的平方；W₅ 为空。
- **对 C(3n,n) 的迁移**：完全平行的现象——n=p² 是反例 ⇔ p⁶ | C(3p,p)−3。
  McIntosh 的 p²↔p⁶ 思路说明“素数幂障碍”是这类逆命题的共性硬核。

### 1.3 Trevisan–Weber, *Testing the converse of Wolstenholme's theorem*
Matemática Contemporânea 21 (2001), 275–286. DOI: 10.21711/231766362001/rmc2116。
（PDF: lume.ufrgs.br/handle/10183/448；本环境下载超时，只读到二手摘要。）

- CWT 对偶数 n 成立（mod n² 与 mod n³ 都排除）；
- 对 3^k（k≥2）排除；
- 对素数幂 p^k（k≥2, p<2.5·10⁸）排除，方法：同余归约到 p 的幂 +
  Wolstenholme 素数搜索界 + 在 16843、2124679 处检查 mod p⁵；
- 对许多特殊合数族证明 CWT，Hussein 称其“for particular classes”。

### 1.4 Meštrović, *Wolstenholme's theorem: Its Generalizations and Extensions …*
arXiv:1111.3057v2（31 页，2011）。

§6（Ljunggren 与 Jacobsthal 二项式同余）关键公式（已从 PDF 抽取原文）：
- Glaisher：p≥5，`C(np−1,p−1) ≡ 1 (mod p³)`；(35) `C(np,p) ≡ n (mod p³)`。
- Ljunggren (36)：p≥5，m≤n ⇒ `C(np,mp) ≡ C(n,m) (mod p³)`。
- **Jacobsthal–Kazandzidis (37)**：`C(np,mp) ≡ C(n,m) (mod p^t)`，
  t = v_p(p³ n m(n−m)) = 3 + v_p(nm(n−m))。
- (38)：`C(np^a, mp^b) ≡ C(np^{a−c}, mp^{b−c}) (mod p^{3+a+2b−3c})`。
- **(39)**（本文反复使用）：p≥5，a≥1 ⇒
  `C(np^a, mp^a) ≡ C(np^{a−1}, mp^{a−1}) (mod p^{3a})`。
- (41) Helou–Terjanian 加强版（见 1.1）。
- 另引 Robbins (40)、Zhao (42) 等精细化。

§9（CWT 现状）：
- 偶数 n：Trevisan–Weber 证明 w_n ≢ 1 (mod n³)；
- W₂ 的合数只有 16843²（<10⁹）；W₁ 的非素数幂合数 27173、2001341；
- Broughan–Luca–Shparlinski, *Some divisibility properties of binomial coefficients
  and the converse of Wolstenholme's theorem*, Integers 10 (2010), A41, 485–495：
  W₁ 中合数集合的渐近密度为 0；
- Jones 猜想（即 CWT）至今公开未解。

### 1.5 Hussein, *A note on the converse of Wolstenholme's theorem*
Integers 18 (2018), #A94（多种 A94，全文已读）。

- 用 Kummer 定理：若 p^a < m < p^{a+1} < 2m（a≥0），则对任意 b≥1，
  n = m p^b 满足 w_n ≡ 0 (mod p)（因为 m+m 在 p 进制有进位），
  从而 w_n ≠ 1 (mod n)。这给出了 CWT 的一整类无限族，推广了
  Helou–Terjanian Proposition 5 part 4。
- 推论：q<p<2q 为相邻素数时 n=pq 满足 CWT；对相邻素数乘积全部成立。
- **对 C(3n,n) 的迁移**：把“2m 进位”换成“2m+m=3m 进位”，即得本文第 3.4 节的
  carry 引理；见 3.4。

### 1.6 OEIS 与 Lean 项目

- OEIS **A244214**：a(n)=C(2c−1,c−1) mod c³（c 为第 n 个合数）。注释明说：
  “A counterexample to CWT must have a(n)=1. No such counterexample is known…”
  并引 Helou–Terjanian、McIntosh、Trevisan–Weber、Wikipedia。交叉引用
  **A228562**（合数 k 非素数幂且 C(2k−1,k−1)≡1 mod k）与 A088164（Wolstenholme 素数）。
- **A005809**（C(3n,n)）：Detlefs 2013 猜想 + Bala 2014 注记 “a(p)=C(3p,p)≡3
  (mod p³) for odd prime p is a known generalization of Wolstenholme's theorem. See
  Mestrovic, Section 6, equation 35.”
- GitHub **mathdiscoveries/wolstenholme-converse-prime-powers**（Tyler B. Hughes）：
  Lean 4 + Mathlib 形式化 CWT 的 prime-power reductions 与 cofactor 2≤m≤140 的排除；
  README 详细整理 McIntosh、Trevisan–Weber、Meštrović 的结果，并说明 CWT 仍 open。
  方法学（把 n 分解成 p^e m，用 Jacobsthal 型同余、Kummer、模 p⁵/p⁶ 检查）可借鉴。

### 1.7 结论：没有现成的 C(3n,n) 定理

检索 `"C(3n,n)" mod n^3`、`binom(3n,n) prime`、A005809、Detlefs 等，均无专文；
仅有 OEIS 猜想与“素数方向”注记。因此合数方向必须自己移植/证明。

---

## 2. 可直接移植的定理与工具（汇总）

| 工具 | 陈述 | 对 C(3n,n) 的用途 |
|---|---|---|
| 恒等式 | C(3n,n)=3C(3n−1,n−1) | 把 −3 化为乘积−1 |
| 乘积展开 | C(3n−1,n−1)=∏_{k=1}^{n−1}(3n−k)/k = (−1)^{n−1}∏(1−3n/k) | 调和数/p-adic 分析 |
| Glaisher | p≥5 ⇒ C(np−1,p−1)≡1 (mod p³) | 素数方向（n=3） |
| Ljunggren | C(np,mp)≡C(n,m) (mod p³) | e=1 归约 |
| Jacobsthal–Kazandzidis | C(np,mp)≡C(n,m) (mod p^{3+v_p(nm(n−m))}) | p 幂次归约 |
| (39) | C(np^a,mp^a)≡C(np^{a−1},mp^{a−1}) (mod p^{3a}) | 素数幂归约 |
| Helou–Terjanian (41) | 模 p^{3+v_p(...C(n,m))} | 加强归约（可选） |
| Kummer | v_p(C(3n,n))=n+2n 在 p 进制的进位数 | mod p 快速排除 |
| Lucas | C(3n,n)≡∏C((3n)_i,n_i) (mod p) | mod p 障碍计算 |
| Wolstenholme/Glaisher 调和式 | H_{p−1}≡−(p²/3)B_{p−3} (mod p³)，H^{(2)}≡(2p/3)B_{p−3} (mod p²)，H^{(3)}≡−(6p²/5)B_{p−5} (mod p³) | 展开 C(3p,p) |
| Hussein Kummer 族 | p^a<m<p^{a+1}<2m ⇒ p | w_{mp^b} | 推广为 3m 进位族（3.4） |

---

## 3. 对 C(3n,n) 的推导与验证

### 3.1 素数方向（已知，且任务节点已验证）

对 n=p 奇素数：C(3p,p)−3 = 3(C(3p−1,p−1)−1)。
- p=3：C(9,3)−3=81=3⁴，成立。
- p≥5：C(3p−1,p−1)=∏_{k=1}^{p−1}(1−3p/k)。
  展开 mod p³：
  `∏(1−x_k) ≡ 1 − 3p H₁ + (9p²/2)(H₁²−H₂) (mod p³)`。
  H₁≡0 (mod p²)，H₂≡0 (mod p)，故第二项 v≥3，第一项 v≥3，
  故乘积 ≡1 (mod p³)，即 C(3p,p)≡3 (mod p³)。
  （也可直接用 Glaisher (35)：C(3p,p)≡3 mod p³。）
- 这正是 Mestrovic §6 (35) 取 n=3 的特例（Bala 注记所指）。

### 3.2 关键 p-adic 归约（定理 A，可由 (39) 严格证明）

**定理 A**：p≥5 素数，n=p^e m，p∤m，e≥1。则
`C(3n,n) ≡ C(3m,m) (mod p^{3e})`。
从而 `p^{3e} | C(3n,n)−3 ⇔ p^{3e} | C(3m,m)−3`。

证明：对 a=e,e−1,…,1 用 (39)（取 N=3m, M=m）：
C(3p^a m,p^a m) ≡ C(3p^{a−1}m,p^{a−1}m) (mod p^{3a})。
这些同余的模数最小为 p³、最大为 p^{3e}，合并即得 mod p^{3e}（因为各步模数都是
p 的幂，lcm = p^{3e}）。∎

**推论 B**：n 是原猜想的解 ⇒ 对每个 p≥5 | n，令 m=n/p^{v_p(n)}，
有 p³ | C(3m,m)−3。特别地，若 p | C(3m,m)（等价 p | C(3n,n)），则
C(3n,n)−3 ≡ −3 ≢ 0 (mod p)（p≥5），立刻失败。

### 3.3 素数 p 处 C(3p,p) 的模 p⁴ 展开（定理 C，已数值验证）

**定理 C**：p≥5 素数，
`C(3p,p) ≡ 3 − 6p³ B_{p−3} (mod p⁴)`。

推导：C(3p,p)=3∏_{k=1}^{p−1}(1−3p/k)。
记 H_j = H_{p−1}^{(j)} = ∑_{k=1}^{p−1} k^{−j}。
- e₁ = 3p H₁：由 Glaisher H₁ ≡ −(p²/3)B_{p−3} (mod p³) ⇒ e₁ ≡ −p³B_{p−3} (mod p⁴)。
- e₂ = (9p²/2)(H₁²−H₂)：H₁² v≥4 ⇒ p²H₁² v≥6；H₂≡(2p/3)B_{p−3} (mod p²) ⇒
  e₂ ≡ −(9p²/2)·(2p/3)B_{p−3} = −3p³B_{p−3} (mod p⁴)。
- e₃ = (27p³/6)(H₁³−3H₁H₂+2H₃)：p≥7 时 H₃≡−(6p²/5)B_{p−5} (mod p³) 给 v≥5；
  p=5 可单独验证。更高 e_j 的 v≥6。
于是 ∏ ≡ 1 + p³B_{p−3} − 3p³B_{p−3} = 1 − 2p³B_{p−3} (mod p⁴)，
乘 3 得 C(3p,p) ≡ 3 − 6p³B_{p−3} (mod p⁴)。∎
（注：e₁ 的符号：C−3=3(−e₁+e₂−e₃+…)；−e₁=+p³B，e₂=−3p³B，合计 −2p³B。）

**数值验证**（本目录已跑）：p=5,7,11,13,17,19,23 全部满足
`(C(3p,p)−3) mod p⁴ = (−6p³B_{p−3}) mod p⁴`。
例如 p=5：B₂=1/6，−6·125/6=−125≡500 (mod 625)，C(15,5)−3=3000≡500。✓

**推论 C1**：v_p(C(3p,p)−3)=3 ⇔ p ∤ numerator(B_{p−3})（p 不是 Wolstenholme 素数）；
若 p 是 Wolstenholme 素数，则 v_p≥4。
p=3 时 v₃(C(9,3)−3)=4。

### 3.4 Kummer/Lucas 的 mod p 障碍 + carry 引理

对 p≥5 | n，写 n=p^e m（p∤m）。由于 base-p 数字只是移位 e 位，
- Kummer：v_p(C(3n,n)) = v_p(C(3m,m)) = 把 m 与 2m 在 p 进制相加的进位数；
- Lucas：C(3n,n) ≡ C(3m,m) (mod p)。

**carry 引理（Hussein 型，可直接证明）**：若把 m 与 2m 在 p 进制相加有进位
（即 v_p(C(3m,m))≥1），则 C(3m,m)≡0 (mod p)，从而对 p≥5 | n，
C(3n,n)−3 ≡ −3 ≢ 0 (mod p)，故 n 立刻不是解。
（因为 p^{3e} ∤ C−3 只需 mod p 就够。）

**显式判别**：设 q=p^{a+1}，p^a ≤ m < p^{a+1}（a=floor(log_p m)，m<q）。
把 m 与 2m 相加在 p 进制**有进位**当且仅当
`m ∈ [q/3, q/2) ∪ [2q/3, q)`（整数边界按实际进位修正）。
- 若 m<q/2：2m<q，3m≥q ⇔ m≥q/3；
- 若 m≥q/2：写 2m=q+r (0≤r<q)，m+2m=q+(m+r)，m+r≥q ⇔ 3m≥2q ⇔ m≥2q/3。
因此只要某个 p≥5 | n 的余因子 m_p 落入上述区间，就得到一步到位的 mod p 反证。
这是 Hussein (2018) 命题的直接 3 倍版本（Hussein 处理 m+2m 即 2m 与 m 的进位；
这里同一件事，因为 C(3m,m) 的 Kummer 进位正是 m 与 2m；2m 与 m 当然相同）。
> 注意：Hussein 处理 w_m 用 m+(m)=2m；这里是 C(3m,m) 用 m+2m=3m，仍是“m 与 2m”。

**注意（重要修正）**：当 m 很大时，不能把 C(3m,m) 的模 p 条件简化为
“p | H_{m−1}”。原因是 k 遍历到 m−1 可能含 p 的倍数，且 mod p 展开中
H₂、H₃… 项都参与。只有 m<p（此时 1,…,m−1 都是 p-adic 单位）时可用调和展开
（见 3.6）。mod p 条件一律以 Lucas 计算为准。

### 3.5 素数幂（定理 D）

**定理 D**：p≥5，e≥2。则
`C(3p^e,p^e) ≡ C(3p,p) (mod p^{3e})`。
证明：对 a=e,e−1,…,2 用 (39)（N=3, M=1）：
C(3p^a,p^a) ≡ C(3p^{a−1},p^{a−1}) (mod p^{3a})，最小模数 p^6；
合并得 mod p^{3e}（e=2 时正好 p^6；e≥3 时最大模 p^{3e}）。∎

**推论 D1**：对 e≥2，n=p^e 是解 ⇔ p^{3e} | C(3p,p)−3。
- e=2：⇔ p⁶ | C(3p,p)−3；
- e≥3：⇔ v_p(C(3p,p)−3) ≥ 3e ≥ 9。
- 所有素数幂 p^e（e≥2, p≥5）都不是解，**等价于**
  `v_p(C(3p,p)−3) ≤ 5 对所有素数 p 成立`。
  因为若 v_p≤5，则 e≥2 时 3e≥6>v_p，必不整除；
  若某 p 有 v_p≥6，则 n=p² 就是反例。

**推论 D2（必要条件）**：若 v_p(C(3p,p)−3) ≥ 5（特别地若 ≥6），
则由 3.3 的展开，p 必须是 Wolstenholme 素数（p | B_{p−3}）；
进一步，写 B_{p−3} = p·b (mod p²)，p⁴ 项系数为 −6b（推导：H₁≡−(p²/3)B，
H₂≡(2p/3)B；e₁+e₂ 在 mod p⁵ 的 p⁴ 系数相加得 −6b），
故 v_p≥5 ⇒ p | b ⇔ **p² | numerator(B_{p−3})**。
（v_p≥6 还需更高阶条件，涉及 H₃、H₄、B_{p−5} 等。）
因此：**任何素数幂反例（特别 p²）都要求 p² | numerator(B_{p−3})（及更强的 p⁶ 条件）。**

**定理 E（已知 Wolstenholme 素数的计算）**：对 p=16843 和 p=2124679，
用乘积 `∏_{k=1}^{p−1}(1−3p/k) mod p⁷` 直接算出
`v_p(C(3p,p)−3) = 4`（不是 5、6、7）。
故 n=16843²、2124679² **不是**反例；且对 p<10⁹（已知仅这两个 Wolstenholme
素数；McIntosh–Roettger 2007 验到 10⁹），所有素数幂 p^e（e≥2）均失败。
（脚本 wp.py；p=2124679 用时约 4.5 s。）

### 3.6 m<p 时的 p³ 判别（可选的细化工具）

当 p≥5 且 1≤m<p（此时 p∤m，且 1,…,m−1 均为 p-adic 单位）：
`C(3m,m)−3 = 3(∏_{k=1}^{m−1}(1−3m/k) − 1)`。
在 p-adic 展开（H_j=H_{m−1}^{(j)}）：
`∏ = 1 − 3mH₁ + (9m²/2)(H₁²−H₂) − (27m³/6)(H₁³−3H₁H₂+2H₃) + …`
因此 **p³ | C(3m,m)−3** 当且仅当（mod p³）
`−9mH₁ + (27m²/2)(H₁²−H₂) − (27m³/2)(H₁³−3H₁H₂+2H₃) + … ≡ 0 (mod p³)`；
模 p 的判别为整个乘积 ≡1 mod p，**不能**只取 H₁。
若额外已知 p | H₁（mod p 下 H₁≡0），则模 p³ 条件化为
`H₁ − (3m/2)(H₁²−H₂) ≡ 0 (mod p³)` 且 p|H₁。
该式对“p 远大于 m”的混合数（最大素因子情形）可用于手工/符号分析；
但一般 m 仍需 Lucas 或直接计算。

### 3.7 2-adic 引理（定理 F，可严格证明）

**定理 F**：n=2^e（e≥1）⇒ v₂(C(3n,n)−3)=2。

证明：C(3n,n)−3=3(C(3n−1,n−1)−1)，
C(3n−1,n−1)=∏_{k=1}^{n−1}(3n−k)/k = −∏_{k=1}^{n−1}(1−3n/k)（n−1 奇数）。
- e=1：n=2，C(5,1)=5，C(6,2)−3=12，v₂=2。
- e≥2：考察 ∏(1−3n/k) mod 8。3n/k 的 2-adic 估值 = e−v₂(k)。
  - v₂(k)=e−1：仅 k=n/2，因子 1−6=−5≡3 (mod 8)；
  - v₂(k)=e−2：k=n/4, 3n/4（若 e≥2），因子 1−12≡5、1−4≡5，乘积 ≡1 (mod 8)；
  - v₂(k)≤e−3：3n/k 被 8 整除，因子 ≡1 (mod 8)。
  故 ∏ ≡3 (mod 8)，C(3n−1,n−1)=−∏≡5 (mod 8)，
  C(3n,n)≡15≡7 (mod 8)，C−3≡4 (mod 8)，v₂=2。∎
（数值：e=1..15 全部 v₂=2，见验证脚本。）

### 3.8 3-adic 引理（定理 G，数值强证据，待完整证明）

**定理 G（数值验证 n<1500，模式极干净）**：
- 若 3 | n 且 n 不是 3 的幂 ⇒ v₃(C(3n,n)−3)=1；
- 若 n=3^e（e≥1）⇒ v₃(C(3n,n)−3)=4。
（验证：n<1500 中 3|n 的样本逐类统计：非纯幂全部 v₃=1（共 493 个），
纯幂 e=1..6 全部 v₃=4；无例外。）

证明思路（待补细节）：
- 3|n 时 3n 的 base-3 最低位为 0，而 n 在位置 e=v₃(n) 有非零数字、
  (3n) 在该位置为 n 在 e−1 位 =0 ⇒ Lucas 给出 3 | C(3n,n)，故 C−3≡0 mod 3。
- 对 3∤m 的 n=3m，写 C(3n−1,n−1) 的乘积并按 k 是否为 3 的倍数分组
  （3n−k 与 k 的 3-adic 估值同阶抵消），可得乘积 ≡1 mod 3 但 ≢1 mod 9，
  从而 v₃(C−3)=1；对 n=3^e 归纳可得 v₃(C−3)=4。
（细节需在 Lean/纸上补齐；见第 6 节建议。）

**推论 G1**：所有 n>3 且 3 | n 的合数都不是解：
- v₃(n)=e≥1；若 n 不是 3 的幂，v₃(C−3)=1 < 3e；
- 若 n=3^e，e≥2，v₃(C−3)=4 < 3e。
（n=3 是素数，属“if”方向，v₃=4≥3。）

### 3.9 已验证的数值事实（复现脚本见本目录）

1. **素数**：5≤p<600 全部 v_p(C(3p,p)−3)=3；p=3 为 4。
2. **素数幂**：p=16843, 2124679 处 v_p(C(3p,p)−3)=4（mod p⁷ 精确计算）；
   p=5,7 的 p²,p³ 数值与“归约到 C(3p,p)”一致（v₅=v₇=3）。
3. **2 的幂**：e=1..15，v₂(C(3·2^e,2^e)−3)=2。
4. **3 的倍数**：n<1500，v₃ 分布见 3.8。
5. **mod p 障碍扫描**（Lucas；p≥5）：
   - 奇数合数 2≤n<300000：共 124003 个，其中 123852 个存在 p≥5 | n 使
     C(3n,n) ≢ 3 (mod p)（直接排除）；151 个幸存者中，
     129 个含因子 3（由 3-adic 引理排除），其余为素数幂或 791；
     3∤n 且非素数幂的幸存者**只有 791=7·113**。
   - 偶数合数 n<300000，非 2 的幂、3∤n：99982 个全部被 mod p 障碍排除。
   - 791：v₇(C−3)=v₁₁₃(C−3)=1（直接精确计算），故在 7³ 与 113³ 都失败。
   - 样例：n=815=5·163：v₅=3（5³ 通过），但 v₁₆₃=0（163 处失败）；
     n=955=5·191：v₅=4，v₁₉₁=0；n=274=2·137：v₂=3（2-adic 通过），v₁₃₇=0；
     n=1771=7·11·23：v₁₁=3，v₇=v₂₃=0。
6. **精确解**：n<1500（及幸存者精确检验到 15000）满足 n³ | C(3n,n)−3 的只有奇素数
   （与 BRIEF 一致；本报告未发现反例）。

---

## 4. 目前能严格证明到哪一步

**已可严格证明（或由已知定理直接推出）**：
- 素数方向：所有奇素数 p 满足 p³ | C(3p,p)−3（p=3 直接；p≥5 由 Glaisher/Wolstenholme）。
- **定理 A**（p-adic 归约到余因子 m）：由 (39) 迭代。
- **定理 C**（C(3p,p)≡3−6p³B_{p−3} mod p⁴）及推论 C1。
- **定理 D**（素数幂归约 C(3p^e,p^e)≡C(3p,p) mod p^{3e}，e≥2）及 D1、D2。
- **定理 E**：p=16843, 2124679 处 v_p(C(3p,p)−3)=4（数值精确；可作为计算引理）。
- **定理 F**：n=2^e ⇒ v₂=2。
- **carry 引理**（充分条件族）：若某 p≥5 | n 的余因子 m 满足
  m∈[q/3,q/2)∪[2q/3,q)，q=p^{⌊log_p m⌋+1}，则 n 不是解。
- **3-adic 引理**若补全证明，则所有 3|n（n>3）全灭。

**依赖计算/尚未一般证明**：
- 奇数 3-free 合数（非素数幂、非 791）的 mod p 障碍全灭：验到 3·10⁵。
- 偶数 3-free 非 2 幂的 mod p 障碍全灭：验到 3·10⁵。
- 3-adic 引理的一般证明。
- 791 已精确排除；更大的 3-free 混合幸存者可能在 3·10⁵ 之外出现（未搜）。

**公开难题（真正的障碍）**：
- 排除素数幂 n=p² 反例 ⇔ 证明对所有素数 p，p⁶ ∤ C(3p,p)−3
  ⇔ 至少排除 p² | numerator(B_{p−3})（必要）并再验 mod p⁶。
  这与 Wolstenholme 素数/高阶不规则对问题同型；目前没有定理保证这样的 p 不存在。
  若存在 p 使 p⁶ | C(3p,p)−3，则猜想本身被 n=p² 推翻。

---

## 5. 最可行证明路线（建议）

### 路线 I（完整证明的骨架，条件性）

**目标**：∀ n>1 合数 ⇒ n³ ∤ C(3n,n)−3。

按 n 分类：

**Step 1：3 | n。**
- n=3^e（e≥2）：由 3-adic 引理 v₃=4 < 3e ⇒ 失败。
- 否则 v₃=1 < 3e ⇒ 失败。
→ 只需证明 3-adic 引理（定理 G）。这是最值得先形式化的部分（全初等，只涉及乘积与 3-adic 估值）。

**Step 2：2 | n，3∤n。**
- n=2^e：定理 F，v₂=2 < 3e ⇒ 失败。
- n=2^e m（m>1 奇，3∤m）：用扫描/理论上证明存在 p≥5 | n 使
  C(3n,n) ≢ 3 (mod p)。此时 p | n 且 p^{3e} | n³，但 C−3 不被 p 整除 ⇒ 失败。
  数值上 99982/99982 全成立（n<300000）。可先尝试用“最大素因子 + m_p 落在
  carry 区间或 mod p 直接不等于 3”来证明；carry 引理覆盖其中大部分。

**Step 3：n 奇，3∤n，非素数幂。**
- 目标：∃p≥5 | n 使 C(3n,n) ≢ 3 (mod p)（mod p 障碍）。
- 数值上除 791 外全部成立（n<300000）；791 已由 v₇=v₁₁₃=1 排除。
- 若不能证明全称，可退而用 carry 引理覆盖显式区间族（Hussein 型无限族），
  剩下的做计算/有限分类。

**Step 4：n=p^e（p≥5, e≥2）。**
- 定理 D：n 是解 ⇔ p^{3e} | C(3p,p)−3。
- 对非 Wolstenholme 素数 p：定理 C 给 v_p(C(3p,p)−3)=3，故 e≥2 时 3<3e ⇒ 失败。
- 对 Wolstenholme 素数 p（p | B_{p−3}）：需要 v_p(C(3p,p)−3) < 3e；
  e≥2 最坏是 e=2，即只需 v_p ≤ 5。
  * 若 p² ∤ B_{p−3}：由推论 D2，v_p=4 ⇒ 失败。
  * 若 p² | B_{p−3}：必须再算 mod p⁶；若碰巧 p⁶ | C(3p,p)−3，则 n=p² 是反例！
  * 已知 p=16843, 2124679：v_p=4 ⇒ 失败。
- **结论**：在“不存在素数 p 使 p⁶ | C(3p,p)−3”这一假设下，素数幂全部排除；
  与 Step 1–3（若成立）合并即得完整猜想。

### 路线 II（不依赖未证 mod p 全称障碍的“结构化”证明）

把 n 写成 p^e m，直接对每个 p | n 研究 p^{3e} | C(3m,m)−3。
- 若 p 较大、m 落在 carry 区间 ⇒ 一步排除（carry 引理）。
- 若 m < p（最大素因子且 n < p² 的情形）：用 3.6 的调和展开 mod p³；
  或者用界：若 p > (C(3m,m)−3)^{1/3} 则 p³ ∤ 自动成立（可处理大部分 m 小的情形）。
- 若 m ≥ p：则 m 自己含较小素因子，可递归/对最小素因子做 Jacobsthal 分析；
  结合 Helou–Terjanian 的无限族方法。
这条路线更接近 CWT 文献里“证明对某些无限族成立”的做法；能给出可形式化的
无限族定理，但想覆盖所有合数仍需解决“大 m、无进位”的角落。

### 路线 III（寻找反例/否证）

若存在素数 p 使 p⁶ | C(3p,p)−3，则 n=p² 立刻是反例。
- 已知仅两个 Wolstenholme 素数 <10⁹，且 v=4 ⇒ 无 p² 反例 <10⁹。
- 可计算搜索：对 Wolstenholme 素数（或先找 p² | B_{p−3} 的素数）检查 mod p⁶。
  若找到 p²|B_{p−3}，再算 p⁶ | C(3p,p)−3 是否成立。
- 另一个方向：3-free 混合幸存者 791 失败；但若某 n=pq 满足 C(3n,n)≡3 mod p³
  且 mod q³（p,q 都大），则可能成为反例；目前扫描 n<300000 没有。

---

## 6. 障碍与建议下一步

### 6.1 关键障碍

1. **素数幂 p² 障碍（最硬）**：
   n=p² 是反例 ⇔ p⁶ | C(3p,p)−3。
   由 C(3p,p)−3 的展开，主导项为 −6p³ B_{p−3}；若 p 为 Wolstenholme 素数，
   写 B_{p−3}=p·b，则 p⁴ 项为 −6b p⁴；
   故 p⁶ 整除至少要求 p² | numerator(B_{p−3}) 且更高阶项抵消。
   现有 Wolstenholme 素数研究只知两个素数 p | B_{p−3}（到 10⁹），
   没有“不存在 p²|B_{p−3}”或“不存在 p⁶|...”的定理。
   **若猜想为真，它蕴含一个关于 Bernoulli 数分子平方整除性的强结论；短期无法在 Lean 中无条件证明。**
   建议 lead 在报告中明确：节点 _3 若要求全称，必含此公开难题；可把“素数幂部分”
   单独列为 conditional on `∀ p prime, v_p(C(3p,p)−3) < 6`，或先用可计算范围
   （p<10⁹）作为已验事实，避免把不可证部分说成已解决。

2. **mod p 全称障碍**：
   “除 791 外，3-free 非素数幂合数总有 p | n 使 C(3n,n) ≢ 3 mod p”
   仅有 3·10⁵ 计算证据。证明它需要理解 Lucas 乘积 ∏C(3m_i,m_i) mod p；
   当 p 大、m 小时它退化为一个固定整数 C(3m,m)−3 的素因子问题（如 791=7·113
   来自 113 | C(21,7)−3=3·7³·113），本质上与“大素因子整除固定二项式−3”相关，
   难以用统一初等方法控制。可尝试：
   - 选取 p 为 n 的最大素因子，m=n/p^e；若 m 小，用计算/界；若 m 大，
     用 carry 引理或 p 的较小余因子；
   - 用 Helou–Terjanian 的无限族条件（如 p^a<m<p^{a+1} 与 2m、3m 的相对位置）
     给出可证明的覆盖族，再有限检查余下情形。

3. **3-adic 引理的一般证明**：数值上极干净，但需要处理 ∑1/k 中 k 为 3 的倍数的
   消去；建议用与 Trevisan–Weber 处理 2-adic/3 的幂相同的配对/估值归纳。

4. **文献可得性**：Helou–Terjanian、McIntosh、Trevisan–Weber 原文未取到全文
   （付费/网络超时），其 Propositions 5–7 的确切条件、Trevisan–Weber 的
   even/3^k/prime-power 证明细节只能从二手引用转述；若需精确引用，建议由有
   ScienceDirect/Acta Arith 访问的渠道补读。

### 6.2 建议下一步（给 lead / 形式化）

1. **立即可形式化（不依赖难题）**：
   - `C(3n,n) = 3*C(3n−1,n−1)`；
   - `C(3n−1,n−1)=∏(3n−k)/k` 与 mod p³ 展开；
   - 素数方向（可能已有节点 `_1`）；
   - Jacobsthal (39) 的 e=1、e=2 特例（或直接引用 Mathlib/自证初等版本）⇒ 定理 A/D；
   - 2-adic 引理（定理 F）和 3-adic 引理（定理 G，待补一般证明）；
   - carry 引理 + 显式区间（可作为无限族定理）。
2. **数值/条件性结论**：
   - 把“所有 p<10⁹ 的素数幂 p^e（e≥2）失败”作为已计算事实写入报告
     （依据：p<10⁹ 仅两个 Wolstenholme 素数，且 v=4；其余 v=3）；
   - 把“n<300000 的 mod p 障碍扫描”作为计算证据，不作为证明。
3. **未解核心**：
   - 若要无条件证明节点 `_3`，必须解决
     (i) 素数 p 的 p⁶ | C(3p,p)−3 排除（至少 p²|B_{p−3} 排除），
     (ii) mod p 全称障碍；
     这两个都超出目前文献技术，属于公开难题级别。建议按“条件性定理 / 部分族 /
     已验范围”向用户和 ProofMesh 如实报告，不宣称完整证明。
4. 若允许计算资源：可对 Wolstenholme 素数候选（或 p 使 p²|B_{p−3} 者）算
   v_p(C(3p,p)−3) 到 p⁶/p⁷；当前已做 16843、2124679（均 v=4）。
   若找到 p²|B_{p−3} 的素数，立即检查是否 v_p≥6；若是，则 n=p² 是反例。

---

## 7. 本目录文件

- `REPORT.md`：本报告。
- `mestrovic.pdf` / `mestrovic.txt`：arXiv:1111.3057v2 全文及抽取文本（§6、§9 已核对）。
- `s94.pdf` / `s94.txt`：Hussein, Integers 18 (2018) #A94 全文及抽取文本。
- `scan.py`：奇数合数 mod p 扫描（N=50000，可改 N）。
- `scan2.py`：奇数合数 mod p 扫描（N=300000）；输出 124003/123852/151、唯一 3-free 混合幸存者 791。
- `scan_even.py`：偶数合数扫描（N=300000，非 2 幂、3-free）；输出 99982/99982 全灭。
- `wp.py`：对给定素数 p 计算 v_p(C(3p,p)−3)（mod p⁷）；已在 16843、2124679 上运行，结果均为 4。

## 8. 关键参考

1. C. Helou, G. Terjanian, *On Wolstenholme's theorem and its converse*, J. Number Theory 128 (2008) 475–499. DOI 10.1016/j.jnt.2007.06.008.
2. R. J. McIntosh, *On the converse of Wolstenholme's Theorem*, Acta Arith. 71 (1995) 381–389. DOI 10.4064/aa-71-4-381-389.
3. V. Trevisan, K. E. Weber, *Testing the converse of Wolstenholme's theorem*, Mat. Contemp. 21 (2001) 275–286. DOI 10.21711/231766362001/rmc2116.
4. R. Meštrović, *Wolstenholme's theorem: Its Generalizations and Extensions in the last hundred and fifty years (1862–2012)*, arXiv:1111.3057v2.
5. S. Hussein, *A note on the converse of Wolstenholme's theorem*, Integers 18 (2018) #A94.
6. K. A. Broughan, F. Luca, I. E. Shparlinski, *Some divisibility properties of binomial coefficients and the converse of Wolstenholme's theorem*, Integers 10 (2010) A41, 485–495.
7. OEIS A005809, A244214, A228562, A088164.
8. T. B. Hughes, `mathdiscoveries/wolstenholme-converse-prime-powers`（Lean 4 formalization README，2025/2026）.
