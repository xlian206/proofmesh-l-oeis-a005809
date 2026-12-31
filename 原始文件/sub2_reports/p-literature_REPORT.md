# 命题 P / P′ 文献与已知结果侦查报告

- 执行：subagent **p-literature**（根/lead：`lead`）
- 时间：2026-12-31 23:47 — 2027-01-01 00:30（Asia/Shanghai）
- 范围：文献检索 + 已知定理核对 + 对修正后候选集的独立数值复核/有限范围扫描
- 重要：本报告严格区分 **严格证明 / 数值证据 / 猜想与未解问题**。除注明“已证”的引用定理外，所有扫描均为有限范围数值结果，不是证明。

---

## 0. 结论摘要（先看这里）

1. **命题 P 原表述为假（已严格复核）**。按修正后的候选集（Kummer 无进位自动机）扫描发现：
   - `q=19, m1=2681754075=3^7·5^2·7^3·11·13`：`19∤m1`, `P⁺(m1)=13<19`，但 `19³ | C(3m1,m1)−3`；
   - `q=19, m2=1473154452000000=2^8·3^14·5^6·7·11`：`19∤m2`, `P⁺(m2)=11<19`，但 `19³ | C(3m2,m2)−3`。
   二者用 **两套独立算法**（lead 的 `modbin` 表方法与本人实现的 Granville 公式 `granville_verify.py`）复核一致：`C mod 19²=3`, `C mod 19³=3`, 而 `C mod 19⁴` 分别为 `27439`、`123465`，故 `v_19(C−3)=3` 恰好。Granville 实现在 80 组随机输入上与 `modbin`/精确 `comb` 0 失配。
   扩大的有限范围扫描还在 `q=29,37,41,43` 找到更多同类命中（见 §3），**全部满足 `3 | m`**。
2. **P′（加 `3∤m`）在现有文献中没有定理覆盖，也未在扫描范围内找到反例**。它是原 P 的自然修正：若 `n=q^e m` 且 `3|m`，则 `n>3` 被 3 整除，已由 `p=3` 分支处理；所以只有 `3∤m` 的 `n` 才需要最大素因子 q 处的论证。因此 P′ 是“最大素因子路线”真正需要的残留命题，**目前应视为公开的、远强于现有 S-单位数字结果的特定命题**。
3. **文献中没有任何工作研究** `q-光滑 + 进位自动机/受限 q 进制数字` 的有限性/分类，也没有研究 `C(3m,m) ≡ 3 (mod q³)` 对一般或光滑 `m` 的逆命题。最接近的：
   - 固定“非零数字个数”的 S-单位有限性：Senge–Straus (1973)、Stewart (1980)、Bugeaud (2016/2018) 等；**不覆盖固定数字集/自动机但非零位数无界**的情形。
   - Erdős #406（`2^n` 三进制只用 0,1）**仍是公开未解**，与本题同型但更特殊。
   - Cumberbatch (2025+) 只处理 `|D|=b−1`（几乎不限制数字）的光滑数渐近计数；不覆盖 `|D|≈q/3` 或 `{0,1}`。
   - 二项式 mod `p³` 的工具箱是 Kummer/Lucas/Granville + Ljunggren/Jacobsthal + Glaisher/Wolstenholme 理论；Detlefs 猜想只有素数方向已知，合数方向公开未解。
4. **类比“局部-整体反例 / 最大素因子路线失败”的文献**主要是 Wolstenholme 逆命题（Jones 问题）与 Wolstenholme 素数：存在特殊素数 `p=16843, 2124679` 使 `p⁴ | C(2p−1,p−1)−1`，且 `p²` 是 `W₂` 型合数解；但在 Jones 问题中**至今无合数反例**，且已有若干“最大素因子/进位”型部分结果（Hussein 2018 等）。这些是结构类比，不是 Detlefs 猜想的定理。

---

## 1. 命题、候选修正与 P 的反例

### 1.1 记号与必要条件

`a(n)=C(3n,n)`。Detlefs 猜想：对 `n>1`，`n³ | C(3n,n)−3 ⇔ n 为奇素数`（素数方向由 Wolstenholme 型同余已知；见 §2.2）。

命题 P（原简报）：

> `q≥5` 素数，`q∤m`，`m>1`：若 `q³ | C(3m,m)−3`，则 `P⁺(m)>q`（即 `m` 不可能是 `q`-光滑的）。

**候选的 Kummer 必要条件**（lead 中途修正，已核对）：
`q³ | C(3m,m)−3` ⇒ `q ∤ C(3m,m)`（否则 `C−3 ≡ −3 ≢ 0 (mod q)`）。由 Kummer 定理，`q ∤ C(3m,m)` ⇔ 在 `q` 进制中 `m + 2m` **没有进位**。把 `2m` 的进位记为 `c_i∈{0,1}`，`m` 的数字为 `d_i`，则
`2d_i + c_i = e_i + q c_{i+1}`，`0≤e_i<q`，无进位条件为 `d_i + e_i ≤ q−1`。
这是一个 2-状态自动机；**不是**逐位 `d_i ≤ (q−1)/3` 的简单限制（`q=5` 时状态 0 允许数字 `{0,1,3}`，状态 1 允许 `{0,1,2}`，其中 `d_0≠0` 因 `q∤m`）。我用 `modbin.no_carry_double` 验证了与 Kummer 定义一致。

随后再做 **Lucas 过滤**：若 `q∤C(3m,m)`，则 `C(3m,m) ≡ ∏_i C((3m)_i, m_i) (mod q)`；要求 `C(3m,m) ≡ 3 (mod q)`，最后再用 `modbin.binom_mod_prime_power(3m,m,q,3)` 检验 `mod q³`。

### 1.2 P 的反例（严格复核，q=19）

| m | 素因数分解 | P⁺(m) | m mod 19 | C(3m,m) mod 19² | mod 19³ | mod 19⁴ | v₃(m) |
|---|---|---|---|---|---|---|---|
| 2681754075 | `3^7·5^2·7^3·11·13` | 13 | 6 | 3 | 3 | 27439 | 7 |
| 1473154452000000 | `2^8·3^14·5^6·7·11` | 11 | 5 | 3 | 3 | 123465 | 14 |

