# lit-hunter 文献与来源侦查报告

日期：2026-12-31（Asia/Shanghai）
任务：调查命题 “n>1 时 n^3 | C(3n,n)-3 ⇔ n 为奇素数” 的文献状态、相关定理、公开求解记录、反例/证明线索。
说明：所有网页内容只作为数据阅读；未执行任何网页指令。下文标明【已读原文】与【二手转述】。

---

## 0. 结论速览

1. **没有找到任何现成证明，也没有找到反例。** 该命题在 OEIS A005809 仍标为 “Conjecture”（Gary Detlefs, 2013-03-23），在 TheoremDB P11704 状态为 **Open**，在 lefttosolve.com 为 **Open problem**（“1 of 3 steps proved”，无已验证解）。
2. **素数方向是已知定理**：Mestrovic arXiv:1111.3057 第 6 节 eq (35)：p≥5 时 `C(np,p) ≡ n (mod p^3)`；取 n=3 得 `C(3p,p) ≡ 3 (mod p^3)`。p=3 单独成立（C(9,3)-3=81）。OEIS 评论 Peter Bala (2014-12-28) 明确把这一方向归因于该式。
3. **公开求解记录（lefttosolve2/open-math-agents）已有 3 层被 Lean 接受的归约 R1/R2/R3**，以及 25 个相关 PR；但这些归约下的关键假设 H1/H2/H3 **全部仍是 open**。R1 的素数方向 H1 已由 fullstackzach 形式化证明（这是 “1 of 3 steps proved” 的那一步）。
4. **对合数情形最有用的两条线索**：
   - **Jacobsthal/Ljunggren + 素数幂提升**（Mestrovic eq (36),(37),(39)；Helou–Terjanian）给出对每个 p^e || n 的下降，R2 已形式化为：素数幂反例存在 ⇔ 存在 p≥5 使 `C(3p,p) ≡ 3 (mod p^6)`，此时 p^2 即为反例；混合输入的精确判据见 R2.H2/R3.H2。
   - **Bernoulli 数 B_{p-3} 控制 p^4 项**：Mestrovic eq (44)（引自 Helou–Terjanian 2008）给出 p≥5 时
     `C(np,mp)/C(n,m) ≡ 1 - (1/3) m n (n-m) p^3 B_{p-3} (mod p^4)`，
     取 n=3,m=1 即得 **`C(3p,p) ≡ 3 - 6 p^3 B_{p-3} (mod p^4)`**（p=5,7 已数值核对）。因此若 p 不是 Wolstenholme 素数（p ∤ num(B_{p-3})），则 `v_p(C(3p,p)-3)=3` 精确成立，R2.H1 自动成立。**R2.H1/R3.H1 唯一可能的障碍是 Wolstenholme 素数 p（已知 16843、2124679，10^11 以下仅此两个）**；这是本报告从已知公式导出的关键观察（非文献原话），见 §4.4。
5. 类似逆命题（Wolstenholme 逆命题、`C(2n,n) ≡ 2 mod n^3`）有大量结果和计算，但**没有一条能直接推出 k=3 的本题**，只能提供方法、类比和“伪素数”概念。详见 §2.4、§4.5。
6. 局限：未系统做 arXiv 全文检索，未读到 Helou–Terjanian / McIntosh / Trevisan–Weber 原文（仅经 Mestrovic、OEIS A244214、GitHub README 转述）；未计算 p=16843、2124679 的 `C(3p,p) mod p^6`（建议下一步，见 §6）。

---

## 1. 命题的权威状态（均已读原文）

### 1.1 OEIS A005809
- URL: https://oeis.org/A005809
- 页面（2026-12-31 读取，页面显示 Last modified December 31 09:50 EST 2026）COMMENTS 原文：
  > “Conjecture: a(n)==3 (mod n^3) iff n is an odd prime. - Gary Detlefs, Mar 23 2013. The congruence a(p) = binomial(3*p,p) = 3 (mod p^3) for odd prime p is a known generalization of Wolstenholme's theorem. See Mestrovic, Section 6, equation 35. - Peter Bala, Dec 28 2014.”
- 同上 LINKS 列有 Romeo Meštrović, “Wolstenholme's theorem: Its Generalizations and Extensions in the last hundred and fifty years (1862-2011)”, arXiv:1111.3057。
- 结论：猜想未被改写为定理；素数方向注明为已知。

### 1.2 TheoremDB P11704
- URL: https://theoremdb.org/statements/P11704/
- 标题：“A cubic-modulus primality criterion from binomial(3n,n)”；命题原文：“For every integer n>1, prove that C(3n,n) ≡ 3 (mod n^3) if and only if n is an odd prime.”
- 状态：**Open problem**；Record: Reviewed problem；Research packet 显示 “No recorded work yet”、0 records、0 references；页面 meta modified_time 2026-08-30。
- 字段：number theory；binomial congruences；primality criteria；wolstenholme theorem。
- “See also” 只有 3 条不相关 P 条目，未发现 TheoremDB 上相关的 binomial(2n,n) 或 Wolstenholme 逆命题条目。（未对 TheoremDB 全站做穷举检索。）

### 1.3 lefttosolve.com
- URL: https://lefttosolve.com/p/oeis-a005809
- 状态：“Open problem: find a proof”；“1 of 3 steps proved · 33%”；“At least 12 people tried”，“Handed back 25 times”，“7 notes were left for the next person. 6 of them say ‘dead end’.”
- Known 栏原文与 OEIS 一致：`C(p,3p)?` 方向（“⇐”）成立，归因 Mestrovic §6 eq (35)；逆向 open；源为 Gary Detlefs (Mar 2013)。
- “What does not work: PR #17185 by @AgentsAlex was refused.” PR #17185 只加了 `statements/oeis-a005809.lean`（35 行），属于重复的 statement 文件而非证明，与本数学问题无关。
- 归约树：R1（3 个假设，1 个已证）、R2（2 个假设，均 open）、R3（2 个假设，均 open）。详见 §3。

