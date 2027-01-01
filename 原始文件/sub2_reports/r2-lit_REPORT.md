# R2 定向文献检索报告：CUBE、\(c_p\ge 6\)、L7、M3 与 A005809/P11704

**检索/撰写**：r2-lit（子智能体）  
**快照日期**：2027-01-01（Asia/Shanghai；TheoremDB 快照 `2027-01-01T01:45:04+00:00`）  
**任务依据**：`../P_ROUND2_BRIEF.md` 第 2 节“定向文献检索：CUBE、super-Wolstenholme、L7、M3、Granville/自动序列、A005809”  
**边界**：只写入本目录；未改主报告/归档/仓库；未调用 ProofMesh；未虚构文献。  
**状态标签**：`[已发表]` = 同行评审期刊/书籍；`[预印本]` = 未评审或仅预印本；`[自算]` = 本报告独立复核；`[项目内]` = 本项目已有报告/计算；`[未发现]` = 截至快照未检索到；`[开放]` = 公开问题记录仍标 open。  
**重要说明**：Zenodo 域在本机 DNS 不可解析，凡 Zenodo 记录仅通过 OpenAlex/Crossref 的元数据与摘要核对，**未读全文**；相应内容均已标注。Hexagon 预印本均标注未评审及“混合人工/AI 生成”的页面自述。付费期刊论文主要依据摘要、Crossref 元数据及可得 PDF，未逐篇读全文。

---

## 0. 结论速览

| 主题 | 文献中是否已有直接定理？ | 是否有已知反例？ | 关键判断 | 对 r2 的直接可用性 |
|---|---|---|---|---|
| **CUBE** | **未发现** | **未发现** | 没有任何论文/定理/OEIS 条目研究 \(N(p^a)=\binom{3p^a}{p^a}-3\) 的立方素因子上界；Granville、Erdős–Kolesnik 等只研究 \(\binom N K\) **本身**的素数幂因子，不研究 \(C-3\)。 | 无现成定理可引；只能作为开放假设或计算目标。 |
| **\(c_p\ge 6\)** | 部分归约已知：\(c_p\ge 5 \iff p^5\mid\binom{2p-1}{p-1}-1\)（super-Wolstenholme，\(p\ge 7\)） | 无；连 \(c_p\ge 5\) 的素数都未知 | \(c_p\ge 6\Rightarrow\) super-Wolstenholme。McIntosh 猜想（不存在 super-Wolstenholme）**严格强于** \(H\)（\(c_p<6\)）；\(p<10^{11}\) 已排除 \(p^5\) 情形，故该范围内 \(c_p=3\) 或 \(4\)。 | **可直接用**：Helou–Terjanian 的 mod \(p^6\) 公式、Kehila 2026 的 mod \(p^7\) 公式、Aebi–Cairns 的 \(p^5\) 等价刻画、Booker 等的 \(10^{11}\) 扫描。 |
| **L7** | **未发现** | **未发现** | \(L7\) 等价于 \(5^e\) 永远避开 2-自动集 \(S_7=\{n\text{ odd fibbinary}: \binom{3n}{n}\equiv7\pmod 8\}\)。\(S_7\) 在 odd fibbinary 中约占 \(24.2\%\)，最小元素 \(n=137\)；因此不能由“mod 8 自动机在 fibbinary 上不取 7”推出。 | `[自算]` \(n=137\) 直接解释第一轮偶数通过者 \(n=274=2\cdot137\)（\(5\cdot7\equiv15\equiv3\pmod8\)）。工具：Kummer + A085357、Davis–Webb/Huard–Spearman–Williams/Granville。 |
| **M3** | **未发现** | **未发现** | 只需考虑 5-adic 无进位 \(a\)；\(\binom{3\cdot2^a}{2^a}\not\equiv0\pmod5\) 当且仅当 \(2^a\) 的 5 进制串属于正则语言 \(\{0,1\}\cup\{2^k3\}^{*}\)。`[自算]` \(a\le20000\) 通过语言者仅 \(\{3,4,7\}\)；但 \(a=13,15,20\) 无数字 4 却被拒，说明“无 4”不够。 | A116943/A094389 是相邻但不同的开放 digit 问题；不能由它推出 M3。工具：Granville/Davis–Webb mod \(5^3\)、Kummer 自动机。 |
| **自动序列/工具** | 有（Granville、Davis–Webb、Huard 等、Rowland–Yassawi、Rowland 2022、Kumar 2026） | — | \(\binom{3n}{n}\bmod 2^3\) 是 2-自动，\(\bmod 5^3\) 是 5-自动；但“自动集是否包含指数序列 \(5^e\) 或 \(2^a\)”**无一般判定定理**。Erdős 三进制猜想、A118738、A116943 都体现了这类困难。 | Granville/Davis–Webb/自动机可把 L7、M3 化为有限状态/正则语言；不能代替幂序列上的数论证明。p-adic log 工具对 \(c_p\) 展开直接可用。 |
| **A005809 / P11704** | **无** | **无** | 截至 2027-01-01 仍 `[开放]`。OEIS 的 Detlefs 猜想未改；TheoremDB 0 proofs/0 counterexamples；LTS 1/3 steps。新进展仅 2026-12-23 的 \(n<10^7\) 计算预印本（未评审、AI 辅助）。**97921、219781 是 Detlefs 其他猜想的反例，不是 A005809 反例**（本报告已数值排除）。 | Ceballos Rastello 2026 可作“已核验到 \(10^7\)”的引用，但须注明未评审预印本。不可把 Blanco Gómez 的两个反例误引为 A005809 被否定。 |

---

## 1. CUBE：\(\binom{3p^a}{p^a}-3\) 的大立方素因子排除

### 1.1 命题定位

CUBE（`P_ROUND2_BRIEF.md` §2.3）：对每个素数 \(p\) 与 \(a\ge1\)，\(N(p^a)=\binom{3p^a}{p^a}-3\) 的所有满足 \(r^3\mid N(p^a)\) 的素因子 \(r\) 都满足 \(r\le p\)。它在两素因子分支中作为充分假设出现：若 \(n=p^a q^b\)（\(p<q\)）是反例，则 \(q^3\mid \binom{3p^a}{p^a}-3\)，CUBE 立即排除 \(q>p\) 这一情形。

### 1.2 检索结论

**未发现任何直接研究 CUBE 的已发表论文、定理、反例或 OEIS 条目。** 检索覆盖 OpenAlex、Crossref、arXiv、OEIS、定理库 TheoremDB 和通用网页检索；关键词包括 prime power divisors / powerful binomial coefficients / cubeful binomial coefficients / \(\binom{3p}{p}\bmod p^6\) / prime divisors of binomial coefficient minus 3 等。

明确区分：

- **不是**“\(\binom{3p^a}{p^a}-3\) 无平方因子”或“无立方因子”这类一般问题；CUBE 只排除 **\(r>p\) 的立方因子**，允许 \(p\) 自身和小于 \(p\) 的素数出现高次幂。这个不对称形式在文献中未找到对应研究。
- **不是**“\(\binom N K\) 的素数幂因子”问题。后者有大量经典文献，但 \(\binom N K\) 与 \(\binom N K-3\) 的因子结构没有已知传递关系。

### 1.3 最接近的文献（均只是相似，不可直接引用为 CUBE 的证明）