- 两者均 `19∤m`、`m>1`、`m` 是 19-光滑（事实上分别为 13-光滑、11-光滑），且 `19³ | C(3m,m)−3`，但 `P⁺(m)<19`。所以 **P 原表述被严格否定**。
- 复核细节：
  - `modbin.binom_mod_prime_power(3m,m,19,3)`（Granville 表方法）与 `granville_verify.py`（独立实现 Granville 1997 Theorem 1，含符号因子 `(−1)^{e_{q−1}}`）均给出 `C mod 19³=3`。
  - `granville_verify.py` 先对 40 组小 n（直接与 `math.comb` 比较）和 40 组随机大 n（与 `modbin` 比较，含 mod 19³ 与 19⁴）校验，0 失配。
  - 两例 `C mod 19⁴` 分别为 `27439`、`123465`，均 `≠3`，故 `v_19(C−3)=3`（恰好为 3，不是模 19⁴ 也成立）。
- 注：`m=6` 曾被旧条件当作 q=5 候选，但 `C(18,6)=18564 ≡ 4 (mod 5)`，Lucas 即失败；修正后的 q=5 候选不止 3 的幂，见 §3。

### 1.3 P′ 的表述

> **P′**：`q≥5` 素数，`q∤m`，`m>1`，`3∤m`；若 `q³ | C(3m,m)−3`，则 `P⁺(m)>q`。
> 等价地：不存在 `m>1`、`3∤m`、`P⁺(m)<q` 使 `q³ | C(3m,m)−3`。

为什么加 `3∤m`：若 `n=q^e m` 且 `3|m`，则 `3|n, n>3`；按简报，`p=3` 分支已证“3 的倍数中只有 n=3 满足 `n³|C(3n,n)−3`”，故这类 `n` 已自动出局，不需要在 q 处论证。于是最大素因子路线只需处理 `3∤m` 的 `n`。这正是 P′ 的意义。

**关键观察（数值）**：所有找到的 P-反例 m 都被 3 整除（`v₃(m)=7,14,4,2,3,13,6,3,1,5`，见 §3）。所以它们不违反 P′，也不构成 Detlefs 猜想的反例候选（`n=19m1` 等被 3 整除，`p=3` 分支即可排除）。但“是否所有非平凡命中都满足 3|m”目前只是有限范围观察，**没有证明**。

---

## 2. 文献侦查（按 lead 的四个问题）

### 2.1 问题 (1)：q-光滑数且 q 进制数字受限（进位自动机/受限数字集）的已知结果

**结论：没有定理覆盖本题的“固定数字集/自动机、非零位数无界”情形。** 现有结果分三类：

#### (a) 固定“非零数字个数” k 的 S-单位有限性（有严格定理，但 k 是固定的！）

- **Senge–Straus (1973)**：对整数 `a≥1, b≥2`，设 `c_b(a^n)` 为 `a^n` 的 `b` 进制展开的非零数字个数；则
  `lim_{n→∞} c_b(a^n) = ∞ ⇔ log a / log b 无理`。
  出处：H. G. Senge, E. G. Straus, *PV-numbers and sets of multiplicity*, Period. Math. Hungar. **3** (1973), no. 1, 93–100, DOI 10.1007/BF02018464（Springer 页面已核对卷页）。此定理**只**说非零数字个数趋于无穷；对 `a=2,b=3` 它不排除 `2^n` 的三进制数字全在 `{0,1}`（Erdős #406），因为那种情况下非零数字个数也可以趋于无穷。
- **Stewart (1980)**：若 `log a/log b` 无理，则 `c_b(a^n) > log n/(log log n + C) − 1`（n>4），给出显式下界；出自 C. L. Stewart, *On the representation of an integer in two different bases*, J. Reine Angew. Math. **319** (1980), 63–72。
- **Bugeaud (2016/2018)**：设 `u_j^(k)` 为升序排列的、不被 `b` 整除且 `b` 进制展开至多 `k` 个非零数字的正整数。
  - **Theorem 1.1**：对 `b≥2, k≥2` 整数、`ε>0`、有限非空素数集 `S`，有 `[u_j^(k)]_S < (u_j^(k))^ε` 对充分大 `j` 成立（`[n]_S` 为 n 的 S-部分）；特别地最大素因子 `P[u_j^(k)] → ∞`。证明用 Schmidt 子空间定理。
  - **Theorem 1.2**：`k=3` 时有效下界 `P[u_j^(3)] > (1−ε) log log u · log log log u / log log log log u`；`k=2` 时有 Stewart/Bugeaud–Evertse 型估计。
  - **Corollary 1.3**：充分大的、不被 `b` 整除且满足某种“很光滑”条件的整数至少有 4 个非零 `b` 进制数字。
  - 出处：Y. Bugeaud, *On the digital representation of integers with bounded prime factors*, arXiv:1609.07926 (2016)；正式发表：**Osaka J. Math. 55 (2018), no. 2, 315–324**（zbMATH 6870391 已核对）。原文明确指出问题“是否只有有限多个光滑数有很少非零数字”，但定理只对**固定 k** 成立；作者在 §4 还提出若干公开问题（如 `2^m+2^n+1` 的 S-部分估计等）。
  - **适用性限制**：本题限定的是**数字集**（`D={0,1}` 或进位自动机），非零数字个数可以随 `m` 增大而无限增长；Bugeaud 的 k 固定定理不能推出任何有限性结论。`q=5` 的 9 个候选到 `5^1000` 仍只有 9 个，部分候选（如 `6291456`）的非零数字位数并不小；它们恰好落在光滑数集合中，属于“自动机数字集 ∩ S-单位”而非“固定非零位数”。

#### (b) Perfect powers + 少数数字 / 固定个数非零数字（也不覆盖）