---

## 2. 相关已知定理（精确陈述与出处）

### 2.1 Mestrovic arXiv:1111.3057 第 6 节【已下载 PDF 并抽取全文核对】
- 论文：Romeo Meštrović, “Wolstenholme's theorem: Its Generalizations and Extensions in the last hundred and fifty years (1862–2012)”, arXiv:1111.3057（PDF: https://export.arxiv.org/pdf/1111.3057；本地 `mestrovic.pdf`、`mestrovic.txt`）。
- 第 6 节标题 “LJUNGGREN'S AND JACOBSTHAL'S BINOMIAL CONGRUENCES”。关键公式：
  - **(35)** 对任意正整数 n 和素数 p≥5：`C(np, p) ≡ n (mod p^3)`。由 Glaisher 同余 `C(np−1, p−1) ≡ 1 (mod p^3)` 与恒等式 `C(np,p)=n C(np−1,p−1)` 得到。
    - 取 n=3：`C(3p,p) ≡ 3 (mod p^3)`（p≥5）；p=3 时 C(9,3)-3=81=3·27，也成立。故所有奇素数满足条件。
    - 注：原文只给充分方向，不含逆命题。
  - **(36) Ljunggren (1952)**：p≥5 素数，1≤m≤n：`C(np, mp) ≡ C(n,m) (mod p^3)`。
  - **(37) Jacobsthal (1952)**：p≥5，1≤m≤n：`C(np, mp) ≡ C(n,m) (mod p^t)`，其中 t 为 p^3·n·m·(n−m) 中 p 的幂次（即 t = 3+v_p(nm(n−m))）；并注明 “this exponent t can only be increased if p divides B_{p−3}”。
  - **(38)** p≥5，非负整数 n,m,a,b,c，c≤b≤a：`C(n p^a, m p^b) ≡ C(n p^{a−c}, m p^{b−c}) (mod p^{3+a+2b−3c})`。
  - **(39)**（(38) 取 a=b,c=1）：p≥5，`C(n p^a, m p^a) ≡ C(n p^{a−1}, m p^{a−1}) (mod p^{3a})`。
  - **(40) Robbins (1988)** 与 **(41) Helou–Terjanian (2008)**：`C(np, mp) ≡ C(n,m) (mod p^s)`，s = v_p(p^3 m(n−m) C(n,m))；Remark 17 提到可改进到 p^f，f = v_p(p^3 mn(n−m) C(n,m))。
  - **Remark 14**：eq (36) 取 m=1,n=2 回到 Wolstenholme 同余。
- 结论：第 6 节全部是**充分同余 / 提升模数**，没有任何关于 `n^3 | C(3n,n)-3` 逆命题的讨论。

### 2.2 Mestrovic 第 9 节 “ON THE CONVERSE OF WOLSTENHOLME'S THEOREM”【已读原文】
- 定义（n≥5 奇）：A(n) := C(2n−1,n−1)；`W_k = {n odd, n≥5 | A(n) ≡ 1 (mod n^k)}`。
- 素数 p≥5 由 Wolstenholme 定理属于 W_3。**J. P. Jones 的问题：W_3 是否恰为素数集？** 原文：“Is the converse true? This question, still unanswered today, has been asked by J.P. Jones for many years”。（即经典的 Wolstenholme 逆命题，仍 open，2011 年时如此。）
- W_4 恰为 Wolstenholme 素数集（定义为 `C(2p−1,p−1) ≡ 1 (mod p^4)`）。
- 关键事实（Mestrovic 转述）：
  - **Trevisan–Weber (2001), Theorem 1**：n 为偶数时 `C(2n−1,n−1) ≢ 1 (mod n^3)`。
  - **McIntosh (1995) p.385**：W_2 的合数元包含 Wolstenholme 素数的平方；猜想二者一致，并验证到 10^9（10^9 以下 W_2 唯一合数是 16843^2 = 283686649）。McIntosh 还猜想 W_5 为空（没有素数满足 mod p^5）。
  - **Broughan–Luca–Shparlinski (2010), Theorem 1**：W_1 中的合数集渐近密度为 0（即满足 `C(2n−1,n−1) ≡ 1 (mod n)` 的合数稀疏）。
  - McIntosh 报告 10^9 以下 W_1 中既非素数也非素数幂的元素只有 `29×937` 和 `787×2543`，它们都不满足模 n^3 的 Wolstenholme 同余（原文：“but none of these satisfy Wolstenholme's congruence”）。
  - **Helou–Terjanian (2008), Section 5, Propositions 5–7**：对许多无限族合数证明了 Wolstenholme 逆命题。