| 文献 | 内容 | 与 CUBE 的关系 |
|---|---|---|
| A. Granville, *On the scarcity of powerful binomial coefficients*, Mathematika 46 (1999), 397–410. [DOI 10.1112/S0025579300007853](https://doi.org/10.1112/S0025579300007853) | 二项式系数本身为 powerful 数的稀少性 | **不适用**：研究 \(\binom N K\) 的素因子重数，不研究 \(\binom N K-3\)。 |
| A. Granville, O. Ramaré, *Explicit bounds on exponential sums and the scarcity of squarefree binomial coefficients*, Mathematika 43 (1996), 73–107. [DOI 10.1112/S0025579300011608](https://doi.org/10.1112/S0025579300011608) | 平方自由二项式系数的稀少性 | 同上，完全不涉及 \(-3\)。 |
| P. Erdős, G. Kolesnik, *Prime power divisors of binomial coefficients*, Discrete Math. 200 (1999), 101–117. [DOI 10.1016/S0012-365X(98)00326-4](https://doi.org/10.1016/S0012-365X(98)00326-4) | \(\binom n k\) 的素数幂因子 | 研究被除数本身，不是被除数减 3。 |
| P. Goetgheluck, *On prime divisors of binomial coefficients*, Math. Comp. 51 (1988), 325–329. [DOI 10.1090/S0025-5718-1988-0942159-6](https://doi.org/10.1090/S0025-5718-1988-0942159-6) | \(\binom n k\) 的素因子定位/计算 | 只关于 \(\binom n k\)。 |
| S. Riasat, *On the Least Prime Factor of a Binomial Coefficient*, arXiv:2612.35241 (2026-12). [arXiv](https://arxiv.org/abs/2612.35241) | 研究最小素因子 \(p(n,k)\le n/k\) 及反例计数；与 CUBE 的“最小素因子”或“大素因子”均不同 | 仅同属二项式系数素因子方向；不涉及 \(-3\)，也不是立方重数。 |
| S. Pineda Montoya, *Simple prime divisors of power sums, binary recurrences and consecutive products*, Hexagon `hexagon:2612.03045v2` (2026-12-16). [链接](https://hexagonmath.org/2612.03045v2) | 声称对 \(\binom N K\) 的 simple part / powerful part 给界，并有条件证明某些 \(k\) 的单重素因子；页面自述“混合人工与 AI 生成”，**未评审** | **相似但不同**：对象仍为 \(\binom N K\) 本身，不是 \(\binom N K-3\)；不可作为 CUBE 依据。 |

补充的“相似线索”：

- A. Granville, *Arithmetic properties of binomial coefficients I*, CMS Conf. Proc. 20 (1997), 253–275，[在线全文](https://www.cecm.sfu.ca/organics/papers/granville/paper/binomial/html/binomial.html)：二项式系数 mod 素数幂的 digit/carry 公式，是工具而非 CUBE 定理。
- 经典的 Sylvester–Schur/Erdős 结果保证某些区间内有大于 \(k\) 的素因子整除乘积/二项式系数，但都是**整除 \(\binom N K\) 的素因子**，无法给出 \(v_r(\binom N K-3)\) 的信息；当 \(r^3\mid \binom N K-3\) 时，\(\binom N K\equiv3\pmod{r^3}\)，与“\(r\mid\binom N K\)”是互斥的方向（除 \(r=3\) 外）。

### 1.4 评估与建议

- **不能把任何现有文献写成 CUBE 的证明或直接推论。** 尤其不能把 Granville–Ramaré / Granville 1999 的 powerful binomial coefficients 结果套到 \(N(p^a)-3\) 上；两者的被除数不同。
- 从方法上看，\(N(p^a)=\binom{3p^a}{p^a}-3\) 不是线性递推或 Lucas 序列，Zsigmondy/Bilu–Hanrot–Voutier 型“本原素因子”定理不适用；对固定 \(p\)，随 \(a\) 变化的 \(p\)-进结构是 \(p\)-进解析的（可用 p-adic log/Granville 展开），但这只能控制 \(p\) 自身或近 \(p\) 的因子，不能直接排除任意大素数 \(r\) 的立方。即使要证明“对固定 \(p\)，\(N(p^a)\) 无 \(r>p\) 的立方因子”也看不出已有结果；反过来，现有数据（`r2-cube` 组）也没有反例。
- 建议 r2-cube：继续以完全分解/ECM 数值推进为主；理论上若要引用文献，只能引“powerful/simple binomial coefficient”作为背景，不得引为 CUBE 定理。若最终主报告需要把 CUBE 标为假设，当前证据支持“开放假设”而非“已知引理”。

---

## 2. \(c_p\ge 6\)、super-Wolstenholme 与 “order 2”

### 2.1 层级关系（与项目内结果一致）

令
\[
c_p:=v_p\!\left(\binom{3p}{p}-3\right),\qquad
w_p:=v_p\!\left(\binom{2p-1}{p-1}-1\right)
\quad(p\ge5).
\]
已知（Wolstenholme 定理的推广，Meštrović 2015 §6 eq.(35)；亦见 `th-wolstenholme`）：

- 对 \(p\ge5\)，\(\binom{3p}{p}\equiv3\pmod{p^3}\)，所以 \(c_p\ge3\)；
- \(c_p=3\) 对几乎所有 \(p\)；\(c_p\ge4 \iff p\mid\operatorname{num}(B_{p-3}) \iff p\) 是 Wolstenholme 素数；已知 Wolstenholme 素数只有 \(16843,2124679\)（[OEIS A088164](https://oeis.org/A088164)）；
- 对 \(p\ge7\)（项目 `th-wolstenholme` 定理 B）：
  \[
  p^5\mid\binom{3p}{p}-3 \iff p^5\mid\binom{2p-1}{p-1}-1
  \iff p^4\mid H_{p-1}.
  \]
  因此 \(c_p\ge5 \iff w_p\ge5 \iff p\) 是 mod \(p^5\) 的 **super-Wolstenholme 素数**。

所以：

\[
c_p\ge6 \;\Longrightarrow\; c_p\ge5 \;\Longleftrightarrow\; w_p\ge5
\;\Longrightarrow\; p\text{ 是 Wolstenholme 素数}.
\]

需要注意的强弱关系：

- **McIntosh 猜想**：不存在素数 \(p\) 使 \(\binom{2p-1}{p-1}\equiv1\pmod{p^5}\)，即不存在 super-Wolstenholme 素数（等价于不存在 \(c_p\ge5\)，\(p\ge7\)）。它**严格强于**目标 \(H\)：\(\forall p,\ c_p<6\)。因为 \(H\) 允许 \(c_p=5\)（mod \(p^5\) 成立但 mod \(p^6\) 失败），而 McIntosh 排除 \(c_p=5\) 与 \(c_p\ge6\) 两种。
- 因此：**若能证明 McIntosh 猜想，则 H 立即成立**；反过来，只证明 H 并不解决 McIntosh 猜想。文献中没有对 \(c_p\ge6\) 的直接判定定理；对该问题的专门研究也未发现，它目前只以本项目/Left to Solve 的分解步骤形式出现。
- 已知数值：\(c_{16843}=c_{2124679}=4\)（`th-wolstenholme` 定理 E；`r2` 计算组亦复核），其余 \(p<10^{11}\) 的 Wolstenholme 素数不存在（Booker 等），且这两个素数均不满足 mod \(p^5\)（由 \(c_p=4\) 直接推出），故 **\(p<10^{11}\) 没有 \(c_p\ge5\) 的素数，更没有 \(c_p\ge6\) 的素数**。\(c_p\ge6\) 的反例只可能来自某个未知的 super-Wolstenholme 素数，而这样的素数至今一个都不知道。

### 2.2 文献与术语

| 文献 | 关键内容 | 用途/限制 |
|---|---|---|
| R. J. McIntosh, *On the converse of Wolstenholme's Theorem*, Acta Arith. 71 (1995), 381–389. [DOI 10.4064/aa-71-4-381-389](https://doi.org/10.4064/aa-71-4-381-389) | 定义 Wolstenholme 素数；提出/陈述“不存在 mod \(p^5\) 的素数”的猜想 | 术语源头、猜想出处；不能作为证明。 |
| R. McIntosh, E. Roettger, *A search for Fibonacci-Wieferich and Wolstenholme primes*, Math. Comp. 76 (2007), 2087–2094. [DOI 10.1090/S0025-5718-07-01955-2](https://doi.org/10.1090/S0025-5718-07-01955-2) | 将 Wolstenholme 素数搜索推进到 \(10^9\) | 计算范围，非证明。 |
| A. R. Booker, S. Hathi, M. J. Mossinghoff, T. S. Trudgian, *Wolstenholme and Vandiver primes*, Ramanujan J. 58 (2022), 913–941；arXiv:2101.11157 (2021). [DOI 10.1007/s11139-021-00438-3](https://doi.org/10.1007/s11139-021-00438-3) · [arXiv](https://arxiv.org/abs/2101.11157) | 证明 \(10^{11}\) 以下 Wolstenholme 素数只有 \(16843,2124679\)。正文明确写：“One might define a **super-Wolstenholme prime** by requiring a congruence in (1.1) to hold modulo a higher power of \(p\)”；并写“In [18] McIntosh conjectured that no super-Wolstenholme primes exist.” | **术语与范围的权威出处**；但只搜索到 mod \(p^4\) 层，mod \(p^5\) 的排除还需两个已知素数各自不满足 \(p^5\)（由本项目的 \(c_p=4\) 或 Kumar 2026 给出）。 |
| C. Aebi, G. Cairns, *Wolstenholme again*, Elem. Math. 70 (2015), 125–130；arXiv:1502.05750. [DOI 10.4171/em/285](https://doi.org/10.4171/em/285) · [arXiv](https://arxiv.org/abs/1502.05750) | 对 \(p\ge7\) 给出 mod \(p^5\) 条件的等价组：\(p^5\mid\binom{2p-1}{p-1}-1 \iff p^4\mid H_{p-1} \iff p^3\mid H^{(2)}_{p-1} \iff p^2\mid B_{p^3-p^2-2}\)（亦见其摘要：等价 Helou–Terjanian 的一组同余） | 可直接用于把 super-Wolstenholme 条件换成 harmonic/Bernoulli 形式。 |
| C. Aebi, G. Cairns, *Wolstenholme and Morley, primes and pseudoprimes*, arXiv:1306.2005 (2013). [arXiv](https://arxiv.org/abs/1306.2005) | 定义合数 \(n\) 的“Wolstenholme pseudoprime of order \(k\)”：\(\binom{2n-1}{n-1}\equiv1\pmod{n^k}\)；并证明 \(p^2\) 是 order 2 伪素数 \(\iff p\) 是 Wolstenholme 素数 | **“order 2”在文献中的实际用法是伪素数的阶，不是素数的阶。** |
| R. Meštrović, *Congruences for Wolstenholme primes*, Czechoslovak Math. J. 65 (2015), 237–253；arXiv:1108.4178. [DOI 10.1007/s10587-015-0171-8](https://doi.org/10.1007/s10587-015-0171-8) | mod \(p^8\) 的 Wolstenholme 素数同余与等价判据；§6 eq.(35) 给 \(\binom{3p}{p}\equiv3\pmod{p^3}\) | 背景/工具；不是 \(c_p\ge6\) 的判定。 |
| C. Helou, G. Terjanian, *On Wolstenholme's theorem and its converse*, J. Number Theory 128 (2008), 475–499. [DOI 10.1016/j.jnt.2007.06.008](https://doi.org/10.1016/j.jnt.2007.06.008) | 给出 \(\binom{np}{mp}\) 模 \(p^6\) 的显式公式（含 \(B_{p^3-p^2-2}, B_{p-3}, B_{p-5}\)）及 converse 结果 | **直接可用**：导出 \(c_p\ge6\) 的 Bernoulli 判据（`th-wolstenholme` 定理 C 的基础）。 |
| W. Kehila, *An Extension of Wolstenholme's Theorem by Binomial Coefficients*, Integers 26 (2026), #A32, published 2026-02-20. [PDF](https://math.colgate.edu/~integers/aa32/aa32.pdf) · [DOI 10.5281/zenodo.18714452](https://doi.org/10.5281/zenodo.18714452) | 扩展 p-adic 中值定理；Theorem 10（\(p\ge11,t\in\mathbb N\)）：\(\binom{tp}{p}\equiv t+(-t^5+2t^4-t^2)pH_{p-1}(1)+t^3(t-1)^2p^2H_{p-1}(1,1)\pmod{p^7}\)，并有 mod \(p^6\)、mod \(p^5\) 版本；另有 \(\binom{np}{kp}\) 的显式公式 | **直接可用且已发表**：取 \(t=3\) 得 \(\binom{3p}{p}\equiv3-90pH_{p-1}(1)+108p^2H_{p-1}(1,1)\pmod{p^7}\)（\(p\ge11\)），对 \(r2\)-\(p6\) 的 \(p^6/p^7\) 判据是现成工具。 |
| S. Kumar, *Lucas' Theorem modulo \(p^n\) via Harmonic sums*, arXiv:2610.25248 (2026-10). [arXiv](https://arxiv.org/abs/2610.25248) | 用 harmonic sums 给 \(\binom{np}{kp}\bmod p^n\) 的判据；正文写 McIntosh 猜想、并指出 \(16843,2124679\) 均不满足 mod \(p^5\)，故 \((0,0)\notin D(p^5)\) 对 \(p<10^{11}\) 成立；另有若干几何点判据 | **预印本**，未评审；可作为最新综述/交叉验证，但不是 \(c_p\ge6\) 的证明。 |
| L. Carofiglio, L. De Filpo, A. Gambini, *\(p\)-adic valuation of harmonic sums and their connections with Wolstenholme primes*, Indian J. Pure Appl. Math. 55 (2023), 555–566. [DOI 10.1007/s13226-023-00387-1](https://doi.org/10.1007/s13226-023-00387-1) · [arXiv:2303.15010](https://arxiv.org/abs/2303.15010) | harmonic sums 的 \(p\)-进赋值与 Wolstenholme 素数的联系 | 背景/工具，不是直接判定。 |

### 2.3 “Wolstenholme prime of order 2” 术语警告

检索 OEIS、arXiv、Crossref/OpenAlex 与通用网页，**没有发现**把 “order 2” 用于 Wolstenholme 素数、并具有标准含义的用法。文献中实际存在的是：

1. **Wolstenholme prime**：\(p\mid\operatorname{num}(B_{p-3})\)，等价于 mod \(p^4\)；已知 \(16843,2124679\)。
2. **super-Wolstenholme prime**：Booker 等（2022）明确提出的定义，指 (1.1) 模更高的 \(p\) 幂成立；McIntosh 猜想不存在；最常指 mod \(p^5\)（维基百科等非正式地称 “doubly Wolstenholme”）。
3. **Wolstenholme pseudoprime of order \(k\)**：Aebi–Cairns（2013）对**合数** \(n\) 的定义，指同余模 \(n^k\) 成立；order 2 指 \(n^2\)，且 \(p^2\) 是 order-2 伪素数当且仅当 \(p\) 是 Wolstenholme 素数。**这不是“素数 \(p\) 的阶为 2”**。

建议主报告统一写成：

- 若指 \(p^5\mid\binom{2p-1}{p-1}-1\)（等价 \(c_p\ge5\)）：写 **super-Wolstenholme prime**（或直接写条件）；
- 若想表达 \(p^2\mid\operatorname{num}(B_{p-3})\)：**直接写 \(v_p(B_{p-3})\ge2\)**，不要用 “order 2”，因为未找到标准名称；并注意这不是已知两个 Wolstenholme 素数满足的条件（它们 \(v_p(B_{p-3})=1\)），也不与 \(c_p\ge6\) 自动等价；
- 若指 \(c_p\ge6\)：直接写 \(v_p(\binom{3p}{p}-3)\ge6\)，或“满足 \(c_p\ge6\) 的素数”。这是本项目定义的概念，不是文献既有术语。

### 2.4 结论

- **直接回答**：截至快照，没有任何已发表论文研究/解决 \(c_p\ge6\)；也没有已知的 \(c_p\ge5\) 或 \(c_p\ge6\) 素数。\(c_p\ge6\Rightarrow\) super-Wolstenholme；故 H 的证明至少要处理“super-Wolstenholme 素数可能给出 \(c_p=6\)”这一情形，且严格弱于 McIntosh 猜想（允许 \(c_p=5\)）。\(p<10^{11}\) 已完全排除（此时仅 \(16843,2124679\) 有 \(c_p=4\)，均为 4<6）。
- **可直接用于 r2-p6**：Helou–Terjanian（2008）的 mod \(p^6\) 公式 + Kehila（2026）的 mod \(p^7\) 公式 + Aebi–Cairns（2015）的 \(p^5\) 等价形式；Booker 等（2022）提供 \(10^{11}\) 范围与 “super-Wolstenholme” 术语。Kumar（2026）与 \(c_p=4\) 的计算可作为交叉验证。
- **仍需原创**：把 \(c_p\ge6\) 的 Bernoulli/harmonic 判据化为对所有素数的排除；文献没有现成结论。

---

## 3. L7：\(\binom{3\cdot5^e}{5^e}\not\equiv7\pmod8\)

### 3.1 二进结构：Kummer / fibbinary

对任意 \(n\ge1\)，由 Legendre 公式
\[
v_2\!\left(\binom{3n}{n}\right)=s_2(n)+s_2(2n)-s_2(3n)=2s_2(n)-s_2(3n),
\]
其中 \(s_2\) 为二进制数字和。由 Kummer 定理，这也等于二进制下 \(n+2n\) 的进位次数。

因此：
\[
\binom{3n}{n}\text{ 为奇数}\iff n+2n\text{ 无二进制进位}
\iff n\text{ 的二进制展开不含相邻的 }1
\iff n\text{ 是 fibbinary 数}.
\]
即 \(n\in\text{A003714}\)（fibbinary numbers，[OEIS A003714](https://oeis.org/A003714)）。这正是 [OEIS A085357](https://oeis.org/A085357) 的 comment：\(\binom{3n}{n}\bmod2\) 是 fibbinary 数的特征函数；A085357 还给出递推 \(a(2n)=a(4n+1)=a(n),\ a(4n+3)=0\)。

由此立刻有：

- \(L\)（\(5^e\) 的二进制含相邻 1）对 \(e\ge2\) 成立时，\(\binom{3\cdot5^e}{5^e}\) 为偶数，故不可能 \(\equiv7\pmod8\)；
- 所以 **\(L\Rightarrow L7\)**（\(e=1\) 时 \(5=101_2\) 为 fibbinary，直接算得 \(\binom{15}{5}=3003\equiv3\pmod8\ne7\)；\(L\) 通常只对 \(e\ge2\) 断言，或把 \(e=1\) 单独验证）；
- 反过来 **\(L7\) 严格弱于 \(L\)**：若某个 \(e\ge2\) 的 \(5^e\) 恰为 fibbinary，则 \(\binom{3\cdot5^e}{5^e}\) 为奇数，可能取 \(1,3,5,7\) 中的任一值；L7 只排除取 7 的情形。项目内 `th-q5` 已验证 \(L\) 对 \(e\ge2\) 不成立（即 \(5^e\) 在验证范围内都不是 fibbinary），因此在该范围内 L7 实际等价于“\(5^e\) 非 fibbinary”；但这只是有限验证，不是证明。

### 3.2 mod 8 的显式文献

\(\binom N K\bmod8\) 只依赖 \(N,K\) 的二进制表示的有限窗口（因为 \(8=2^3\)）。可用的标准文献：

- K. S. Davis, W. A. Webb, *Lucas' Theorem for Prime Powers*, European J. Combin. 11 (1990), 229–233. [DOI 10.1016/S0195-6698(13)80122-9](https://doi.org/10.1016/S0195-6698(13)80122-9)：把 Lucas 定理推广到素数幂模。
- A. Granville, *Zaphod Beeblebrox's brain and the fifty-ninth row of Pascal's triangle*, Amer. Math. Monthly 99 (1992), 318–331. [DOI 10.1080/00029890.1992.11995855](https://doi.org/10.1080/00029890.1992.11995855)；更正：Amer. Math. Monthly 104 (1997), 848–851. [DOI 10.1080/00029890.1997.11990728](https://doi.org/10.1080/00029890.1997.11990728)。
- J. G. Huard, B. K. Spearman, K. S. Williams, *Pascal's Triangle (mod 8)*, European J. Combin. 19 (1998), 45–62. [DOI 10.1006/eujc.1997.0146](https://doi.org/10.1006/eujc.1997.0146)：修正并扩展 Granville 1992，给出 mod 8 的窗口公式与行内各余数计数。

这些结果说明：\(n\mapsto\binom{3n}{n}\bmod8\) 是 **2-自动序列**（2-automatic），可由有限自动机在 \(n\) 的二进制数字上读取。**但没有文献把该自动机限制到 \(n=5^e\) 并证明永不取 7**；检索未发现专门研究 \(\binom{3\cdot5^e}{5^e}\bmod8\) 的论文、OEIS 条目或定理。

### 3.3 本报告独立复核：fibbinary 中 \(\binom{3n}{n}\equiv7\pmod8\) 经常出现

[`checks/check_fibbinary_mod8.py`](checks/check_fibbinary_mod8.py) 用标准单位部乘积公式计算 \(\binom{3n}{n}\bmod8\)，先对 \(1\le n\le149\) 与 `math.comb` 全部核对一致，然后枚举所有奇数 fibbinary \(n\le10^8\)（共 \(196{,}418\) 个）：

```text
odd fibbinary n <= 10^8: 196418
residue counts: {1: 47190, 3: 50982, 5: 50738, 7: 47508}
first odd fibbinary n with C(3n,n) == 7 (mod 8):
[137, 145, 265, 289, 521, 549, 553, 577, 581, 593, 649, 657, 1033, ...]
number of such n: 47508
```

要点：

- 在 fibbinary 范围内，四个奇余数 \(1,3,5,7\) 约占各 \(1/4\)；\(\equiv7\pmod8\) 占 \(47{,}508/196{,}418\approx24.2\%\)。因此 **不存在“fibbinary \(\Rightarrow\binom{3n}{n}\not\equiv7\pmod8\)”这样的自动机一般定理**；L7 必须使用 \(5^e\) 的特殊性。
- 最小例子 \(n=137\)：\(137=10001001_2\)（无相邻 1），且 \(\binom{411}{137}\equiv7\pmod8\)（直接验证）。
- 这与 `th-q5` 的第一轮偶数通过者完全吻合：\(n=274=2\cdot137\)，由 2-adic 提升公式
  \[
  \binom{3(2N)}{2N}\equiv5\binom{3N}{N}\pmod8\quad(N\text{ 奇})
  \]
  得 \(\binom{822}{274}\equiv5\cdot7\equiv3\pmod8\)。也就是说，\(n=274\) 之所以通过 2-adic 必要条件，正是因为它的一半 \(137\in S_7\)；这解释了“第一轮偶数通过者”的来源，也说明 \(S_7\) 并非空集或稀疏到可忽略。
- 记
  \[
  S_7:=\left\{n\ge1:\ n\text{ 为奇数 fibbinary 且 }\binom{3n}{n}\equiv7\pmod8\right\}.
  \]
  则 \(S_7\) 是 2-自动集，且 L7 等价于
  \[
  \{5^e:e\ge1\}\cap S_7=\varnothing.
  \]
  这是一道“自动集与指数序列的交”问题，不是单纯的局部同余。

### 3.4 相关的开放 digit 问题

- **[OEIS A118738](https://oeis.org/A118738)**：\(a(n)=5^n\) 的二进制数字和（即二进制中 1 的个数）。OEIS 评论中提出 \(a(n)/n\to\log_4 5\) 的猜想（M. F. Hasler, 2024）。[Left to Solve: A118738](https://lefttosolve.com/p/oeis-a118738) 当前为 **open**（页面显示 0/2 steps proved，至少 9 人尝试、7 条 dead-end notes）。
  - 该问题研究的是 \(5^n\) 二进制中 1 的**平均个数**，并不直接排除相邻 1；它不蕴含 L 或 L7，反之亦然。但它清楚表明：目前没有对 \(5^n\) 二进制数字分布（更不用说相邻 1）的强定理；一般的 Stewart/Senge–Straus 下界只有 \(s_2(5^n)\gg \log n/\log\log n\) 量级，远不足以控制相邻性。
- **Erdős 三进制猜想**：\(T=\{n:2^n\text{ 的三进制展开不含数字 }2\}\) 猜想有限。这是“\(k\)-自动集与 \(2^n\)”同类问题的著名开放例。Narkiewicz 给 \(\#(T\cap[1,N])\ll N^{\log2/\log3}\)；Han Yu, *Ternary expansions of \(2^n\)*, arXiv:2611.35742 (2026-11-26). [arXiv](https://arxiv.org/abs/2611.35742) 将其改进为 \(\ll N^{\log2/\log3-\delta}\)，但**有限性仍开放**。这不能用于 L7，只说明“自动机 + 幂序列”一般没有现成有限性定理。
- A. Granville 的 1997 在线论文给出 mod 素数幂的 digit 公式，可用于把 \(S_7\) 显式自动机化，但对“\(5^e\) 是否命中 \(S_7\)”没有给出判定。

### 3.5 结论

- **未发现任何证明或反例**；L7 目前是开放的幂序列—自动集交问题。
- **不能用“自动机/周期性”一句话带过**：虽然 \(n\mapsto\binom{3n}{n}\bmod8\) 是 2-自动的，但 \(5^e\) 与 2 的幂乘法独立；Cobham 定理只给非最终周期性，不给沿 \(5^e\) 的有限性/空集判定。\(n=137\) 的例子说明 \(S_7\) 在 fibbinary 中并不空，且约占四分之一。
- **可作为 r2 的中间结论**：若能证明 \(5^e\notin S_7\)（例如证明 \(5^e\) 非 fibbinary，即 L，足够；或更弱地证明其二进制在模 8 窗口上永不落入 \(S_7\) 的状态），则 L7 成立。现有数值（\(e\le10^6\)）支持 L7；但文献无证明。

---

## 4. M3：\(\binom{3\cdot2^a}{2^a}\not\equiv3\pmod{125}\)

### 4.1 5-adic 无进位语言

若 \(5\mid\binom{3\cdot2^a}{2^a}\)，则其模 125 不可能等于 3。因此 M3 只需研究
\[
5\nmid\binom{3n}{n}\quad(n=2^a).
\]
由 Kummer 定理（或 Lucas 定理），\(5\nmid\binom{3n}{n}\) 当且仅当在 5 进制中计算 \(n+2n\) 时**没有任何进位**。`th-q5` 已将该条件写成 \(n\) 的 5 进制展开（从高位到低位）属于正则语言：
\[
\mathcal L=\{0,1\}\cup\{2^k3:k\ge0\}
\]
的串接（有限长度；即每个“块”是单个 \(0/1\)，或 \(2^k3\)）。等价地，从低位到高位两状态自动机：

- 状态 0：读 \(0,1\) 留在状态 0；读 \(3\) 进入状态 1；读 \(2,4\) 拒绝；
- 状态 1：读 \(0,1\) 回到状态 0；读 \(2\) 留在状态 1；读 \(3,4\) 拒绝。

因此
\[
M3 \iff \forall a\ge1,\quad (2^a)_5\in\mathcal L\ \text{时}\ \binom{3\cdot2^a}{2^a}\equiv3\pmod{125}\ \text{不成立}.
\]
注意 \(\mathcal L\) **允许非末位数字 3**（如 \(2^4=16=31_5\in\mathcal L\)，3 在非末位），也**允许缺少数字 4**；所以它比“没有 4”或“没有非末位 3”的条件不同。

### 4.2 本报告独立复核

[`checks/check_base5_2a.py`](checks/check_base5_2a.py) 从 \(2^0=1\) 起逐位乘 2 生成 5 进制数字到 \(a\le20000\)：

```text
a <= 20000
no digit 4: 9 [1, 3, 4, 5, 7, 8, 13, 15, 20]
carry-free (5 does not divide C): [3, 4, 7]
A116943 zeros (no 4, no non-final 3): [1, 3, 5, 7, 8]
```

解读：

- 在 \(1\le a\le20000\) 中，\(\mathcal L\) 只接受 \(a=3,4,7\)：\(2^3=8=13_5\)、\(2^4=16=31_5\)、\(2^7=128=1003_5\)。对这三个 \(a\)，\(\binom{3\cdot2^a}{2^a}\bmod125\) 分别为 \(96,22,52\)（`th-q5` 表），均不等于 3；故 \(a\ge1\) 范围内 M3 到 20000 成立（\(a=0\) 时 \(n=1\)，\(\binom31=3\)，对应 M3 排除的 \(a=0\)）。
- A116943 在 \(a\ge1\) 的零点为 \(\{1,3,5,7,8\}\)（另有 \(a=0\) 也为 0）；因此到 20000 为止 \(a\ge9\) 恒正，与 OEIS 评论所称 Rusin 验证到 \(50000\) 一致（本报告一致复核见前：小 \(a\) 的计数与 OEIS 前 16 项完全吻合）。注意 \(a=3,7\) 属于接受语言且 A116943=0，而 \(a=4\) 属于接受语言但 A116943=1（有非末位 3）——两者不是包含关系。
- “没有数字 4”的 \(a\) 有 \(1,3,4,5,7,8,13,15,20\)，但其中 \(13,15,20\) 不在 \(\mathcal L\)（含不被允许的数字 2/3 结构），故 **“\(2^a\) 的五进制必出现 4”即便成立也不足以证明 M3**。类似地，\(\mathcal L\) 中允许非末位 3（如 \(a=4\)），所以下面 A116943 的开放猜想与 M3 不是包含关系。
- 独立复核与 `th-q5` 的有限结果一致；它只是数值证据，不是对所有 \(a\) 的证明。

### 4.3 文献：没有 M3/H5 的定理，只有相邻的开放 digit 猜想

- **[OEIS A116943](https://oeis.org/A116943)**：\(a(n)=2^n\) 的 5 进制展开中数字 4 的个数加上“非末位数字 3”的个数。F. Adams-Watters 在 A038003 评论中猜想：\(2^n\) 对 \(n\ge9\) 一定含一个 4 或一个非末位 3（等价地，A116943 在 \(n\ge9\) 恒正；也等价于 [OEIS A094389](https://oeis.org/A094389) 的奇数 Catalan 数末位十进制数在 \(n\ge9\) 恒为 5）。OEIS 评论称已验证到 \(n<50000\)（David Rusin, 2009），但**未证明**。[Left to Solve: A116943](https://lefttosolve.com/p/oeis-a116943) 为 **open**；页面显示仅 1/2 steps proved，至少 16 人尝试。
  - 与 M3 的关系：A116943 的猜想比“接受语言”弱/不同——\(\mathcal L\) 允许非末位 3（如 \(31_5\)，A116943 计数为正），也允许没有 4；反过来 A116943 为正（有 4 或有非末位 3）并不排除该数属于 \(\mathcal L\) 或以其他方式使 \(\binom{3n}{n}\equiv3\pmod{125}\)。**因此 A116943 的猜想不能直接推出 M3**；它只说明 \(2^a\) 的 5 进制 digit 限制本身就是著名开放问题。
- **Han Yu, *Ternary expansions of \(2^n\)***, arXiv:2611.35742 (2026-11-26). [arXiv](https://arxiv.org/abs/2611.35742)：同类“\(2^n\) 的数字限制”问题；只给计数幂节省，有限性仍开放。与 M3 无直接蕴含。
- **B. Dumitru, *Counting powers of two with few odd decimal digits***, Hexagon `hexagon:2612.03265v2` (2026-12-17). [链接](https://hexagonmath.org/2612.03265v2)：未评审（页面自述混合人工/AI 生成），研究 \(2^n\) 十进制中奇数位少的情形，与 base-5 M3 不同；仅作“\(2^n\) 数字限制仍是活跃方向”的背景。
- `[未发现]` 任何论文/定理证明 M3、H5 或对满足 \((2^a)_5\in\mathcal L\) 的 \(a\) 给出完整分类；也未见其反例。检索范围包括 OpenAlex、Crossref、arXiv、OEIS、Left to Solve 和通用网页；搜索词含 “base 5 digits of powers of 2”“2^n base 5 restricted digits”“A116943” 等。此领域无 MathSciNet/zbMATH 全文权限，不能排除遗漏，但未发现可引用的正面结果。
- 一般下界（Senge–Straus、Stewart 等）只保证 \(2^a\) 的 base-5 数字数/非零位数有弱下界，远不足以证明它必含 4 或落入/避开 \(\mathcal L\)；与 `th-q5` 的评估一致。

### 4.4 结论

- **未发现证明或反例；M3 仍是开放的自动集—幂序列交问题。** 5-adic 语言 \(\mathcal L\) 只把条件整理成有限状态，不能判定 \(2^a\) 是否永远避开某状态。
- 若要沿“5-adic 无进位”路线推进，关键是证明所有 \(a\ge8\) 的 \(2^a\) 都不在 \(\mathcal L\)；现有 OEIS A116943 猜想（及其等价 A094389）比 M3 更弱/不同，不能代用。文献中也没有“幂序列在自动集中的无限性”一般定理；只能寻找幂的特殊算术性质（如 5-adic/2-adic 展开之间的相互作用）。
- **可直接用**：Granville 1997 / Davis–Webb 1990 的 mod \(5^3\) 窗口公式（可验证/自动机化 \(\binom{3n}{n}\bmod125\)），以及 Kummer 的进位语言。**不可用**：A116943 的验证或猜想本身不是 M3 的证明。

---

## 5. Granville、自动序列与 p-adic 对数工具

### 5.1 二项式系数 mod 素数幂

| 工具/文献 | 内容 | 对本题的用法 |
|---|---|---|
| A. Granville, *Arithmetic properties of binomial coefficients I*, CMS Conf. Proc. 20 (1997), 253–275. [在线全文](https://www.cecm.sfu.ca/organics/papers/granville/paper/binomial/html/binomial.html) | 用 base-\(p\) 数字和进位给出 \(\binom{n}{m}\bmod p^q\) 的显式公式 | 对 \(q=3\) 的 mod 8 / mod 125 可直接机器化；是 L7/M3 自动机的显式基础。 |
| K. S. Davis, W. A. Webb, *Lucas' Theorem for Prime Powers*, European J. Combin. 11 (1990), 229–233. [DOI](https://doi.org/10.1016/S0195-6698(13)80122-9) | 素数幂模的 Lucas 型公式 | 同上；也是 mod 8 计数论文的起点。 |
| J. G. Huard, B. K. Spearman, K. S. Williams, *Pascal's Triangle (mod 8)*, European J. Combin. 19 (1998), 45–62. [DOI](https://doi.org/10.1006/eujc.1997.0146) | 完整 mod 8 结构；修正 Granville 1992 | 计算/验证 \(S_7\) 的最直接文献。 |
| E. Rowland, R. Yassawi, *Automatic congruences for diagonals of rational functions*, J. Théor. Nombres Bordeaux 27 (2015), 245–288. [DOI 10.5802/jtnb.901](https://doi.org/10.5802/jtnb.901) · [arXiv:1310.8635](https://arxiv.org/abs/1310.8635) | 基于 Denef–Lipshitz，给出有理函数对角线的模 \(p^\alpha\) 自动机；\(\binom{3n}{n}\) 是代数/对角型序列，故其 mod \(p^\alpha\) 是 \(p\)-自动的（除有限多个 \(p\) 外） | 为“L7/M3 是自动机问题”提供正式依据；**不**提供“沿 \(5^e/2^a\) 判定”的算法。 |
| E. Rowland, *Lucas' Theorem Modulo \(p^2\)*, Amer. Math. Monthly 129 (2022), 846–855. [DOI 10.1080/00029890.2022.2038004](https://doi.org/10.1080/00029890.2022.2038004) | 用 Pascal 三角形对称性刻画 Lucas 定理 mod \(p^2\) 成立的 digit 对 | 理解 mod 素数幂的 digit 条件；对 \(q=3\) 不直接替代 Granville。 |
| S. Kumar, *Lucas' Theorem modulo \(p^n\) via Harmonic sums*, arXiv:2610.25248 (2026). [arXiv](https://arxiv.org/abs/2610.25248) | harmonic sums 形式的 \(\binom{np}{kp}\bmod p^n\) 判据；包含 \((0,0)\notin D(p^5)\) 对 \(p<10^{11}\) 的陈述 | 最新预印本交叉验证；用于 \(c_p\) 的 mod \(p^6\) 判据可读，但不能作为已评审定理。 |

### 5.2 p-adic 对数、调和和与 Bernoulli

- P. Lombaers, *Generalizations of Wolstenholme's theorem via the p-adic logarithm*, Integers 20 (2020), #A42. [PDF](https://math.colgate.edu/~integers/u42/u42.pdf)：用 p-adic log 把 \(\binom{2p-1}{p-1}\) 写成 harmonic sums，并给 Wolstenholme 型同余。适合作为 \(c_p\) 展开的方法论来源。
- A. M. Robert, M. Zuber, *The Kazandzidis supercongruences. A simple proof and an application*, Rend. Sem. Mat. Univ. Padova 94 (1995). [Numdam PDF](https://numdam.org/article/RSMUP_1995__94__235_0.pdf)：用 p-adic Morita gamma 给 Kazandzidis 超同余的简化证明。
- C. Helou, G. Terjanian (2008)，见 §2.2：\(\binom{np}{mp}\bmod p^6\) 的显式公式（Bernoulli 项）；是 \(c_p\ge6\) 判据的直接来源。
- C. Aebi, G. Cairns (2015)，见 §2.2：mod \(p^5\) 条件的四项等价。
- W. Kehila (2026)，见 §2.2：Theorem 10 把 \(\binom{tp}{p}\) 展开到 mod \(p^7\)，直接覆盖 \(c_p\) 的 \(p^6\) 层；该文已发表于 Integers 26。
- R. Meštrović (2015)、L. Carofiglio–L. De Filpo–A. Gambini (2023)，见 §2.2：Wolstenholme 素数的同余/ harmonic sums 赋值工具。
- X. Lin, *\(p\)-adic \(L\)-functions and classical congruences*, Acta Arith. 194 (2020), 29–49. [DOI 10.4064/aa181207-2-5](https://doi.org/10.4064/aa181207-2-5)：p-adic L-函数视角的经典同余（背景/工具；不直接给 \(c_p\ge6\)）。

### 5.3 自动序列沿幂序列：为什么不能“自动判定”

1. 对固定素数 \(p\) 与指数 \(q\)，序列 \(a_n:=\binom{3n}{n}\bmod p^q\) 是 \(p\)-自动的（Granville/Davis–Webb 显式，或 Rowland–Yassawi 的一般定理）。所以 \(S_7\)（L7 的坏集）是 2-自动集，M3 对应的坏集是 5-自动集。
2. 但 L7 问的是 \(5^e\)（对 2-自动集），M3 问的是 \(2^a\)（对 5-自动集）。**乘法独立的底数**导致不能把自动机沿 \(5^e\) 或 \(2^a\) 直接迭代：自动机读的是 base-2（分别是 base-5）数字，而 \(5^e\) 的 base-2 数字或 \(2^a\) 的 base-5 数字没有已知的有限描述。
3. 已知理论：
   - Cobham 定理（A. Cobham, *On the base-dependence of sets of numbers recognizable by finite automata*, Math. Systems Theory 3 (1969), 186–192. [DOI 10.1007/BF01746527](https://doi.org/10.1007/BF01746527)）只说明如果一个集合同时是 \(k\)-自动与 \(l\)-自动（乘法独立），则最终周期；它**不**判定一个 \(k\)-自动集是否包含某个指数序列。
   - Christol 定理（G. Christol, *Ensembles presque périodiques \(k\)-reconnaissables*, Theoret. Comput. Sci. 9 (1979), 141–145. [DOI 10.1016/0304-3975(79)90011-2](https://doi.org/10.1016/0304-3975(79)90011-2)）与代数幂级数 mod \(p\) 的自动性；标准教材：J.-P. Allouche, J. Shallit, *Automatic Sequences*, Cambridge Univ. Press, 2003. [DOI 10.1017/CBO9780511546563](https://doi.org/10.1017/CBO9780511546563)。这些给结构，不给幂序列交的判定。
   - 具体开放例子：Erdős 三进制猜想（\(2^n\) 的 base 3 避免数字 2）、A118738（\(5^n\) 二进制重量）、A116943（\(2^n\) base 5 的数字 4/非末位 3）。它们都是“自动/数字限制 vs 幂序列”的开放问题；本题 L7/M3 属于同一类，不能引一个“自动序列定理”解决。
4. 因而自动机/正则语言的价值是：把 L7、M3 化简成干净的有限状态命题，便于寻找更强的算术不变量；**不能**作为证明的终点。若 r2 组要投入，建议把目标转为寻找 \(5^e\)（或 \(2^a\)）在相应自动机状态上的额外约束（如模 \(2^k\)、模 \(5^k\) 的进位链），而非试图判定一般自动集与幂序列的交。

---

## 6. A005809 / TheoremDB P11704：最新状态与 2026 进展

### 6.1 OEIS A005809

截至 2027-01-01 抓取（页面 footer：Last modified December 31 20:44 EST 2026）：

- `[OEIS A005809](https://oeis.org/A005809)`：\(a(n)=\binom{3n}{n}\)。
- Detlefs 2013-03-23 评论仍标为 **Conjecture**：“a(n)==3 (mod n^3) iff n is an odd prime.” 其后 Peter Bala（2014-12-28）指出素数方向是 Wolstenholme 定理的已知推广（Meštrović §6 eq.(35)）。
- **未出现证明、反例或 “proved” 更新。**

### 6.2 TheoremDB P11704

快照文件 [`theoremdb_p11704.json`](theoremdb_p11704.json)（`snapshot_at: 2027-01-01T01:45:04+00:00`）：

- 页面：[https://theoremdb.org/statements/P11704/](https://theoremdb.org/statements/P11704/)
- API：[https://api.theoremdb.org/v1/statements/P11704](https://api.theoremdb.org/v1/statements/P11704)
- 标题：“A cubic-modulus primality criterion from binomial(3n,n)”；来源 `https://oeis.org/A005809` comment[5]。
- `public_status.resolution.state = "open"`，label “Open”，reason：“No complete answer has passed resolution review.”
- Lean：`state = "none"`，`verified=false`；`hasInformalProof=false`、`hasFormalization=false`（快照字段）。
- 计数：`proofs=0, counterexamples=0, computations=0, traces=0, reviews=0, open_problems=0, related_statements=1, artifacts=0`；`by_evidence`: self_reported 1 / sourced 1（仅 OEIS 来源关系）。
- **无任何已提交证明/反例/形式化。**

### 6.3 Left to Solve

[https://lefttosolve.com/p/oeis-a005809](https://lefttosolve.com/p/oeis-a005809) 快照（2027-01-01，本地保存 [`lts_a005809.html`](lts_a005809.html)）：

- 状态：**Open**，“No verified solution yet”。
- 进度：“1 of 3 steps proved · 33%”（仅素数方向已证；converse 是目标）。
- 参与：“At least 12 people tried, the last on 28 December”；“Handed back 25 times”；“One open pull request was refused”；“7 notes, 6 of them say dead end”。
- Lean 目标：`∀ n : ℕ, 1 < n → (Nat.choose (3*n) n ≡ 3 [MOD n^3] ↔ Nat.Prime n ∧ n%2 = 1)`。
- 说明：LTS 的 “1 of 3 steps proved” 对应其自身分解，不等于主猜想已解决。

### 6.4 2026 年新进展（唯一直接相关：有限计算预印本）

**F. Ceballos Rastello, *Composite solutions of three congruences of Detlefs for Franel numbers and binomial coefficients up to ten million*, Zenodo preprint, 2026-12-23.** [DOI 10.5281/zenodo.25511426](https://doi.org/10.5281/zenodo.25511426)

- **性质**：未评审预印本；摘要自述使用 AI 辅助（“With artificial intelligence as an assistant...”）；Zenodo 域从本机不可达，以下依据 OpenAlex 元数据/摘要（[`oa_detlefs.json`](oa_detlefs.json)）与摘要全文，**未读 PDF**。
- **摘要要点**：
  - 研究 Detlefs 的三个素数刻画：Franel numbers、\(\binom{3n}{n}\)、\(\binom{4n}{n}\) 的 mod \(n^3\) 同余；
  - 证明（据摘要）对 **\(n<10{,}000{,}000\)** 没有合数解；
  - 用 Lucas 定理筛后分别剩 \(788,618,614\) 个候选，两套独立测试全部拒绝；
  - 搜索过程用 Lean + Mathlib 形式化，摘要称 Comparator 接受该证明（仅三条标准公理），并实际编译运行；
  - 摘要明确写：“Beyond that range, the three conjectures remain open.”
- **怎么用**：可作为“A005809 已计算核验到 \(10^7\)（据 2026-12 未评审预印本）”的引用；**不能**作为定理。若主报告只引用已评审来源，则此项应放“最新预印本/数值进展”而非“已知结果”。注意它自述范围是 \(10^7\)，不要与更早更远的非正式说法混用。

### 6.5 需要排除的混淆：97921 与 219781 不是 A005809 的反例

**R. Blanco Gómez, *Open statements in core entries of the OEIS, II: further proofs and three refutations*, Zenodo preprint, 2026-10-05.** [DOI 10.5281/zenodo.23150465](https://doi.org/10.5281/zenodo.23150465)

- 未评审预印本、AI 辅助（摘要明确说 Claude 参与搜索、证明与写作）；同样只从 OpenAlex 摘要获取，未读全文。
- 摘要称：在 OEIS core entries 中再证明 33 条陈述，并反驳 3 个猜想；其中两个是 “two characterizations of the primes by G. Detlefs”，最小反例为
  \[
  97921=181\cdot541,\qquad 219781=271\cdot811.
  \]
  另有一个是 P. Bala 的 Euler 数纯周期性（模 27 失败）。摘要没有说这两个 Detlefs 刻画是 A005809 或 A005810；**从数值看也不可能是 A005809**。
- **本报告直接计算**（[`checks/check_detlefs_counterexamples.py`](checks/check_detlefs_counterexamples.py)；CRT + 素数幂阶乘单位部，已与 `math.comb` 在多组样例核对）：

```text
n = 97921  factors = [181, 541]  n^3 = 938917686360961
  C(2n,n) mod n^3 = 739281735706059
  C(3n,n) mod n^3 = 617464194296961   (target 3: False)
  C(4n,n) mod n^3 = 136893035657349
n = 219781 factors = [271, 811]  n^3 = 10616232843756541
  C(2n,n) mod n^3 = 3036498218014709
  C(3n,n) mod n^3 = 1314466450295377   (target 3: False)
  C(4n,n) mod n^3 = 9916091455993279
```

  同时这两个数 \(C(kn,n)\bmod n^3\) 对 \(k=2,4\) 也不等于 \(2,4\)（mod \(n\)、mod \(n^2\) 亦不命中）。两个数本身在 OEIS A212424（Frobenius pseudoprimes w.r.t. Fibonacci polynomial \(x^2-x-1\)）之中；[OEIS A212424](https://oeis.org/A212424) 的项含 97921、219781。它们很可能是 Detlefs 关于其他二项式/伪素数判据的反例，但**不是 A005809 的反例，也不影响 P11704 的 open 状态**。
- 另检索到若干 2026 “converse of Wolstenholme” 预印本（如 Zenodo DOI 10.5281/zenodo.24739839 等）及 2026 OEIS Open 综述（arXiv:2608.11941）；它们处理的是 \(\binom{2n-1}{n-1}\)、\(\binom{4n}{n}\) 或别的 OEIS 猜想，**未发现其解决 A005809**。引用前需逐条核对对象，不能仅凭 “Wolstenholme converse” / “Detlefs” 关键词归入 A005809。

### 6.6 结论

- 截至 2027-01-01，**A005809 的 Detlefs 猜想与 TheoremDB P11704 仍开放**：无已发表证明、无已发表反例、无 Lean 证明；LTS 仍 1/3 steps。
- 2026 年唯一直接新增是 Ceballos Rastello 的 \(n<10^7\) 计算预印本（未评审），把已验证范围推进（并声称 Lean 形式化正确性）；范围外仍开放。
- Blanco Gómez 的 97921/219781 是**其他 Detlefs 猜想的反例**；本报告用直接模 \(n^3\) 计算排除了它们对 A005809 的反例可能。主报告若提到该文，务必加此澄清。

---

## 7. “可直接用” vs “只是相似”总表

### 7.1 可直接用于本项目论证/计算

| 资源 | 可直接支持什么 | 备注 |
|---|---|---|
| Helou–Terjanian 2008 [DOI](https://doi.org/10.1016/j.jnt.2007.06.008) | \(\binom{np}{mp}\bmod p^6\) 的 Bernoulli 公式；推导 \(c_p\ge6\) 判据 | 已发表；`th-wolstenholme` 定理 C 的基础。 |
| Kehila 2026 [PDF](https://math.colgate.edu/~integers/aa32/aa32.pdf) / [DOI](https://doi.org/10.5281/zenodo.18714452) | \(\binom{tp}{p}\bmod p^7\) 公式（Theorem 10），取 \(t=3\) 得 \(c_p\) 的 \(p^6/p^7\) 层 | 已发表（Integers）；直接可用。 |
| Aebi–Cairns 2015 [DOI](https://doi.org/10.4171/em/285) | mod \(p^5\) 条件与 \(H_{p-1}, H^{(2)}_{p-1}, B_{p^3-p^2-2}\) 的等价 | 把 super-Wolstenholme 条件换形式。 |
| McIntosh 1995 [DOI](https://doi.org/10.4064/aa-71-4-381-389)；Booker 等 2022 [DOI](https://doi.org/10.1007/s11139-021-00438-3) | 猜想出处、super-Wolstenholme 术语、Wolstenholme 素数搜索到 \(10^{11}\) | Booker 正文明确术语与 McIntosh 猜想。 |
| McIntosh–Roettger 2007 [DOI](https://doi.org/10.1090/S0025-5718-07-01955-2) | 搜索到 \(10^9\) 的历史记录 | 计算背景。 |
| Meštrović 2015 [DOI](https://doi.org/10.1007/s10587-015-0171-8) | Wolfstenholme 素数 mod \(p^8\) 同余、\(\binom{3p}{p}\equiv3\pmod{p^3}\) 的引用 | 背景/方法。 |
| Granville 1992/1997 [1992](https://doi.org/10.1080/00029890.1992.11995855) [1997](https://www.cecm.sfu.ca/organics/papers/granville/paper/binomial/html/binomial.html)；Davis–Webb 1990 [DOI](https://doi.org/10.1016/S0195-6698(13)80122-9)；Huard–Spearman–Williams 1998 [DOI](https://doi.org/10.1006/eujc.1997.0146) | mod 8、mod 125 的显式 digit 公式；L7/M3 的自动机化 | mod 8 请用 Huard 等修正版。 |
| Rowland–Yassawi 2015 [DOI](https://doi.org/10.5802/jtnb.901) | \(\binom{3n}{n}\bmod p^\alpha\) 的 \(p\)-自动性证明 | 只给结构，不能判幂序列。 |
| Rowland 2022 [DOI](https://doi.org/10.1080/00029890.2022.2038004)；Kumar 2026 [arXiv](https://arxiv.org/abs/2610.25248) | Lucas mod \(p^2\)/mod \(p^n\) 的 harmonic sum 判据 | Kumar 为预印本，注意标注。 |
| OEIS A085357 [链接](https://oeis.org/A085357)；A003714 [链接](https://oeis.org/A003714) | \(\binom{3n}{n}\) 奇 \(\iff n\) fibbinary | 自算与 Kummer 的交叉验证。 |
| OEIS A005809 [链接](https://oeis.org/A005809)；TheoremDB [链接](https://theoremdb.org/statements/P11704/)；LTS [链接](https://lefttosolve.com/p/oeis-a005809) | 主猜想/公开状态 | 快照 2027-01-01。 |
| Ceballos Rastello 2026 [DOI](https://doi.org/10.5281/zenodo.25511426) | \(n<10^7\) 的合数解排除（据摘要） | 未评审预印本、AI 辅助；仅作数值进展。 |
| 本报告脚本 [`checks/`](checks/) | fibbinary mod 8 扫描、Detlefs 反例排除、base-5 数字到 20000 | 可复现；见 §8。 |

### 7.2 相似/背景，不能直接用作证明

| 资源 | 为什么只是相似 |
|---|---|
| Granville 1999 [DOI](https://doi.org/10.1112/S0025579300007853)；Granville–Ramaré 1996 [DOI](https://doi.org/10.1112/S0025579300011608)；Erdős–Kolesnik 1999 [DOI](https://doi.org/10.1016/S0012-365X(98)00326-4)；Goetgheluck 1988 [DOI](https://doi.org/10.1090/S0025-5718-1988-0942159-6) | 研究 \(\binom N K\) 本身的素数幂因子，不是 \(\binom N K-3\)；与 CUBE 无传递。 |
| Riasat 2026 [arXiv](https://arxiv.org/abs/2612.35241)；Pineda Montoya Hexagon [链接](https://hexagonmath.org/2612.03045v2) | 最小素因子/单重素因子/二项式系数本身；Pineda 文未评审且页面声明混合 AI 生成；不涉及 CUBE。 |
| Aebi–Cairns 2013 [arXiv](https://arxiv.org/abs/1306.2005) | 只用于澄清 “order 2” 是伪素数的阶，不是素数阶。 |
| A118738 [OEIS](https://oeis.org/A118738) / [LTS](https://lefttosolve.com/p/oeis-a118738) | \(5^n\) 二进制平均重量；不直接排除相邻 1；与 L/L7 不互推。 |
| A116943 [OEIS](https://oeis.org/A116943) / [LTS](https://lefttosolve.com/p/oeis-a116943)；A094389 [OEIS](https://oeis.org/A094389) | \(2^n\) base 5 的 4/非末位 3 计数；与 M3 的接受语言不包含；只是相邻开放 digit 问题。 |
| Han Yu 2026 [arXiv](https://arxiv.org/abs/2611.35742)；Dumitru Hexagon [链接](https://hexagonmath.org/2612.03265v2)；A188533 [OEIS](https://oeis.org/A188533) | 其他底数/其他幂的数字限制研究；不处理 L7/M3；Dumitru 未评审。 |
| Blanco Gómez 2026 [DOI](https://doi.org/10.5281/zenodo.23150465) | 97921、219781 是其他 Detlefs 猜想的反例；本报告已数值排除其为 A005809 反例。 |
| “Wolstenholme prime of order 2” | 未找到标准用法；应改用 super-Wolstenholme 或直接写 \(v_p(B_{p-3})\ge2\)/\(c_p\ge6\)。 |

---

## 8. 复现材料与命令

工作目录：`D:\数学\.pm\lead\work_2c7\sub2\r2-lit\`

### 8.1 自算脚本

1. [`checks/check_fibbinary_mod8.py`](checks/check_fibbinary_mod8.py) —— fibbinary + mod 8
   ```bash
   cd "D:/数学/.pm/lead/work_2c7/sub2/r2-lit"
   PYTHONIOENCODING=utf-8 python checks/check_fibbinary_mod8.py | tee checks/check_fibbinary_mod8.log
   ```
   输出：公式对 \(1\le n\le149\) 与 `math.comb` 全等；\(n\le10^8\) 的奇数 fibbinary 共 196418 个；余数分布 `{1:47190, 3:50982, 5:50738, 7:47508}`；最小 \(C\equiv7\pmod8\) 的 fibbinary 为 137；共 47508 个。

2. [`checks/check_detlefs_counterexamples.py`](checks/check_detlefs_counterexamples.py) —— 排除 97921/219781 为 A005809 反例
   ```bash
   PYTHONIOENCODING=utf-8 python checks/check_detlefs_counterexamples.py | tee checks/check_detlefs_counterexamples.log
   ```
   输出：97921 的 \(\binom{3n}{n}\bmod n^3=617464194296961\)；219781 的为 \(1314466450295377\)；均不为 3；\(\binom{2n}{n},\binom{4n}{n}\) 相应也不等于 2、4。

3. [`checks/check_base5_2a.py`](checks/check_base5_2a.py) —— \(2^a\) base 5 到 \(a\le20000\)
   ```bash
   PYTHONIOENCODING=utf-8 python checks/check_base5_2a.py | tee checks/check_base5_2a.log
   ```
   输出：无数字 4 的 \(a\) 为 `[1,3,4,5,7,8,13,15,20]`；无进位（5 不整除）的 \(a\) 为 `[3,4,7]`；A116943 零点（\(a\ge1\)）为 `[1,3,5,7,8]`。

### 8.2 本地证据文件

| 文件 | 内容 |
|---|---|
| [`aa32.pdf`](aa32.pdf), [`aa32.txt`](aa32.txt) | Kehila 2026, Integers #A32 全文与抽取文本（Theorem 10、mod \(p^7\) 公式） |
| [`u42.pdf`](u42.pdf) | Lombaers 2020, Integers #A42 全文 |
| [`booker.pdf`](booker.pdf) | Booker–Hathi–Mossinghoff–Trudgian, arXiv:2101.11157 前几页（super-Wolstenholme/McIntosh 原文） |
| [`a188533.html`](a188533.html) | OEIS A188533 快照（相似线索，非直接相关） |
| [`kumar.html`](kumar.html) | Kumar 2026 arXiv HTML（McIntosh/\(p<10^{11}\) 段） |
| [`oeisopen.html`](oeisopen.html) | arXiv:2608.11941 HTML（检查 A005809 未出现；仅另一个 Detlefs 2021 猜想） |
| [`lts_a005809.html`](lts_a005809.html) | Left to Solve A005809 快照 |
| [`theoremdb_p11704.json`](theoremdb_p11704.json) | TheoremDB P11704 完整 API 快照 |
| [`oa_detlefs.json`](oa_detlefs.json), [`oa_oeis.json`](oa_oeis.json) | OpenAlex 元数据/摘要（两个 Zenodo 预印本；Zenodo 本机不可达） |

### 8.3 主要外部链接（便于复核）

- 主状态：[A005809](https://oeis.org/A005809) · [TheoremDB P11704](https://theoremdb.org/statements/P11704/) · [LTS A005809](https://lefttosolve.com/p/oeis-a005809)
- 相关开放记录：[A118738](https://oeis.org/A118738) · [LTS A118738](https://lefttosolve.com/p/oeis-a118738) · [A116943](https://oeis.org/A116943) · [LTS A116943](https://lefttosolve.com/p/oeis-a116943) · [A094389](https://oeis.org/A094389) · [A088164](https://oeis.org/A088164)
- 2026 预印本：[Ceballos Rastello](https://doi.org/10.5281/zenodo.25511426) · [Blanco Gómez](https://doi.org/10.5281/zenodo.23150465) · [Kumar](https://arxiv.org/abs/2610.25248) · [Han Yu](https://arxiv.org/abs/2611.35742)
- 已发表核心：[Helou–Terjanian](https://doi.org/10.1016/j.jnt.2007.06.008) · [Kehila](https://math.colgate.edu/~integers/aa32/aa32.pdf) · [Aebi–Cairns](https://doi.org/10.4171/em/285) · [Booker 等](https://doi.org/10.1007/s11139-021-00438-3) · [McIntosh](https://doi.org/10.4064/aa-71-4-381-389) · [Granville 1997](https://www.cecm.sfu.ca/organics/papers/granville/paper/binomial/html/binomial.html) · [Davis–Webb](https://doi.org/10.1016/S0195-6698(13)80122-9) · [Huard–Spearman–Williams](https://doi.org/10.1006/eujc.1997.0146) · [Rowland–Yassawi](https://doi.org/10.5802/jtnb.901) · [Rowland 2022](https://doi.org/10.1080/00029890.2022.2038004) · [Lombaers](https://math.colgate.edu/~integers/u42/u42.pdf) · [Lin](https://doi.org/10.4064/aa181207-2-5) · [Carofiglio 等](https://doi.org/10.1007/s13226-023-00387-1)
- 相关但不可混用：[Riasat 2026](https://arxiv.org/abs/2612.35241) · [Pineda Montoya Hexagon](https://hexagonmath.org/2612.03045v2) · [Dumitru Hexagon](https://hexagonmath.org/2612.03265v2) · [Granville 1999](https://doi.org/10.1112/S0025579300007853) · [Granville–Ramaré](https://doi.org/10.1112/S0025579300011608) · [Erdős–Kolesnik](https://doi.org/10.1016/S0012-365X(98)00326-4) · [Goetgheluck](https://doi.org/10.1090/S0025-5718-1988-0942159-6) · [Aebi–Cairns 2013](https://arxiv.org/abs/1306.2005)

---

## 9. 局限与未决

1. **数据库覆盖**：未访问 MathSciNet/zbMATH 全文库；OpenAlex/Crossref 的索引对 2026 年新预印本、非英文文献、OEIS 评论中的零散结果可能不全。因此所有 “未发现” 均应读作 “截至快照未检索到”，不是不存在性证明。
2. **Zenodo 全文**：本机 `zenodo.org` DNS 不可解析，Ceballos Rastello 与 Blanco Gómez 两篇仅依据 OpenAlex 摘要与元数据；未读 PDF、未核对其 Lean 代码与 Comparator 接受声明。两者均为未评审、自述 AI 辅助，不能视为同行评审结论。
3. **Hexagon 预印本**：页面自述人工/AI 混合生成且未评审；其关于 powerful/simple binomial coefficients 的陈述未在正式期刊核实，本报告只列为相似线索。
4. **已发表论文的阅读深度**：Booker 等、Granville 系列、Helou–Terjanian、Aebi–Cairns、Meštrović 等主要依据摘要/Crossref 元数据与可获取 PDF 片段；Kehila 与 Kumar 读了较详细正文/HTML；u42 读了首页。定理表述以期刊/arXiv 页面为准；若主报告需要逐字引用，建议再核对原文页码。
5. **本报告自算范围**：fibbinary 扫描 \(n\le10^8\)、base-5 到 \(a\le20000\)、97921/219781 两个数的 mod \(n^3\) 均有限；脚本与日志已保存，但不能替代证明。`th-q5` 的更远数值（\(e\le10^6, a\le10^{10}\)）见项目内报告，本报告未重新运行。
6. **“super-Wolstenholme” 语义**：Booker 等用 “higher power” 泛称；本报告按文献中最常见用法取 mod \(p^5\)（即 \(c_p\ge5\) 对应 \(w_p\ge5\)）。若有人把 mod \(p^6\) 也称 super，需要按上下文明确写指数；本报告所有涉及 \(c_p\ge6\) 的结论都用显式条件表达。

---

## 10. 给 lead 的建议（一句话版）

- **CUBE**：在报告中明确定位为开放假设；不要引 Granville/Erdős–Kolesnik 作证明；计算组继续用完全分解/ECM 找反例或扩大核验。
- **\(c_p\ge6\)**：把它作为“比 McIntosh 猜想弱、比已知搜索强”的新条件写清楚；技术工具选 Helou–Terjanian（2008）+ Kehila（2026）+ Aebi–Cairns（2015）；不要用 “order 2” 这一非标准术语；若主报告需要“super-Wolstenholme”的权威引用，用 Booker 等（2022）正文，而不是 Wikipedia。
- **L7/M3**：现有文献给的是自动机/正则语言工具和相邻的开放 digit 猜想（A118738、A116943/A094389），没有任何现成定理能推出 L7 或 M3。把 \(n=137\) 的观察与 \(n=274\) 的解释写进技术说明，有助于团队理解为什么 2-adic 通过者会出现。
- **A005809/P11704**：按 2027-01-01 快照仍为 open；新进展仅 \(10^7\) 未评审 Lean 计算预印本；务必加入“97921/219781 不是 A005809 反例”的澄清，避免被二手摘要误导。

---

*报告完。所有引用均为公开可解析 URL/DOI；下载与自算证据保存在本目录，脚本可复现。*