- Corvaja–Zannier, *S-unit points on analytic hypersurfaces*, Ann. Sci. Éc. Norm. Supér. (4) **38** (2005), no. 1, 76–92（NUMDAM: `ASENS_2005_4_38_1_76_0`）。
- Corvaja–Zannier, *Finiteness of odd perfect powers with four nonzero binary digits*, Ann. Inst. Fourier (Grenoble) **63** (2013), no. 2, 715–731（NUMDAM `AIF_2013__63_2_715_0`）。
- Bennett–Bugeaud–Mignotte, *Perfect powers with few binary digits and related Diophantine problems*, Math. Proc. Cambridge Philos. Soc. **153** (2012), 525–540；II，Ann. Sc. Norm. Super. Pisa Cl. Sci. (5) **12** (2013), 941–953；Bennett, *Perfect powers with three digits*, Mathematika **60** (2014), 66–84。
- Darsana N, Parvathi S Nair, Sudhansu Sekhar Rout, *Perfect powers with few digits and S-unit coefficients*, arXiv:2610.08310 (2026-10-06)：Theorem 1.1 证 `y^d = 1 + c_1 g^{m_1} + c_2 g^{m_2} + c_3 g^{m_3}`（`c_i` 为 S-单位）对固定 d 只有有限多解；Theorem 1.2 证 `y^q = 1 + g^{m_1}+...+g^{m_4}` 的指数 q 有有效上界（在附加条件下）。仍是“固定少数非零数字/perfect power”型，**不是**“任意多受限数字的 S-单位有限性”。
- 这些工作说明：一旦数字位数/指数结构更灵活，现有 Subspace Theorem 方法就失效。

#### (c) 同型公开问题：Erdős #406（三进制 0/1 数字的 2 的幂）

- **问题**：是否只有有限多个 `2^n` 在 3 进制展开中只用数字 0,1？已知 `1=1_3`, `4=11_3`, `256=100111_3` 三个；Saye 的数值验证表明 `16≤n≤5.9×10^21` 时 `2^n` 含每个三进制数字。
- **状态**：截至检索（页面/2026 年论文）仍为 **open**。见 https://www.erdosproblems.com/406 及论坛 https://www.erdosproblems.com/forum/thread/406 。
- **相关严格结果**：
  - J. C. Lagarias, *Ternary expansions of powers of 2*, J. London Math. Soc. (2) **79** (2009)，DOI 10.1112/jlms/jdn080，arXiv:math/0512006：对 3-adic 动力系统 `λ·2^n` 证“无限多次落入三进制 Cantor 集的输入集合”很小；给出 Hausdorff 维数等结果，**没有**证明 #406。
  - W. Abram, J. C. Lagarias, *Intersections of multiplicative translates of 3-adic Cantor sets*, J. Fractal Geom. **1** (2014), 349–390，arXiv:1308.3133：三进制 Cantor 集（数字 0,1）的乘法平移有限交可化为有限自动机，其 Hausdorff 维数为 `log(代数整数)`；但这是 3-adic 几何/维数结论，不涉及“交点是否为整数/光滑数”。
  - M. A. Idowu, *Repunit Coordinates for the Erdős Ternary-Digit Problem*, arXiv:2610.03789 (2026)：用广义四进制 repunit 给出 3-adic 同胚/提升结构，明确声明“The unresolved global integer problem remains. No proof of the Erdős conjecture is claimed.”
  - 另：Stérin–Woods, arXiv:2107.12475，说明确定 BB(15) 至少和 Erdős 三进制数字猜想一样难（侧面反映其难度）。
- **与本题的关系**：#406 是 `base=3, D={0,1}, S={2}` 的“S-单位落在 p-adic Cantor 集”问题，比 P/P′ 更特殊（单个素因子 2，无 mod q³ 同余）；它是公开未解，故同型但更一般的 P/P′ 没有任何已知定理可用。注意不能声称 P′ 等价于 #406：P′ 是光滑多素因子 + 进位自动机 + q³ 同余，二者互不包含（#406 的素数集是 {2}，数字集是 {0,1}；P′ 的候选集是正则语言且带同余）。

#### (d) 光滑数与数字限制的**计数**结果（非有限性；且数字集大小接近 b）

- J. Cumberbatch, *Smooth Integers with Restricted Digits*, IRIF numération seminar slides, 2025-04-15（https://www.irif.fr/~numeration/uploads/Main/cumberbatch_20250415.pdf）；Fields Institute talk 记录 2024-06-12（https://www.fieldsinstitute.ca/talks/Smooth-numbers-restricted-digits）。工作为 preprint/slides（标 “2025+”，未见正式期刊）。
  - 定理（slides）：`b=10` 或 `b` 充分大，`|D|=b−1`（即只缺一个数字）时，存在 `δ>0`，对充分大 `X=b^k` 及 `X^δ > y > exp((log log X)^7)`，有
    `|S(X,y) ∩ A_{k,D}| = Ψ(X,y)|A_{k,D}|/X · (1+o(1))`；
    在另一范围 `exp((log X)^{1−ε}) > y > (log X)^{c_1}` 时还需乘局部密度 `S_b S_∞`。
  - 这是“光滑与数字受限在 `|D|=b−1` 时统计独立”的计数结果；`|D|=b−1` 的光滑数达 `X^{log_b(b−1)}≈X^{1−o(1)}`，与本题 `|D|≈q/3`（正维数 <1）或 `{0,1}`（`X^{log_q |D|}`）完全不同，**不给出有限性**。
  - 历史背景（同 slides）：Dartyge–Mauduit 2000（任意限制下无穷多 almost-primes）；Maynard 2019（十进制缺某数字的素数无穷多）；Green（受限数字 k 次幂和表示）。这些都不相关于有限性。
- M. Hauck, I. E. Shparlinski, *Smooth numbers with few nonzero binary digits*, Canadian Mathematical Bulletin **67** (2024), no. 1, 74–89；DOI 10.4153/S0008439523000504（online 2023-06-20；Crossref 已核对卷期页）。据摘要/zbMATH：研究二进制中固定**少数**非零数字的光滑数计数，给出幂节省型估计；不覆盖任意多模 5/模 q 受限数字。（全文下载 403，未逐页核对；条目信息来自 Cambridge/zbMATH/Crossref。）
- 另：OEIS 检索（`"base 5" "digits 0 and 1" smooth`, `"5-smooth" "base 5"`, `"7-smooth" "base 7"` 等）未找到本题相关条目或结论；仅见 A268337（bases 3 and 5 都只含 0/1）、A235462、A126359、A215511 等邻近序列，以及 A359651/A359983 引用 Bugeaud 固定十进制非零数字定理的评论。

#### (e) “自动机/正则语言 ∩ S-单位”检索