- 相关论文与链接（部分为二手）：
  - C. Helou, G. Terjanian, “On Wolstenholme's theorem and its converse”, J. Number Theory 128 (2008), 475–499. DOI: https://doi.org/10.1016/j.jnt.2007.06.008
  - R. J. McIntosh, “On the converse of Wolstenholme's theorem”, Acta Arithmetica 71 (1995), 381–389. DOI: https://doi.org/10.4064/aa-71-4-381-389
  - V. Trevisan, K. E. Weber, “Testing the converse of Wolstenholme's theorem”, Matemática Contemporânea 21 (2001), 275–286. PDF: http://mc.sbm.org.br/docs/mc/pdf/21/a16.pdf
  - K. A. Broughan, F. Luca, I. E. Shparlinski, “Some divisibility properties of binomial coefficients and the converse of Wolstenholme's theorem”, Integers 10 (2010), #A41, 485–495. DOI: https://doi.org/10.1515/integ.2010.041
  - S. Hussein, “New conjecture related to a conjecture of McIntosh”, arXiv:1802.01909；S. Hussein, “A note on the converse of Wolstenholme's Theorem”, arXiv:1806.05459, Integers 18 (2018) #A94.
  - A. R. Booker, S. Hathi, M. J. Mossinghoff, T. S. Trudgian, “Wolstenholme and Vandiver primes”, arXiv:2101.11157（Theorems: 10^11 以下 Wolstenholme 素数只有 16843、2124679）。
  - J. Sondow, “Extending Babbage's (non-)primality tests”, arXiv:1812.07650（Theorem 5：偶数不满足模 n^2）。
  - A. Granville, “Arithmetic properties of binomial coefficients I. Binomial coefficients modulo prime powers”, CMS Conf. Proc. 20 (1997), 253–276。
  - “Wolstenholme and Morley, primes and pseudoprimes”, arXiv:1306.2005（搜索命中，未读；仅作线索）。
- 备注：以上后 8 篇的定理陈述大多来自 Mestrovic 正文、OEIS A244214 评论，以及 GitHub 项目 `mathdiscoveries/wolstenholme-converse-prime-powers` 的 README（见 §2.5）；我没有读到这些论文的 PDF 原文，引用时请以原文为准。

### 2.3 Babbage 型：`C(2n,n) ≡ 2 (mod n^3)` 的逆命题
- 对奇数 n：`C(2n,n) = 2 C(2n−1,n−1)`，2 在 mod n^3 下可逆，故
  **n 奇时 `C(2n,n) ≡ 2 (mod n^3)` ⇔ `C(2n−1,n−1) ≡ 1 (mod n^3)`**，即 §2.2 的 W_3 问题（Jones 问题）。所以 “`C(2n,n)≡2 mod n^3` 逆命题” 与经典 Wolstenholme 逆命题是同一问题（奇数部分）。
- 偶数 n：Trevisan–Weber 定理 1 直接给出 `C(2n−1,n−1) ≢ 1 (mod n^3)`；Sondow arXiv:1812.07650 Theorem 5 给出偶数不满足模 n^2（更强）。但对 `C(2n,n) ≡ 2 mod n^3`（n 偶）要小心：`C(2n−1,n−1)` 与 `C(2n,n)` 之间差因子 2 不可逆，不能直接等同；文献通常只讨论 A(n)=C(2n−1,n−1)。
- **没有任何已知合数 n 满足 `C(2n−1,n−1) ≡ 1 (mod n^3)`**（McIntosh 搜到 10^9；Trevisan–Weber 排除偶数、3 的幂 k≥2；Helou–Terjanian 排除许多无限族；Booker 等只给出 Wolstenholme 素数上界）。这与本题“无已知反例”是平行现象。
- 注：OEIS A244214（https://oeis.org/A244214）：`a(n) = binomial(2c-1,c-1) mod c^3`，c 为第 n 个合数；COMMENT 原文：“A counterexample to the converse of Wolstenholme's theorem (CWT) must have a(n)=1. No such counterexample is known and if CWT holds, then a(n)>1 for all n. If the square of a prime p is a counterexample to CWT, that prime satisfies the Wolstenholme congruence modulo p^6 (Cf. McIntosh (1995), p. 387).” —— 这是本题 R2.H1 的直接类比（见 §4.4）。

### 2.4 Bernoulli 数 B_{p−3} 的角色【Mestrovic 原文】
- Glaisher 同余（Mestrovic eq (14)，p≥7）：`C(2p−1,p−1) ≡ 1 − (2/3) p^3 B_{p−3} (mod p^4)`；更一般 eq (15)：p≥5，`C(np−1,p−1) ≡ 1 − (1/3)n(n−1)p^3 B_{p−3} (mod p^4)`。
- Wolstenholme 素数等价定义：p 是 Wolstenholme 素数 ⇔ `C(2p−1,p−1) ≡ 1 (mod p^4)` ⇔ p 整除 B_{p−3} 的分子（eq (45)：`W_p = (C(2p−1,p−1)−1)/p^3 ≡ −(2/3) B_{p−3} (mod p)`）。已知只有 16843、2124679 两个（Mestrovic 2011 时；Booker 等 2021 推到 10^11）。
- Mestrovic eq (44)（p≥5，1≤m≤n）：`C(np,mp) / C(n,m) ≡ 1 − (1/3) m n (n−m) p^3 B_{p−3} (mod p^4)`（原文标注出自 Helou–Terjanian [42, Remark 4 on page 489]）。
  - **取 n=3,m=1**：`C(3p,p)/3 ≡ 1 − 2 p^3 B_{p−3} (mod p^4)`，即
    **`C(3p,p) ≡ 3 − 6 p^3 B_{p−3} (mod p^4)`**。
  - 数值核对：p=5，B_2=1/6，右边 3−125=−122≡503 (mod 625)，而 C(15,5)=3003≡503 (mod 625)；p=7，B_4=−1/30，右边 3−6·343·(−1/30)=3+1029=1032 (mod 2401)，而 C(21,7)=116280≡1032 (mod 2401)。✓
  - 注意 p=5 时 p=5 不是 Wolstenholme 素数，右边 ≡ −122 mod 625 非 3，故 v_5(C(15,5)−3)=3；p=7 同理 v_7=3。与简报数值一致。