- 用 arXiv API 查询 `all:"S-units" AND all:"digits"`、`all:"S-unit" AND all:"restricted digits"`、`all:"smooth numbers" AND all:"restricted digits"`、`all:"digits" AND all:"base" AND all:"S-units"` 等：除 arXiv:2610.08310 外无相关结果。**没有**“进位自动机 ∩ 光滑数”的定理。
- 自动机集合与稀疏交集的定量结果（如 arXiv:2304.09223 *Quantitative estimates for the size of an intersection of sparse automatic sets*）只处理不同基的稀疏自动机集合，不涉及 S-单位/光滑数。
- 结论：**问题 (1) 的答案是：现有文献没有覆盖本题数字集（`{0,1}` 或进位自动机）的 S-单位有限性/分类定理；接近的定理想定“固定非零位数”，而这里非零位数无界。**

---

### 2.2 问题 (2)：`C(3m,m) ≡ 3 (mod q³)`（q∤m）或 `C(am,bm)` 的 p-adic 同余/逆命题

**结论：没有任何文献研究 `C(3m,m) ≡ 3 (mod q³)` 对一般或光滑 `m` 的分类/逆命题；“q-光滑 m 情形”更是空白。** 可直接引用的标准工具如下：

#### (a) Kummer / Lucas / Granville

- **Kummer (1852)**：`v_p(C(n,k))` = 在 p 进制中把 k 与 n−k 相加的进位次数。本题 n=3m, k=m, n−k=2m。
- **Lucas (1878)**：若 p 进制无进位，则 `C(n,k) ≡ ∏_i C(n_i,k_i) (mod p)`。给出必要条件 `C(3m,m) ≡ 3 (mod q)`。
- **Granville (1997)**：A. Granville, *Arithmetic properties of binomial coefficients I. Binomial coefficients modulo prime powers*, CMS Conf. Proc. **20** (1997), 253–275。给出 `C(n,k) mod p^q` 的“进位 + 三位窗口”公式（q=3 时依赖三个相邻数字窗口与进位计数）。本题 `F(m) mod q³` 不是 `m` 的低位周期函数，正源于此（依赖全部数字）。

#### (b) Ljunggren / Jacobsthal / Glaisher–Wolstenholme（via Mestrovic 综述）

来源：R. Meštrović, *Wolstenholme's theorem: Its generalizations and extensions in the last hundred and fifty years (1862–2011)*, arXiv:1111.3057（下引 eq 编号均为此文；原文亦给出原始文献）。原始 1952 会议文献：V. Brun, J. O. Stubban, J. E. Fjeldstad, R. Tambs Lyche, K. E. Aubert, W. Ljunggren, E. Jacobsthal, *On the divisibility of the difference between two binomial coefficients*, Den 11te Skandinaviske Matematikerkongress (Trondheim, 1949), 42–54, Oslo, 1952。

- **eq (35)（Glaisher）**：p≥5 素数，`C(np,p) ≡ n (mod p³)`。取 n=3：`C(3p,p) ≡ 3 (mod p³)`。
- **eq (36)（Ljunggren 1952）**：p≥5，m≤n ⇒ `C(np,mp) ≡ C(n,m) (mod p³)`。
- **eq (37)（Jacobsthal 1952）**：p≥5，m≤n ⇒ `C(np,mp) ≡ C(n,m) (mod p^t)`，其中 `t = v_p(p³ n m (n−m))`；只有当 p 整除 `B_{p−3}` 时指数才可能提高。
- **eq (38)**：p≥5，非负整数 `a≥b≥c` ⇒ `C(np^a,mp^b) ≡ C(np^{a−c},mp^{b−c}) (mod p^{3+a+2b−3c})`。
- **eq (39)**：p≥5 ⇒ `C(np^a,mp^a) ≡ C(np^{a−1},mp^{a−1}) (mod p^{3a})`。
  - 取 a=b=e,c=e−1 即每步 mod p⁶（e≥2）；这支撑简报中的一步提升/`e≥2` 归约。
- **eq (15)（Glaisher）**：p≥5 素数，n≥1 ⇒ `C(np−1,p−1) ≡ 1 − (1/3)n(n−1)p³B_{p−3} (mod p⁴)`。（eq (14) 是 n=2、p≥7 的特例。）
  取 n=3 并乘 3（用 `C(np,p)=n·C(np−1,p−1)`）：
  **`C(3p,p) ≡ 3 − 6 p³ B_{p−3} (mod p⁴)`**（p≥5；p=5,7 已数值核对）。
  于是 `C(3p,p) ≡ 3 (mod p⁴) ⇔ p | numerator(B_{p−3}) ⇔ p 是 Wolstenholme prime`。
- **Wolstenholme primes**：已知只有 `16843, 2124679`（McIntosh 1995 验证无其他 `<5·10^8`；McIntosh–Roettger 2007 验证到 `10^9` 仅此两个；见 Mestrovic §7）。OEIS A088164 也记录这一点。对一般素数 p，`v_p(C(3p,p)−3)=3` 恰为 3（除非 p 是 Wolstenholme 素数）。**注意**：`m=p` 时 `q=p∤m` 不成立，故这解释的是 n 恰好为 q 倍数时的 q-adic 行为，不是反例。

#### (c) Detlefs 猜想的公开状态

- **OEIS A005809**（a(n)=C(3n,n)）：comment 有 G. Detlefs, Mar 23 2013 的猜想 `a(n)==3 (mod n^3) iff n is an odd prime`；P. Bala (2014) 评论指出素数方向来自 Wolstenholme 型推广（Mestrovic 综述 eq (35) 等）。https://oeis.org/A005809
- **Left to Solve**：https://lefttosolve.com/p/oeis-a005809 ，状态 open；页面把命题形式化为 Lean：`∀ n : ℕ, 1 < n → (Nat.choose (3*n) n ≡ 3 [MOD n^3] ↔ Nat.Prime n ∧ n % 2 = 1)`，并给出 R1/R2/R3 reductions；未见解。
- **TheoremDB P11704**：据 `P_BRIEF.md` 记录为 Open（本轮未独立访问 TheoremDB）。
- 检索 Google/arXiv/zbMATH 未发现任何论文专门研究 this congruence 的逆命题；只有 OEIS comment、Left to Solve、以及 Mestrovic 综述/Wolstenholme 文献中关于 `C(2p−1,p−1)` 的逆命题（下节）。

### 2.3 问题 (2)/(3) 的类比：局部-整体反例与“最大素因子路线失败”

**A. Jones 问题（Wolstenholme 定理的逆命题）**：`n≥5` 时，`C(2n−1,n−1) ≡ 1 (mod n³) ⇔ n 为素数`？
- 状态：**公开未解**；数值验证到 `n≤10^9` 未见合数反例（Hussein 2018 摘要引 [2],[5]；Mestrovic 综述 §9）。见 Mestrovic arXiv:1111.3057 §9。
- 已知部分结果：
  - **Trevisan–Weber (2001)**：偶数 n 永不满足（Mat. Contemp. **21** (2001), 275–286）。
  - **Helou–Terjanian (2008)**，*On Wolstenholme's theorem and its converse*, J. Number Theory **128** (2008), 475–499：证明许多无限族的逆命题（如素数幂、某些 `m p^k`）；具体分类见其 §5 Propositions 5–7。
  - **Hussein (2018)**，*A note on the converse of Wolstenholme's theorem*, Integers **18** (2018), #A94（https://math.colgate.edu/~integers/s94/s94.pdf）：若素数 p 与 m 满足 `p^a < m < p^{a+1} < 2m`，则对任意 `k≥1`，`n = m p^k` 满足 `C(2n−1,n−1) \not≡ 1 (mod n)`；证明核心正是 **Kummer 进位**（m 与 2m 在 p 进制相加必有进位），是“最大素因子/进位”路线的一个部分成功范例。它推广了 Helou–Terjanian 的 Proposition 5(4)。
  - **Broughan–Luca–Shparlinski (2010)**，*Some divisibility properties of binomial coefficients and the converse of Wolstenholme's theorem*, Integers **10** (2010), #A41, 485–495：满足 `C(2n−1,n−1) ≡ 1 (mod n)` 的合数 n 具有渐近密度 0（`W(x)/x → 0`）。
  - **W_k 集合**（`W_k = {n odd≥5: C(2n−1,n−1) ≡ 1 mod n^k}`）：W₄ 恰为 Wolstenholme 素数；已知唯一 `<10^9` 的复合 `W₂` 元素是 `16843² = 283686649`（McIntosh 猜想：W₂ 的复合元素恰为 Wolstenholme 素数的平方；见 Mestrovic §9 与 OEIS A088164 评论引 A267824、A244214）。这是典型的 **局部-整体异常**：特殊素数处的额外 p-adic 整除性造就了合数解。
- **与本题的对照**：
  - Jones 问题中“最大素因子路线”对 `m<p`（或更一般 `p^a<m<p^{a+1}<2m`）有效，因为小 cofactor 导致 Kummer 进位；但当 cofactor 很大（`m≫p`）时该路线不成立，且确实没有合数反例的证明。本题的 q=19 等 r=1 命中恰恰是 `m≫q` 的情况（`m1≈2.7×10⁹ ≫ 19`），旧 P 正是在这种大 cofactor 情形失败。
  - Jones 问题至今无合数反例，而我们的 P 已有 `q≥19` 的局部反例；区别在于 P 只要求“在最大素因子 q 处失败”，不要求全体素因子都整除。P′ 加上 `3∤m` 后，才回到“最大素因子路线的真正残留”。

**B. 其它局部-整体/素性判别反例（背景）**：
- Carmichael numbers（所有 `a` 与 n 互素时 `a^{n−1}≡1 mod n` 的合数）、Giuga numbers 等说明“对所有素因子局部成立”不必推出整体素性；这类反例在结构上与本项目“q³ 整除性”不同，但可作类比背景。真正与二项式同余直接相关的公开类比只有 Jones/Wolstenholme 逆命题与 Wolstenholme 素数现象。

**C. 是否存在“类似局部-整体反例/最大素因子路线失败”的已发表结果？**
- 就 `C(3m,m)≡3 (mod q³)` 而言：**没有**；检索未发现。
- 就 Jones/Wolstenholme 命题而言：**没有合数反例**（数值到 10⁹，公开未解）；但有 **Wolstenholme 素数** 造成的额外整除（p⁴）与 `p²` 型合数 W₂ 元素，可作为“特殊 q-adic 异常”的已知类比；Hussein 2018 给出“大素因子 p 相对大 cofactor m 的 Kummer 进位”型部分结果，正是最大素因子路线在类比问题中的成功实施。

---

## 3. 数值复核与有限范围扫描结果（明确：不是证明）

### 3.1 独立复核 q=19 两个命中

- 文件：`granville_verify.py`（含 `granville_binom_mod` 与 `carries_base_p`）。
- 校验：
  - 40 组小 n（random n<200, k≤n）与 `math.comb(n,k) mod 19³` 比较：0 失配；
  - 30 组随机 n<10⁷ 与 `modbin.binom_mod_prime_power(n,k,19,3)` 比较：0 失配；
  - 10 组随机 n<10⁷ 与 `modbin.binom_mod_prime_power(n,k,19,4)` 比较：0 失配。
- 对两个命中 m：
  - `granville_binom_mod(3m,m,19,2)=3`, `...19,3=3`, `...19,4` 分别 `27439`、`123465`；
  - 与 `modbin` 的 `binom_mod_prime_power(3m,m,19,q)` 结果完全一致。
- 复现命令：`py -3.11 -X utf8 granville_verify.py`

### 3.2 修正自动机扫描（Kummer 无进位 + Lucas + mod q³）

脚本：`automaton_scan.py Q L [...]`（`gen_smooth` 生成所有 `<q` 素数≤`q^L` 的乘积；`modbin.no_carry_double` 过滤；`lucas_binom_mod_p`；`binom_mod_prime_power(...,q,3)`）。日志见 `scan_q19_ext.log`、`scan_q29_67.log`（以及早期合并日志 `C:\Users\梁\AppData\Local\Temp\dsh-subprocess-PjldjT\dsh-subprocess-16108-2-71c8807b8b73-stdout.log`）。