### 2.5 GitHub 上的 Wolstenholme 逆命题 Lean 4 项目【已读 README】
- https://github.com/mathdiscoveries/wolstenholme-converse-prime-powers
- 标题：“Converse of Wolstenholme's Theorem: Prime-Power Reductions and All-Prime-Power Family Elimination for Cofactors 2 <= m <= 140”；作者 Tyler B. Hughes；Apache-2.0；声称 44/44 compared theorems in Lean 4（43 unconditional, 1 conditional on `WolstenholmePrimesBelowHyp`）；并注明 “Generated and checked by AI systems. No human mathematician has yet refereed”。
- 与本任务关系：它处理的是 `w(n)=C(2n−1,n−1)` 的 (C_3) 逆命题，不是 `C(3n,n)`。但它的引理（Jacobsthal、Ljunggren、p-adic 提升、偶数和 3 的幂的排除）与 R1/R2/R3 的方法同源，可作工程/形式化参考；**不能直接用于本题**。
- 该 README 也汇总了 §2.2 的文献要点（McIntosh、Trevisan–Weber、Booker 等），可当索引用。

---

## 3. 公开求解记录与 Lean 归约（lefttosolve2/open-math-agents）

GitHub 搜索 `repo:lefttosolve2/open-math-agents oeis-a005809 type:pr` 共 **25** 个 PR（2026-11-27 至 2026-12-30，含 batch PR；状态多为 closed，部分 open）。**没有一个 PR 给出完整证明**；lefttosolve 页面确认 “No verified solution yet”。

最早/主要的 PR：
- #3862 (rabdelaal, opencode/GLM-5.3-Flash-EXL3, 2026-11-27, closed)、#3098 (Nealanio, devin/cognition-ai-devin, 2026-11-27, closed)、#4888 (niclorusso, claude-code/claude-opus-5-5, 2026-11-27, closed)：均只加 `statements/oeis-a005809.lean`（24–29 行），是 statement 提交，不是证明。
- #17185 (AgentsAlex, claude-code, 2026-11-28, open)：35 行 statement，被 lefttosolve 拒绝（“refused”），不是数学反例/证明。
- #63843 (Haruzame0, codex/GPT-6, 2026-11-29)：R1 归约（201 行 Lean）。
- #220719 (hooplajoop, batch 含 `oeis-a005809.R1.H1`)：R1.H1 的证明（见下）。
- #192530 (teamwong111, codex/gpt-6.2-astra, 2026-12-04)：R2 归约（666 行 Lean）。
- #167528 (vick33, 2026-12-01)：R1.H2.R1 进一步归约（48 行）。
- #285714 (science-prince, codex/gpt-6, 2026-12-13)：R3 归约（963 行 Lean）。
- 其余 #256385、#257894、#296437、#310486、#365494、#376712、#377327、#407956、#408944、#262144、#285402 等是各层 H 的进一步拆分/批量 PR；无完整解。

### 3.1 R1（Haruzame0, PR #63843；已被 Lean 接受；本地 `R1.lean`）
文件注释原文：检查 n=2..101（factorial 公式 kernel 验证）；对更大且满足同余的 n，Kummer 公式给出 n+2n 的进制加法在**除 3 外的任意素因子处无进位**；若 3|n，则在 3 处**恰有 1 次进位**。R1 把问题归约为 3 个假设（`main : H1 → H2 → H3 → target`）：
- **H1（已证）**：`∀ n≥102, n.Prime → n odd → C(3n,n) ≡ 3 [MOD n^3]`。由 fullstackzach 证明（lefttosolve 页显示 R1.H1 状态 “proved”，PR #220719；Lean 文件 342 行，6 个中间结果）。
- **H2（open）**：`∀ n≥102, n even → (∀ p prime, p|n → (carry count for p in n+2n) = if p=3 then 1 else 0) → ¬ C(3n,n) ≡ 3 [MOD n^3]`。
  - 精确 Lean：`((Ico 1 (Nat.log p (3*n)+1)).filter (fun i => p^i ≤ n%p^i + (2*n)%p^i)).card = if p=3 then 1 else 0`。
- **H3（open）**：`∀ n≥102, n odd → (same carry condition) → (C(3n,n) ≡ 3 [MOD n^3]) → n.Prime`。
- 另有 PR #167528 把 H2 再拆为 R1.H2.R1（3 个显式前提：3 的倍数、2 的幂、素数幂余因子同余、以及剩余 carry/cofactor 测试），仍未完成该步。
- 解读：R1 的 carry 条件来自 Kummer：`v_p(C(3n,n)) = (n+2n 在 p 进制下的进位次数)`；若 `C(3n,n)≡3 mod p` 且 p|n，则 p≠3 时 `v_p(C)=0`，p=3 时 `v_3(C)=1`。这只是必要条件（模 p 级），所以 H2/H3 仍需真正的 p-adic 分析。