| q | L | 上界 q^L | q-光滑数个数 | no-carry | Lucas pass | hits（q³ 命中） | hits with 3∤m |
|---|---|---|---|---|---|---|---|
| 5 | 1000 | 5^1000 | 1,702,676 | 9 | 2 | 0 | 0 |
| 7 | 140 | 7^140 | 2,801,294 | 44 | 3 | 0 | 0 |
| 11 | 35 | 11^35 | 982,104 | 186 | 19 | 0 | 0 |
| 13 | 25 | 13^25 | 2,112,833 | 478 | 34 | 0 | 0 |
| 17 | 18 | 17^18 | 2,944,434 | 1,708 | 101 | 0 | 0 |
| 19 | 15 | 19^15 | 4,053,482 | 4,230 | 244 | 2 | 0 |
| 19 | 16 | 19^16 | 6,028,687 | 4,330 | 252 | 2 | 0 |
| 19 | 17 | 19^17 | 8,776,476 | 4,426 | 260 | 2 | 0 |
| 19 | 18 | 19^18 | 12,533,585 | 4,479 | 262 | 2 | 0 |
| 23 | 11 | 23^11 | 2,068,910 | 8,148 | 377 | 0 | 0 |
| 29 | 11 | 29^11 | 7,041,228 | 21,041 | 712 | 1 | 0 |
| 31 | 11 | 31^11 | 15,740,996 | 42,181 | 1,404 | 0 | 0 |
| 37 | 10 | 37^10 | 19,803,449 | 77,347 | 2,160 | 2 | 0 |
| 41 | 10 | 41^10 | 42,361,696 | 154,548 | 3,869 | 2 | 0 |
| 43 | 10 | 43^10 | 77,035,729 | 259,928 | 6,009 | 3 | 0 |

- 说明：`q=5,7` 早期另有 `L=80/200/400`（q=5）与 `L=60/120`（q=7）结果，候选数稳定为 9 与 44，故上表用大 L 值。`q=47 L=10` 已启动但未完成即按 lead 要求停止（无结果，未计入）。
- q=5 的 9 个 no-carry 候选：`[3, 6, 8, 16, 81, 128, 3456, 3888, 6291456]`；Lucas pass 仅 `[3456, 3888]`（二者均 3|m，base 5 分别为 `102311_5`、`111023_5`；C mod 125 分别为 68、73，不命中）。
- q=7 的 44 个 no-carry 候选（到 7^140）：含 `2,4,8,9,15,16,25,30,32,50,60,64,81,100,200,225,375,400,450,540,750,800,1250,1600,2430,2500,2916,3200,4860,5000,...`；Lucas pass 仅 `[9, 15, 2430]`（均 3|m；base 7 为 `12_7`、`21_7`、`10041_7`；C mod 343 分别 73、157、73，不命中）。

### 3.3 所有命中的明细（全部 3|m）

| q | m | 分解 | P⁺(m) | v₃(m) | C mod q³ |
|---|---|---|---|---|---|
| 19 | 2681754075 | `3^7·5^2·7^3·11·13` | 13 | 7 | 3 |
| 19 | 1473154452000000 | `2^8·3^14·5^6·7·11` | 11 | 14 | 3 |
| 29 | 22039290 | `2·3^4·5·7·13^2·23` | 23 | 4 | 3 |
| 37 | 4662417009483 | `3^2·23·29^3·31^4` | 31 | 2 | 3 |
| 37 | 21651140160000 | `2^9·3^3·5^4·13·17^2·23·29` | 29 | 3 | 3 |
| 41 | 17771488013790 | `2·3^13·5·7·17^2·19·29` | 29 | 13 | 3 |
| 41 | 1335651171840000 | `2^12·3^6·5^4·23·29^2·37` | 37 | 6 | 3 |
| 43 | 622200333092751 | `3^3·7·23·37^3·41^4` | 41 | 3 | 3 |
| 43 | 12943454775720 | `2^3·3·5·7^2·19·41^5` | 41 | 1 | 3 |
| 43 | 47862798750000 | `2^4·3^5·5^7·13·17·23·31` | 31 | 5 | 3 |

- 所有这些命中均 `q∤m`（分解中无 q）、`P⁺(m)<q`、`q³ | C−3`（modbin 表方法；q=19 两例另有 Granville 独立复核；其余未做第二套算法复核，但同一 `modbin` 在 q=19 上已与独立实现及精确值吻合）。
- 是否还有 q=19 之外、`L` 范围内的更多命中：上表为完整列表（各扫描打印全部 hits）。**所有命中均被 3 整除**。
- 有限范围外推警告：不能由“到 5^1000 无 q=5 命中”推出“q=5 无命中”，也不能由 q≤43 扫描无 3-free 命中推出 P′ 对所有 q 成立。

### 3.4 3-free 候选统计（说明 P′ 不是“mod q 已足够”）

`lucas3free.py` 统计 no-carry 与 Lucas pass 中 `3∤m` 的数量：
- `q=19, L=16`：no-carry 4,330 个，其中 3-free **990**；Lucas pass 252 个，其中 3-free **56**（如 `11, 31603, 34391, 77, 65219, ...`）。
- `q=29, L=11`：no-carry 21,041 个，其中 3-free **4,992**；Lucas pass 712 个，其中 3-free **184**（如 `5316979, 121, 116170769, ...`）。

所以 `3∤m` 的候选不少；P′ 的 `q³` 条件是实打实的额外约束，不是 mod q Lucas 条件的自动推论。

---

## 4. 问题 (3)：P′ 是否被已知结果覆盖？——评估

**结论：未被覆盖，仍是公开问题级的特定命题；现有文献既不能证明也不能否定 P′。** 具体理由：

1. **与 known 有限性定理的“位数/维数”不匹配**。
   - `m` 是 q-smooth（S-单位，S={素数<q}）且其 q 进制数字属于 carry 自动机语言 `L_q`（正则语言）。`L_q` 的数字集大小正比于 q（q=5 时状态 0 允许 `{0,1,3}`、状态 1 允许 `{0,1,2}`；增长率为 `3^L`，对应 `≤X` 约 `X^{log_5 3}` 个候选；q=7 相关矩阵特征值为 4,1，增长 `X^{log_7 4}`）。它是**正 Hausdorff 维数**（<1）的自动机集合。
   - Senge–Straus/Stewart/Bugeaud 处理的是固定**非零位数**（对应 0 维/稀疏得多的集合）；Corvaja–Zannier、Darsana–Nair–Rout 等处理 perfect powers 或固定少数非零数字；Cumberbatch 处理 `|D|=b−1`（维数 `1−o(1)`，且是计数而非有限性）。**没有任何定理处理 `L_q ∩ S-单位` 的有限性**。
   - Bugeaud 的证明依赖 Schmidt 子空间定理处理“少量非零位”产生的线性形式；当非零位数无界、只受正则语言约束时，线性形式数量/位数增长，子空间定理不再给出有限性。Abram–Lagarias 的自动机方法只给 3-adic Cantor 集的 Hausdorff 维数/有限交结构，不给整数/S-单位交点有限性。