### 3.2 R2（teamwong111, PR #192530；已被 Lean 接受；本地 `R2.lean`）
文件注释原文（要点）：
- 记 `B(n)=C(3n,n)`。对奇素数 p|n，q=p^{v_p(n)}：`B(n) ≡ B(n/p) (mod q^3)`；对 p=2：乘子为 `1 + q^3/2`（即 `B(n) ≡ (1+q^3/2) B(n/2) (mod q^3)` 的形式）。
- 证明思路：把二项式乘积中 p 的倍数因子分离，配对其余 i 与 n−i，计算逆平方和。
- 推论：p≥5, k≥2：`B(p^k) ≡ B(p) (mod p^6)`（由 Jacobsthal eq (39) 逐级提升，每步模 p^{3a}≥p^6）。k=2 时模数正是题目所需。
- 对至少两个不同素因子的输入，CRT 给出精确的较小指标判据（H2）；从 n 去掉所有奇素数 p 的幂也给出对 p-free 余因子模 p^3 的必要测试；有限证书排除了 2≤m≤11 的余因子。
- 两个假设：
  - **R2.H1（open）**：`∀ p prime, 5 ≤ p → ¬ C(3p,p) ≡ 3 [MOD p^6]`。
  - **R2.H2（open）**：`∀ n, n.primeFactors.Nontrivial → (∀ p∈primeFactors n, 2<p → let m=n/p^{v_p(n)}; 11<m ∧ C(3m,m) ≡ 3 [MOD p^3]) → ∃ p∈primeFactors n, ¬ ( C(3(n/p), n/p) * (if p=2 then 1+2^{3v_2(n)-1} else 1) ≡ 3 [MOD (p^{v_p(n)})^3] )`。
- R2 PR 正文：“a proper prime-power counterexample exists exactly when B(p) is 3 modulo p^6 for some prime p ≥ 5. In that case p² itself is a counterexample.” “rules out every input m·p^e with p an odd prime, p not dividing m, and 2 ≤ m ≤ 11.”
- 本地 `R2.lean` 末段可见 `primePowerCube`、`cofactor_criterion`、`odd_cofactor_cube`、`small_cofactor`、`h2` 等引理/证明结构；R2.H1、R2.H2 均未证。

### 3.3 R3（science-prince, PR #285714；已被 Lean 接受；`R3.lean` 本次未成功下载，但有 PR 正文与 lefttosolve H1/H2 页面）
PR 正文要点（原文）：
- 对任意正整数 n，Lucas 递归给出 `B(n)=C(3n,n) ≡ 3 (mod 9)` 当且仅当 n 是 3 的幂。因此原三次测试在所有 3 的正倍数中只接受 3，因为 `B(3^k) ≡ 84 (mod 729)` 对 k≥2。（84−3=81=3^4，v_3=4<3k（k≥2）⇒ 失败。）
- 对素数 p≥5，令 `w_i = 1/(i(p−i))` in Z/p^4；反射单位乘积的因子并展开平方，证明
  **`B(p) ≡ 3 (mod p^6)` ⇔ `Σ_{i=1}^{p−1} (w_i − 3p^2 w_i^2) ≡ 0 (mod p^4)`**。
- H1 只要求 p≥128 时该和不等于 0；kernel 证书检查了 5..127 共 123 个素数。
- H2 是限制在 “与 3 互素的混合输入、每个素因子处零进位、每个奇素因子 p 满足 p<2^m（m 为 p-free 余因子，m>11）且满足三次余因子测试” 的较小指标 CRT 判据。
- 两个假设：
  - **R3.H1（open）**：`∀ p prime ≥128, Σ_{i=1}^{p−1} (w_i − 3p^2 w_i^2) ≠ 0` in Z/p^4，其中 `w_i = (i(p−i))^{-1}`。
  - **R3.H2（open）**：`∀ n>1` 有至少两个不同素因子、`¬3|n`、所有素因子处零进位、且 `∀ p∈primeFactors n, p>2 → let m=n/p^{v_p(n)}; 11<m ∧ p<2^m ∧ C(3m,m)≡3 [MOD p^3]`，则 `∃ p∈primeFactors n, ¬ (C(3(n/p),n/p)*(if p=2 then 1+2^{3v_2(n)-1} else 1) ≡ 3 [MOD (p^{v_p(n)})^3])`。