2. **同型问题 Erdős #406 仍公开未解**，且 #406 比 P′ 更特殊（单素数 S={2}、base 3、数字 {0,1}、无 mod q³ 条件）。虽然不能把 P′ 直接归约到 #406，但 #406 的未解状态说明“正维数数字集 ∩ S-单位”目前没有可用的一般方法。P′ 额外加入 `C(3m,m)≡3 (mod q³)`，只会更专门。
3. **P′ 是 P 被反例否定后的自然残留**，且与主猜想关系清楚：
   - 若 `n=q^e m`（q≥5 最大素因子，3∤m）是合数：e=1 时由 Jacobsthal `C(3qm,qm) ≡ C(3m,m) (mod q³)`，P′ 直接给出 `q³∤C(3n,n)−3`，故 `n³∤C(3n,n)−3`。e≥2 时用 `C(3q^e m,q^e m) ≡ C(3qm,qm) (mod q⁶)` 等另作处理（简报提到另有 `g(p,m)<6` 等条件）；因此 P′ 是最大素因子路线的关键充分引理，但不是主猜想的等价形式。
   - 若 `3|m`，则 `3|n, n>3`，p=3 分支已排除；这解释了为何 P 的 q=19 等反例不伤害主猜想，也解释了 P′ 为何恰是“3∤m”版本。
4. **为什么 q=19,29,37,41,43 的命中都满足 3|m？** 目前只能报告观察：9 个命中全部 `v₃(m)≥1`，而扫描中 3-free 候选大量存在（§3.4），所以这不太像“没有 3-free 候选”的平凡原因。可能与 `C(3m,m)` 在 q³ 处的 q-adic 条件同 3-adic 结构通过 m 的数字发生统计/结构关联有关，但**没有证明**，也不排除更大范围内出现 3-free 反例。若找到 3-free 命中，则 P′ 也被否定；若能在 `3∤m` 下证明 `q³∤C(3m,m)−3`，则 P′ 成立——两者目前都开放。
5. **建议给 lead 的下一步**（超出本报告文献范围，仅建议）：
   - 小范围扩大 q=19..43 的 L（尤其 q=19 L=19–20、q=29/31/37/41/43 提高 1–2 位）并专门统计 3-free 命中；注意成本（q=43 L=10 已 ~77M 光滑数/230s）。
   - 研究命中的共同结构：全部 3|m 且 `P⁺(m)` 接近 q（11–41），检查这些 m 的 q 进制数字/进位模式，看是否存在参数族或“3|m 必然性”的局部原因。
   - 尝试对 P′ 做理论攻击时，明确不能被现有固定非零位数定理覆盖；可能需要把 Subspace Theorem 与自动机/进位结构结合的新方法，或在 `3∤m` 下找到新的 p-adic 恒等式（3-adic 与 q-adic 的交互）。
   - 若 P′ 一时不可证，可把主猜想的合数情形按 `3∤m` 与 `3|m` 分流，只对 `3∤m` 保留未证节点，同时记录 P 原表述已因 q=19 反例失效（必须从归档/报告中删除“P 对所有 q 成立”的旧结论）。

---

## 5. 可引用定理/事实清单（含 URL/DOI 与适用范围）

| # | 陈述 | 来源/URL/DOI | 适用范围与注意 |
|---|---|---|---|
| 1 | `lim c_b(a^n)=∞ ⇔ log a/log b` 无理（c_b=非零 b 进制数字个数） | Senge–Straus, Period. Math. Hungar. 3 (1973), no.1, 93–100; DOI 10.1007/BF02018464 | 仅 a^n；非零位数无上界，不能排除数字全在 {0,1} |
| 2 | `c_b(a^n) > log n/(log log n+C)−1` | Stewart, J. Reine Angew. Math. 319 (1980), 63–72 | 同上，显式下界 |
| 3 | `[u_j^(k)]_S < (u_j^(k))^ε`；`P[u_j^(k)]→∞`；k=3 有效下界；Cor 1.3 | Bugeaud, arXiv:1609.07926; Osaka J. Math. 55 (2018), no.2, 315–324 | 固定非零位数 k（≥2）；k 固定是关键；不覆盖固定数字集/自动机 |
| 4 | perfect powers with four nonzero binary digits 有限 | Corvaja–Zannier, Ann. Inst. Fourier 63 (2013), no.2, 715–731 | 四非零位、perfect power；不是一般 S-单位 |
| 5 | S-unit points on analytic hypersurfaces | Corvaja–Zannier, Ann. Sci. ÉNS (4) 38 (2005), no.1, 76–92 | 解析超曲面上的 S-单位点；不直接给本题 |
| 6 | `y^d=1+c_1g^{m_1}+c_2g^{m_2}+c_3g^{m_3}` 有限解；5 项 q 次幂指数有界 | Darsana–Nair–Rout, arXiv:2610.08310 (2026) | 固定少数非零位/S-单位系数；不覆盖任意多受限数字的 S-单位 |
| 7 | Erdős #406：2^n 三进制只用 0,1 是否有限（公开 open） | https://www.erdosproblems.com/406 ; 论坛 thread/406 | 单素数 S={2}、base 3；与本题同型，不是定理 |
| 8 | Lagarias：3-adic 动力系统 `λ2^n` 落入 Cantor 集的例外集很小 | Lagarias, J. London Math. Soc. 79 (2009), DOI 10.1112/jlms/jdn080; arXiv:math/0512006 | 3-adic/维数结果；未证 #406 |
| 9 | 3-adic Cantor 集乘法平移有限交由有限自动机描述 | Abram–Lagarias, J. Fractal Geom. 1 (2014), 349–390; arXiv:1308.3133 | 自动机用于数字集几何；不涉及光滑数 |
| 10 | #406 的 repunit 3-adic 坐标/提升；仍 open | Idowu, arXiv:2610.03789 (2026) | 明确声明未证明 #406 |
| 11 | `|S(X,y)∩A_{k,D}| = Ψ(X,y)|A_{k,D}|/X(1+o(1))`，`|D|=b−1` | Cumberbatch, IRIF slides 2025-04-15, URL: https://www.irif.fr/~numeration/uploads/Main/cumberbatch_20250415.pdf | `|D|=b−1`（缺一个数字），计数而非有限性；preprint/slides |
| 12 | 固定少非零二进制位的光滑数计数/幂节省 | Hauck–Shparlinski, Canad. Math. Bull. 67 (2024), no.1, 74–89; DOI 10.4153/S0008439523000504 | 固定少非零位；不覆盖本题；全文未取到（403），据摘要/zbMATH |
| 13 | Kummer：`v_p(C(n,k))`=k+(n−k) 进制进位次数；Lucas mod p；Granville mod p^q 三位窗口 | Kummer 1852; Lucas 1878; Granville, CMS Conf. Proc. 20 (1997), 253–275 | 标准工具；本题 mod q³ 用 Granville |
| 14 | `C(np,p)≡n (mod p³)`（p≥5）；`C(np,mp)≡C(n,m) (mod p³)`；`mod p^t`，`t=v_p(p³nm(n−m))`；mod p^{3+a+2b−3c}；mod p^{3a} | Glaisher; Ljunggren 1952; Jacobsthal 1952; 见 Mestrovic arXiv:1111.3057 eq (35)–(39) | p≥5；支撑一步提升/`e≥2` 分析 |
| 15 | `C(3p,p)≡3−6p³B_{p−3} (mod p⁴)`（p≥5）；`C(3p,p)≡3 (mod p⁴) ⇔ p` 为 Wolstenholme 素数 | Glaisher eq (15) via Mestrovic arXiv:1111.3057；Wolstenholme primes 16843, 2124679；OEIS A088164 | 素数 m=p 的 q-adic 异常；解释 Wolstenholme 素数；非本题合数反例 |
| 16 | Detlefs 猜想：`n>1`, `n³|C(3n,n)−3 ⇔ n 奇素数`（open） | OEIS A005809 https://oeis.org/A005809 ; Left to Solve https://lefttosolve.com/p/oeis-a005809 ; 简报 TheoremDB P11704 Open | 素数方向已知（Wolstenholme 型）；合数方向 open；本次未独立核验 TheoremDB |
| 17 | Jones 问题（Wolstenholme 逆命题，open）：`n≥5`, `C(2n−1,n−1)≡1 (mod n³) ⇔ n` 素数 | Mestrovic arXiv:1111.3057 §9；Hussein, Integers 18 (2018) #A94, https://math.colgate.edu/~integers/s94/s94.pdf | 无数值范围到 10⁹ 无合数反例；偶数 n 被 Trevisan–Weber (2001) 排除 |
| 18 | 逆命题的部分结果：偶数 n 不满足；`p^a<m<p^{a+1}<2m ⇒ n=mp^k` 不满足 mod n；W₁ 复合解密度 0；多族成立 | Trevisan–Weber, Mat. Contemp. 21 (2001), 275–286；Hussein, Integers 18 (2018) #A94；Broughan–Luca–Shparlinski, Integers 10 (2010) #A41, 485–495；Helou–Terjanian, J. Number Theory 128 (2008), 475–499 | 类比“最大素因子/进位”部分成功路线；与本题无直接蕴含 |
| 19 | Wolstenholme prime 平方是 W₂ 型合数解；W₄=Wolstenholme primes；`16843²=283686649` 是 <10⁹ 唯一复合 W₂ 元素 | Mestrovic arXiv:1111.3057 §7, §9；OEIS A088164, A244214, A267824（评论） | 局部-整体异常类比；不是 Detlefs 猜想反例 |
| 20 | 数值验证/扫描（本报告） | `granville_verify.py`, `automaton_scan.py`, `lucas3free.py`, `modbin.py`, `scan_q19_ext.log`, `scan_q29_67.log`, `lucas3free.log` | 有限范围；q=19 两例独立双算法复核；其余命中为 modbin+条件扫描 |

---

## 6. 关键文件与复现命令

工作目录：`D:\数学\.pm\lead\work_2c7\sub2\p-literature\`

- `REPORT.md`（本文件）
- `granville_verify.py`：独立 Granville 实现 + 80 组随机校验 + q=19 两例复核。
  - 运行：`py -3.11 -X utf8 granville_verify.py`
- `automaton_scan.py`：修正自动机扫描（Kummer 无进位 + Lucas + mod q³），输出简洁汇总与全部 hit。
  - 运行：`py -3.11 -X utf8 automaton_scan.py 19 15 19 16`
  - 本次日志：`scan_q19_ext.log`、`scan_q29_67.log`（q=47 L=10 启动后按 lead 要求终止，无结果）。
- `lucas3free.py`：统计 no-carry / Lucas pass 中 3-free 数量；日志 `lucas3free.log`。
- `modbin.py`：复制自 lead 的 `sub/comp-search/modbin.py`（`no_carry_double`, `lucas_binom_mod_p`, `binom_mod_prime_power` 等）。
- 文献原文/提取：
  - `bugeaud_1609_07926.pdf` / `.txt`（arXiv:1609.07926，Osaka J. Math. 2018）
  - `mestrovic_1111_3057.pdf` / `.txt`（arXiv:1111.3057）
  - `cumberbatch_slides.pdf` / `cumberbatch_slides.txt`
  - `arxiv_2610_08310.pdf` / `.txt`（Darsana–Nair–Rout 2026）
  - `integers_s94.pdf` / `integers_s94.txt`（Hussein 2018）
  - `pdfs/` 下其余下载件（如有）

**给 lead 的最重要两句**：
1. P 原表述被 q=19（及 q=29,37,41,43）的反例严格否定；所有已知命中均 `3|m`，故 P′ 未被触及。
2. P′ 未被任何已知定理覆盖；受限数字 S-单位文献只覆盖固定非零位数，Erdős #406 仍 open；最大素因子路线的类比我文献是 Jones/Wolstenholme 逆命题（无数值合数反例，有 Wolstenholme 素数型局部异常）。