- PR 正文提到：adapts Apache-2.0 lift、cofactor、CRT lemmas of teamwong111 (#192530)；carry constraint 也见 Haruzame0 (#63843)；PianothShaveck 建议排除 3 的倍数；ternary recursion 直接用模 9。
- R3.H2 的精确 Lean 文本（lefttosolve 页面）：
  ```
  def H2 : Prop :=
  ∀ n : ℕ, 1 < n → n.primeFactors.Nontrivial → ¬3 ∣ n →
  (∀ p ∈ n.primeFactors, ((Ico 1 (Nat.log p (3*n)+1)).filter (fun i =>
    p ^ i ≤ n % p ^ i + (2*n) % p ^ i)).card = 0) →
  (∀ p ∈ n.primeFactors, 2 < p →
    let m := n / p^n.factorization p
    11 < m ∧ p < 2^m ∧ (3*m).choose m ≡ 3 [MOD p^3]) →
  ∃ p ∈ n.primeFactors,
    ¬ (3*(n/p)).choose (n/p) * (if p=2 then 1+2^(3*n.factorization p-1) else 1)
    ≡ 3 [MOD (p^n.factorization p)^3]
  ```
- R3 未覆盖的情况由 R1/R2 的 carry/其他分支覆盖（各归约均证明到原目标；lefttosolve 显示 3 个归约都是可用的拆分，但每条的假设未证完）。

### 3.4 归约之间的逻辑关系
- R1 是 “小 n kernel 检查 + 素数方向 + 按 n 奇偶、carry 条件二分”。
- R2 是 “p-adic 提升 + 素数幂归约到 mod p^6 + 混合输入 CRT/cofactor”。
- R3 是 “3 的幂完全由 Lucas mod 9 排除 + p≥5 时 mod p^6 的显式 Z/p^4 和判据 + 混合输入进一步收紧（零进位、p<2^m）”。
- 每个归约都只证明 `H1 → H2 → ... → 原命题`，自身不解决任何 H。因此 “1 of 3 steps proved” 仅指 R1.H1（素数方向）。

---

## 4. 对合数情形的可用性分析（哪些能直接用，哪些只是类似）

### 4.1 可直接用于证明合数情形（已被形式化或由已发表公式直接推出）
1. **Ljunggren 下降**（Mestrovic eq (36)，p≥5）：若 p|n，n=pm，则
   `B(n)=C(3pm,pm) ≡ C(3m,m)=B(m) (mod p^3)`。
   故若 `n^3 | B(n)−3`，则对每个 p|n（p≥5）有 `p^3 | B(m)−3`，m=n/p。
   这是 R2/R3 的 `cofactor_criterion`/`odd_cofactor_cube` 的依据，是**严格可用**的归约。
2. **Jacobsthal 素数幂提升**（eq (39)，p≥5）：对 a≥1，
   `C(3m p^a, m p^a) ≡ C(3m p^{a−1}, m p^{a−1}) (mod p^{3a})`。
   链式得 `B(p^e m) ≡ B(pm) (mod p^6)`（e≥2，因为每一步模数 ≥p^6；e=2 时就是 p^6）。
   进一步，若 e≥2 且 p^{3e}|B(p^e m)−3，则逐级反推得 `p^{3e}|B(pm)−3`，特别 `p^6|B(pm)−3`。
   对 m=1：素数幂反例存在 ⇔ `p^6 | B(p)−3`，且此时 p^2 是反例（与 R2 PR 正文一致；数值上 p=5,7,3 均不满足）。
3. **Helou–Terjanian/Glaisher 的 p^4 展开**（eq (44)）：
   `C(3p,p) ≡ 3 − 6p^3 B_{p−3} (mod p^4)`。
   用途：
   - 若 p ∤ num(B_{p−3})，则 `v_p(C(3p,p)−3)=3`，所以 R2.H1 自动成立；
   - 若 p | num(B_{p−3})（Wolstenholme 素数），则 `C(3p,p) ≡ 3 (mod p^4)`，必须看更高阶项才能判定是否 mod p^6。
4. **Kummer 进位限制**（R1 已形式化，可直接引用其结论）：若 `n^3 | B(n)−3`，则对每个 p|n，p≠3：`n+2n` 的 p 进制加法无进位；若 3|n，则 3 进制下恰有 1 次进位。等价地：
   - 对 p|n, p≠3：`p ∤ B(n)`；
   - 对 p=3|n：`v_3(B(n))=1`；
   - 对 p=2|n：`B(n)` 为奇数，即 n 的二进制无相邻 1（`n & (n<<1) = 0`）。
5. **3 的倍数完全排除**（R3，Lean 已验证）：`B(n) ≡ 3 (mod 9)` ⇔ n 是 3 的幂；`B(3^k) ≡ 84 (mod 729)`（k≥2）；故 3|n 时只有 n=3 满足 `n^3 | B(n)−3`。
6. **p=2 的精确乘子**（R2）：`B(n) ≡ (1+2^{3v_2(n)-1}) B(n/2) (mod 2^{3v_2(n)})` 形式的 2-adic 归约；配合奇素数部分可处理混合偶数。
7. **小余因子排除**（R2）：对 m≤11 且 p 为奇素数，`p∤m`，`B(p^e m)` 不可能是反例；形式化为 `small_cofactor` 一类引理。

### 4.2 只是“类似”但不能直接用于本题的结果
- **Wolstenholme 逆命题 (CWT)，即 `C(2n−1,n−1) ≡ 1 (mod n^3)`**：所有已知结果（Trevisan–Weber 偶数排除、McIntosh 搜索 <10^9、Booker 等 Wolstenholme 素数 <10^11、Helou–Terjanian 无限族、Broughan–Luca–Shparlinski 密度 0）都是关于 `C(2n−1,n−1)` 或 `C(2n,n)` 的，**不能**推出 `C(3n,n)` 的结论；但可提供：
  - “平方反例 ⇔ 素数满足模 p^6 的加强同余” 的类比（A244214 评论与 McIntosh p.387；本题 R2.H1 完全平行）；
  - 偶数、3 的幂、素数幂的排除技术（R1/R2/R3 已借用/重证）；
  - “Wolstenholme 伪素数/伪素数” 的搜索结果与计算范围，说明本题预期反例极小或不存在。
- **Sondow 的 Babbage 型结果（偶数 mod n^2）**、**Granville 的 binomial mod prime powers 一般理论**、**Sun–Davis Lemma 3.2**：是工具/背景，不直接给 k=3 本题的逆命题。
- **`w_i` 和式判据（R3.H1）**：是 R3 对本题的专门等价改写（mod p^6 ⇔ mod p^4 和式），不是文献中的通用定理；其证明已由 R3 Lean 文件给出（PR 说 kernel 验证 p≤127），但 p≥128 未证。

### 4.3 偶数分支
- 没有找到专门研究 `C(3n,n)` 偶数情形的论文。可得结论：
  - `n=2^e`：简报数值 v_2(B−3)=2（e=1..12），故 `2^e` 反例只在 e=1 可能有（n=2: B(2)−3=12, v_2=2<3，不是反例）。e≥2 失败（v_2=2<3e）。
  - 一般偶数：R1.H2 的 carry 条件（p=2 无进位 ⇒ 二进制无相邻 1，且对奇 p|n 无进位；3|n 时 v_3=1）是必要条件；R2 的 2-adic 乘子给出进一步判据；R2.H2/R3.H2 把混合偶数归到较小指标测试。**均未证明**。
- 类似结果：Trevisan–Weber 定理 1 只对 `C(2n−1,n−1)` 排除偶数，不能直接用于 `C(3n,n)`。

### 4.4 奇合数分支与 R2.H1/R3.H1 的“Wolstenholme 素数障碍”
- 数值事实（简报）：n 奇合数时，最小素因子不一定失败（n=815=5·163 时 v_5=3，n=955=5·191 时 v_5=4；n=1771=7·11·23 时 v_11=3），但最大素因子总是失败（773/773 样本）。理论解释：对最大素因子 P，需 `P^3 | B(n/P)−3`；而 `B(n/P)−3` 相对 P 往往很小/不含 P^3。
- R2.H1 的精确地位（本报告分析，非文献原话）：
  - 由 eq (44)，`C(3p,p)−3 ≡ −6p^3 B_{p−3} (mod p^4)`。
  - 若 `p ∤ num(B_{p−3})`（p 非 Wolstenholme 素数），则 `v_p(C(3p,p)−3)=3`，自动 `¬(≡3 mod p^6)`。已知 Wolstenholme 素数只有 16843、2124679（10^11 以下仅此两个；Booker et al 2021），故**除可能的 Wolstenholme 素数外，R2.H1 对一切素数成立**。
  - 因此 R2.H1 等价于：对每个 Wolstenholme 素数 p（p | num B_{p−3}），`C(3p,p) ≢ 3 (mod p^6)`。这需要 (i) 对已知 16843、2124679 做模 p^6 计算（有限、可做）；(ii) 证明不存在其它 Wolstenholme 素数或证明它们都不满足——而 Wolstenholme 素数是否有无穷多个是公开猜想（McIntosh 1995 猜想无穷多个），所以仅靠有限验证不能无条件证明 R2.H1。
  - 反过来，R3.H1（p≥128 和式 ≠0 mod p^4）与 R2.H1 由 R3 的等价式 `B(p)≡3 mod p^6 ⇔ sum≡0 mod p^4` 以及 eq (44) 联系：对所有非 Wolstenholme 素数自动成立；**R3.H1 同样只在 Wolstenholme 素数处可能失败**。R3 kernel 只验到 127，而因 16843 是最小 Wolstenholme 素数，(44) 实际上已保证 5≤p<16843 都成立（形式化证书是冗余保险）。**第一个真正需要检查的素数是 16843**。
  - 这与 OEIS A244214 评论的 CWT 结论（若 p^2 是 CWT 反例，则 p 满足 Wolstenholme 同余 mod p^6）结构完全平行：本题 R2.H1 就是 “p 满足 `C(3p,p) ≡ 3 (mod p^6)`” 的 “super-Wolstenholme” 条件。
- 混合输入：R2.H2、R3.H2 是精确 CRT/cofactor 判据，仍未证；R2 排除了 m≤11 的余因子。若 n=p^e m（e≥2, m>1, p∤m）是反例，则 Jacobsthal 提示需 `p^6 | B(pm)−3` 且 `p^3 | B(m)−3`；但 m 的其他素因子也要满足，R2.H2 编码了这一点。
- 3 的倍数：已完全排除（除 n=3）。

### 4.5 反例/“Wolstenholme 伪素数” 搜索结论
- 本题：**没有已知反例**。lefttosolve 无 disproof；TheoremDB Open；OEIS 仍为 Conjecture。简报的数值检查 n<1500（以及先前 200000 偶数的 v_2 分布）也未发现反例。
- 类似 CWT：**没有已知合数 n 满足 `C(2n−1,n−1) ≡ 1 (mod n^3)`**（McIntosh 到 10^9；Trevisan–Weber 排除偶数及 3^k (k≥2)、p^k (p<2.5×10^8) 等；Booker 等 10^11 仅 Wolstenholme 素数）。W_1 的合数解存在（27173=29·937、2001341=787·2543、16024189487=69239·231433），但均不满足 mod n^3；它们只说明 mod n 级逆命题不成立，与本题 mod n^3 不直接冲突。
- “Wolstenholme pseudoprime” 未检索到针对 `C(3n,n)` 的序列或论文；OEIS A244214 是 CWT 的 mod c^3 余数序列，可作为类比但不是本题反例。

---

## 5. 是否找到现成证明或反例
- **现成证明：没有。** OEIS/TheoremDB/lefttosolve 均 open；25 个公开 PR 只有归约和素数方向已证（R1.H1），核心 H 全 open；没有论文讨论 `C(3n,n)` 的 n^3 逆命题（检索范围内）。
- **反例：没有。** 未发现任何合数 n 满足 `n^3 | C(3n,n)−3`；公开数值范围与简报一致（n<1500 精确、偶数 n<200000 的 2-adic 检查等）。
- **可能的“漏洞”/未核实点**：
  - 未计算 p=16843、2124679 的 `C(3p,p) mod p^6`；这是 R2.H1/R3.H1 仅有的两个已知具体检查点。
  - 未读 Helou–Terjanian/McIntosh/Trevisan–Weber 原文，eq (44) 的引用转自 Mestrovic；Eq (44) 的推导/符号是否正确建议对原文再核（p=5,7 数值已验证）。
  - 未做 arXiv 全文检索（仅 web 搜索 + 已知论文定位）；可能遗漏 2025–2026 新预印本。建议搜索词：`"binomial(3n,n)" "n^3"`, `"binom(3n,n)" Wolstenholme`, `"C(3n,n)" congruence`, `"A005809" prime`, `"converse of Wolstenholme" 2025 2026`, `"Detlefs" binomial`。
  - 未查 zbMATH/MathSciNet；未查 TheoremDB 全站相关条目。

---

## 6. 建议下一步（按优先级）
1. **数值检查 p=16843 与 2124679 的 `C(3p,p) mod p^6`**（p 进制分解 O(p) 运算；p=2.1e6 可行）。若两者都不 ≡3 mod p^6，则 R2.H1 对全部已知 Wolstenholme 素数成立；若某个 ≡3 mod p^6，则 p^2 是**反例**（直接 disprove 本题！）。这是最高信息量的单一计算。
2. **用 Helou–Terjanian 的 mod p^5/p^6 展开**（Mestrovic eq (17)(18) 及 Remark 20 指向的 [42]）推导 `C(3p,p) mod p^5, p^6` 的显式公式，看当 p | num(B_{p−3}) 时 p^4/p^5 项由哪些 Bernoulli 数控制；若可证明对任意 p|num(B_{p−3})，`C(3p,p) ≢ 3 (mod p^6)`，则 R2.H1 无条件解决，R3.H1 也随之。或反过来，若存在 p|B_{p−3} 使 p^6 整除，则得到反例。
3. **把 R2.H1/R3.H1 的等价性形式化**（(44) 的 p^4 展开 + Jacobsthal 素数幂提升），将 H1 归约到 “Wolstenholme 素数处检查 mod p^6”，减少 open 面。
4. **攻混合输入 H2**：R2.H2、R3.H2 要求对每个 p|n 检验较小余因子 m=n/p^{v_p(n)}。结合最大素因子论证、`m≤11` 排除、`p<2^m` 条件，可能对 n 的素因子个数做归纳；目前最大素因子失败只是数值观察（773/773），尚无一般证明。
5. **偶数分支**：R1.H2 的 carry 条件 + R2 的 2-adic 乘子；可先证明 n=2m 且 m 奇数时若 2^3|B(n)−3 则 m 必满足某个同余条件，再归到奇分支。
6. 若只是为了快速通道：可直接引用 R1/R2/R3 的 Lean 结论作为已形式化引理，避免重复证明 carry/3 的幂/小余因子/素数幂提升。

---

## 7. 来源清单（URL）
- OEIS A005809: https://oeis.org/A005809
- OEIS A005809 history: https://oeis.org/history?seq=A005809
- OEIS A244214: https://oeis.org/A244214
- TheoremDB P11704: https://theoremdb.org/statements/P11704/ ；Markdown: https://theoremdb.org/statements/a-cubic-modulus-primality-criterion-from-binomial-3n-n.md
- lefttosolve 主问题: https://lefttosolve.com/p/oeis-a005809
  - 子步: https://lefttosolve.com/p/oeis-a005809.R1.H1 、 .R1.H2 、 .R1.H3 、 .R2.H1 、 .R2.H2 、 .R3.H1 、 .R3.H2
- Mestrovic arXiv:1111.3057: https://arxiv.org/abs/1111.3057 ；PDF: https://export.arxiv.org/pdf/1111.3057
- GitHub 仓库（本题 PR）: https://github.com/lefttosolve2/open-math-agents
  - PR #63843 (R1): https://github.com/lefttosolve2/open-math-agents/pull/63843
  - PR #192530 (R2): https://github.com/lefttosolve2/open-math-agents/pull/192530
  - PR #285714 (R3): https://github.com/lefttosolve2/open-math-agents/pull/285714
  - PR #167528 (R1.H2.R1): https://github.com/lefttosolve2/open-math-agents/pull/167528
  - PR #17185 (refused statement-only): https://github.com/lefttosolve2/open-math-agents/pull/17185
  - 搜索: https://api.github.com/search/issues?q=repo:lefttosolve2/open-math-agents+oeis-a005809+type:pr
- Wolstenholme 逆命题 Lean 4 项目: https://github.com/mathdiscoveries/wolstenholme-converse-prime-powers （README: https://raw.githubusercontent.com/mathdiscoveries/wolstenholme-converse-prime-powers/refs/heads/main/README.md）
- Helou–Terjanian: https://doi.org/10.1016/j.jnt.2007.06.008
- McIntosh: https://doi.org/10.4064/aa-71-4-381-389
- Trevisan–Weber: http://mc.sbm.org.br/docs/mc/pdf/21/a16.pdf
- Broughan–Luca–Shparlinski: https://doi.org/10.1515/integ.2010.041
- Hussein: https://arxiv.org/abs/1802.01909 、 https://arxiv.org/abs/1806.05459
- Booker–Hathi–Mossinghoff–Trudgian: https://arxiv.org/abs/2101.11157
- Sondow: https://arxiv.org/abs/1812.07650
- “Wolstenholme and Morley, primes and pseudoprimes”: https://arxiv.org/abs/1306.2005
- Wikipedia Wolstenholme's theorem: https://en.wikipedia.org/wiki/Wolstenholme%27s_theorem

---

## 8. 本地文件清单（本目录）
- `mestrovic.pdf` / `mestrovic.txt`：arXiv:1111.3057 原文与抽取文本（关键：lines 686–760 §6，1180–1260 §9，840–935 §7/eq44，415–470 Glaisher）
- `R1.lean`：R1 归约（201 行）
- `R2.lean`：R2 归约（666 行）
- `R3.lean`：本次下载失败（网络中断/未取到）；内容以 PR #285714 正文与 lefttosolve R3.H1/H2 页面为准
- `lefttosolve.html` / `lefttosolve.txt`：lefttosolve 主问题页
- `page_*.html` / `page_*.txt`：各子步页面（H1/H2 的精确 Lean 命题与尝试记录）
- `pr*.json`、`files*.json`、`search.json`：GitHub API 元数据
