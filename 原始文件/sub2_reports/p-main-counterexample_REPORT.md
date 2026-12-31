# p-main-counterexample 报告：P/P′ 反例的升级检查与 2-adic 条件

（2027-01-01; 子智能体 p-main-counterexample；代码与数据均在 `sub2/p-main-counterexample/`）

## 0. 结论速览

1. **P 和 P′ 均已被反驳**（见 P_BRIEF 与 §2）：
   - P：`q=19` 有 `m1=2681754075=3^7·5^2·7^3·11·13`、`m2=1473154452000000=2^8·3^14·5^6·7·11`，均满足 `19^3 | C(3m,m)−3`。
   - P′（要求 3∤m）：`q=31` 有 `m=819760912156590080=2^19·5·17^2·19^6·23`，满足 `31^3 | C(3m,m)−3`。
   - 本报告用独立实现的 p-adic 阶乘算法（`verify_hits.py`，与 modbin 不同代码路径）复核了全部 15 个已知命中（q=19,29,31,37,41,43,47），均 `C(3m,m)≡3 mod q^3`。
2. **所有已知命中升级到 n=qm 都失败，且失败不只是由 2 或 3 引起**：
   - 15 个命中中，12 个为偶数、最小失败素因子是 2（v₂(C−3)=0）；3 个为奇数且含 3、最小失败素因子是 3（v₃(C−3)=1）。这 3 个是 q=19 m1、q=37 的 4662417009483、q=43 的 622200333092751。
   - **但事实上每个 r|m 都在 n=qm 处失败**：r=3 时 v₃=1；所有 r≠3（含 2）都是 Kummer 进位导致 v_r(C(3n,n))≥1，从而 v_r(C(3n,n)−3)=0。因此即使忽略 2、3 条件，n=qm 仍在其它 r|m 处失败。
   - 所有 15 个命中 allpass=0。
3. **不存在奇数且 3-free 的命中**（在已检验/搜索的范围内）：
   - 已知 15 个命中里唯一 3-free 的是 q=31 的偶数 m（含 2^19），2-adic 条件 v₂(C−3)=0<3·19=57 直接失败。
   - 精确 Kummer 自动机的 3-free 扩展搜索：q=5..23 到很大的 q^K（q=19 到 19^30、q=23 到 23^24）**0 命中**；q=29..47 到 q^K（q=31 到 31^15）只找到 q=31 的同一个偶数 m，无其它 3-free 命中，更无奇数 3-free 命中。
4. **2-adic 条件单独不足以普遍排除 3-free 的 q-smooth m**：
   - 例：(q,m)=(29,10),(53,10),(79,14) 中 m 均为 3-free、q-smooth、偶数，且 n=qm 的 2-adic 条件通过；但它们在 q 或 r|m 处失败。
   - 奇数 m 时 n 为奇数，根本没有 2-adic 条件。因此若存在奇数 3-free 的 P′ 命中，2-adic 无法排除它；目前未发现这种命中。
   - 但对 q=5、7、11 的 3-free 情形可由 2-adic 或 5/7-adic 结构性排除（§3.4）。
5. **主猜想反例的升级判据**（§4）：若 (q,m) 是 P/P′ 命中，n=qm 在主猜想下成立的充要条件为：
   - 3∤m；
   - 对每个 r^e||m, r≥5：`r^{3e} | C(3n/r,n/r)−3`（一步 Ljunggren 同余）；
   - 若 2|m：`v₂(C(3n,n)−3) ≥ 3v₂(m)`（且 C(3n,n) 必须为奇数）。
   q 处由 Jacobsthal 自动通过。任何一条不满足即不是主猜想反例；已知 15 个命中在第一条或后续各条全部失败。
6. **直接搜索 n=qm（NMAX=2,000,000，q≤47）**：共 38,095 个 (q,m)，其中 3-free 16,032 个；q 处通过 0 个，非 q 全通过 0 个，主反例 0 个。

---

## 1. 方法更正：digit-pass 不完整，改用精确 Kummer 自动机

### 1.1 判据

`q ∤ C(3m,m) ⇔ m+2m 在 q 进制无进位`（Kummer）。写 m 的 q 进制数字
`d_0,d_1,...`（低位在前），2m 的倍乘进位 `c_0=0, c_{i+1}=⌊(2d_i+c_i)/q⌋`，输出位
`e_i=(2d_i+c_i) mod q`。则无进位 ⇔ 每位 `d_i+e_i<q`。状态只有 `c∈{0,1}`。
旧条件“每位 `d_i≤⌊(q−1)/3⌋`”只是让 `c` 恒为 0 的充分条件；例如 q=5,m=3=3_5
（2m=11_5，3_5+11_5 无进位，5∤C(9,3)=84）就被旧条件漏掉。

`enumerate_automaton.py` 实现该 2 状态自动机；已对 q=5,7,11,13,17,19,23 与
`carries_in_double` 在 m≤5000 上逐项对拍，0 不一致。

### 1.2 q=5..23 原 P_BRIEF 界限内的重搜

对 q-光滑 m<q^K（K=150,90,32,24,18,15,12）用自动机筛选，再测 `q^3 | C(3m,m)−3`：

| q | K | 光滑数个数 | 自动机候选 | 3-free 候选 | q³ 命中 | q-test 分布 v_q |
|---|---|-----------|-----------|------------|---------|-----------------|
| 5 | 150 | 38,552 | 9 | 3 | 0 | {0:7, 1:2} |
| 7 | 90 | 751,927 | 44 | 19 | 0 | {0:41, 1:3} |
| 11 | 32 | 694,164 | 186 | 33 | 0 | {0:167, 1:15, 2:4} |
| 13 | 24 | 1,742,925 | 478 | 105 | 0 | {0:444, 1:32, 2:2} |
| 17 | 18 | 2,944,434 | 1,708 | 336 | 0 | {0:1607, 1:89, 2:12} |
| 19 | 15 | 4,053,482 | 4,230 | 976 | **2** | {0:3986, 1:225, 2:17, ≥3:2} |
| 23 | 12 | 3,678,454 | 9,164 | 1,880 | 0 | {0:8746, 1:403, 2:15} |

合计 15,819 个自动机候选，仅 q=19 有 2 个 q³ 命中。

### 1.3 两个 q=19 的 P 反例（本子智能体自动机重搜首次发现）

- `m1 = 2681754075 = 3^7·5^2·7^3·11·13`
  - 19 进制数字（低位在前）`[6,12,4,1,1,0,0,3]`，自动机接受；
  - `C(3m1,m1) mod 19^3 = 3`，mod 19^4 = 27439 = 3+4·19^3 ⇒ `v_19(C−3)=3`。
- `m2 = 1473154452000000 = 2^8·3^14·5^6·7·11`
  - 19 进制数字（低位在前）`[5,12,5,5,5,2,4,0,5,5,12,12]`，自动机接受；
  - `C(3m2,m2) mod 19^3 = 3`，mod 19^4 = 123465 = 3+18·19^3 ⇒ `v_19(C−3)=3`。

两者均在 modbin 与独立实现（`verify_hits.py` 的 `binom_indep`）下复核一致；
它们均**不满足旧 digit-pass**（数字含 6,12 等），说明旧表漏解是必然的。

### 1.4 扩展范围搜索（全部 q-光滑 m，自动机）

| q | 扩展 K | 光滑数 | 自动机候选 | 3-free | 命中 | 备注 |
|---|---|---|---|---|---|---|
| 5 | 300 | 153,637 | 9 | 3 | 0 | |
| 7 | 120 | 1,769,549 | 44 | 19 | 0 | |
| 11 | 40 | 1,649,909 | 186 | 33 | 0 | |
| 13 | 28 | 3,613,025 | 478 | 105 | 0 | |
| 17 | 20 / 22 | 5,249,665 / 8,894,585 | 1,720 / 1,725 | 336 / 337 | 0 / 0 | |
| 19 | 18 / 20 | 12,533,584 / 24,305,701 | 4,479 / 4,557 | 1,016 / 1,026 | 2 / 2 | 仍是 m1,m2 |
| 23 | 14 / 16 | 10,395,792 / 26,046,668 | 10,656 / 11,538 | 2,102 / 2,233 | 0 / 0 | |

q=19 扩到 m<19^20≈3.7e25 仍只有 m1,m2 两个命中，且都含 3；q≤23 无 3-free 命中。

### 1.5 3-free 专用扩展搜索（排除素因子 3 的 q-光滑 m）

只枚举素因子 <q 且 ≠3 的 m（因为 3|m 的命中不可能升级），用自动机筛选并测 q³：

| q | K | 3-free 光滑数 | 自动机候选 | q³ 命中 |
|---|---|---|---|---|
| 5 | 500 | 1,160 | 3 | 0 |
| 7 | 200 | 68,286 | 19 | 0 |
| 11 | 60 | 238,907 | 33 | 0 |
| 13 | 50 | 2,397,806 | 105 | 0 |
| 17 | 36 | 8,580,040 | 338 | 0 |
| 19 | 30 | 25,810,552 | 1,033 | 0 |
| 23 | 24 | 46,882,052 | 2,341 | 0 |
| 29 | 15 | 10,927,991 | 6,828 | 0 |
| 31 | 15 | 31,485,081 | 15,536 | **1**（已知偶数 m） |
| 37 | 13 | 34,679,372 | 32,719 | 0 |
| 41 | 12 | 44,956,581 | 62,490 | 0 |
| 43 | 11 | 42,770,025 | 91,731 | 0 |
| 47 | 11 | 90,959,915 | 176,296 | 0 |

结论：**3-free 命中目前只有 q=31 的偶数 m=819760912156590080**（=2^19·5·17²·19⁶·23）；
q=5..47 范围内没有奇数 3-free 命中。q=31 的搜索上限为 31^15≈2.35e22，q=47 为 47^11≈2.5e18。

---

## 2. 已知 15 个命中的逐个复核与 n=qm 升级检查

`verify_hits.py` 用独立 p-adic 阶乘实现对下列 15 个命中计算：
- `C(3m,m) mod q^3`（全部 ≡3）、`mod q^4`（得 `v_q(C(3m,m)−3)`）；
- n=qm 的每个素因子 `r^e || n` 的局部条件 `r^{3e} | C(3n,n)−3`（用 `valuation_v2.py`：Kummer 进位判 v=0；否则递推模 r^k，必要时用一步 Ljunggren 化简）。

**全部 15 个命中：q 处通过；n=qm 的 allpass=0；并且每个 r|m 都失败。**

### 2.1 总表

| q | m | 分解 | 3-free/奇偶 | v_q(C(3m,m)−3) | 最小失败素因子及估值 | 其它 r|m 的失败估值 |
|---|---|---|---|---|---|---|
| 19 | 2681754075 | 3^7·5^2·7^3·11·13 | 3\|m, 奇 | 3 | 3: v=1 | 5,7,11,13: v=0 |
| 19 | 1473154452000000 | 2^8·3^14·5^6·7·11 | 3\|m, 偶 | 3 | 2: v=0 | 3:v=1, 5,7,11:v=0 |
| 29 | 22039290 | 2·3^4·5·7·13^2·23 | 3\|m, 偶 | **≥4** | 2: v=0 | 3:v=1, 5,7,13,23:v=0 |
| 31 | 819760912156590080 | 2^19·5·17^2·19^6·23 | **3-free**, 偶 | 3 | 2: v=0 | 5,17,19,23: v=0 |
| 37 | 4662417009483 | 3^2·23·29^3·31^4 | 3\|m, 奇 | 3 | 3: v=1 | 23,29,31: v=0 |
| 37 | 21651140160000 | 2^9·3^3·5^4·13·17^2·23·29 | 3\|m, 偶 | 3 | 2: v=0 | 3:v=1, 5,13,17,23,29:v=0 |
| 41 | 17771488013790 | 2·3^13·5·7·17^2·19·29 | 3\|m, 偶 | 3 | 2: v=0 | 3:v=1, 5,7,17,19,29:v=0 |
| 41 | 1335651171840000 | 2^12·3^6·5^4·23·29^2·37 | 3\|m, 偶 | 3 | 2: v=0 | 3:v=1, 5,23,29,37:v=0 |
| 43 | 12943454775720 | 2^3·3·5·7^2·19·41^5 | 3\|m, 偶 | 3 | 2: v=0 | 3:v=1, 5,7,19,41:v=0 |
| 43 | 47862798750000 | 2^4·3^5·5^7·13·17·23·31 | 3\|m, 偶 | 3 | 2: v=0 | 3:v=1, 5,13,17,23,31:v=0 |
| 43 | 622200333092751 | 3^3·7·23·37^3·41^4 | 3\|m, 奇 | 3 | 3: v=1 | 7,23,37,41: v=0 |
| 47 | 359336250 | 2·3^5·5^4·7·13^2 | 3\|m, 偶 | 3 | 2: v=0 | 3:v=1, 5,7,13:v=0 |
| 47 | 7895924062110 | 2·3^3·5·7^5·31·37^2·41 | 3\|m, 偶 | 3 | 2: v=0 | 3:v=1, 5,7,31,37,41:v=0 |
| 47 | 107728288473624 | 2^3·3·7·13·23·29^2·37·41^3 | 3\|m, 偶 | 3 | 2: v=0 | 3:v=1, 7,13,23,29,37,41:v=0 |
| 47 | 2936541537012006 | 2·3^2·7^2·11·19^2·23^2·29·31·41·43 | 3\|m, 偶 | 3 | 2: v=0 | 3:v=1, 7,11,19,23,29,31,41,43:v=0 |

说明：
- 所有 r≠3 的失败原因都是 **Kummer 进位**：`v_r(C(3n,n))≥1`，故 `C(3n,n)−3 ≡ −3 mod r`，`v_r(C−3)=0`。
- 3|m 时，`v_3(C(3n,n)−3)=1`（已证 p=3 引理；n=qm, q≥5 保证 n 不是 3 的幂）。
- **更正**：q=29, m=22039290 的 `C(3m,m) mod 29^4 = 3`，所以 `v_29(C(3m,m)−3)≥4`（不是 3）。
  但在 n=29m 处 `C(3n,n) mod 29^4 = 390227`，故 `v_29(C(3n,n)−3)=3`（q 处仍通过）。
  其余 14 个命中在 m 处 v_q=3；在 n=qm 处核对了 q=19（两个）、q=31、q=37（两个）的 v_q 均为 3。

### 2.2 q=31 的 3-free 命中：逐素因子失败原因

`m=819760912156590080=2^19·5·17^2·19^6·23`，`n=31m=25412588276854292480`：

| r^e || n | 在 n 处的估值 | 原因 / 阈值 |
|---|---|---|
| 31 | v31(C−3)=3（通过） | P′ 命中；`C(3m,m) mod 31^4 = 417077 = 3+14·31^3` |
| 2^19 | **v2(C−3)=0** (target 57) | Kummer 进位 `v2(C(3n,n))=23`；等价地 `C(3n,n) mod 2^10=0` |
| 5 | v5(C−3)=0 (target 3) | 进位 `v5(C)=16` |
| 17^2 | v17(C−3)=0 (target 6) | 进位 `v17(C)=11` |
| 19^6 | v19(C−3)=0 (target 18) | 进位 `v19(C)=5` |
| 23 | v23(C−3)=0 (target 3) | 进位 `v23(C)=3` |

即 q=31 的命中不仅在 2-adic 失败；m 的所有素因子（5,17,19,23）在 n=31m 处全部失败，
且都是 v=0 的“硬失败”（C(3n,n) 被该素数整除）。

### 2.3 q=19 m1,m2 的其它素因子失败原因

- m1：3^7: v3=1；5²: Kummer 进位 `v5(C)=9` → v5=0；7³: 进位 v7(C)=8 → v7=0；
  11: 进位 v11(C)=5 → v11=0；13: 进位 v13(C)=4 → v13=0。
- m2：2^8: 进位 v2(C)=30 → v2=0；3^14: v3=1；5^6: 进位 v5(C)=14 → v5=0；
  7: 进位 v7(C)=9 → v7=0；11: 进位 v11(C)=7 → v11=0。
所以 n=19m1、n=19m2 不仅分别在 3、2 处失败，而是在 m 的**所有**素因子处失败。

### 2.4 是否“所有升级失败都由 2 或 3 引起”？

- 若只问**最小失败素因子**：是。15 个命中中 12 个最小失败素因子为 2（偶数），
  3 个为 3（奇数且含 3：q=19 m1、q=37 m=4662417009483、q=43 m=622200333092751）。
- 但严格说，**不是只有 2 或 3 失败**：每个命中的每个 r|m 都失败（r≠3 时 v=0）。
  因此即便把这些命中的 2、3 条件“人为豁免”，n=qm 仍会在其它 r|m 处失败，无法升级。
- 已知命中中**没有奇数且 3-free 的**；唯一 3-free 的 q=31 命中是偶数。
  这是好消息：奇数 3-free 命中会绕过 2-adic 条件，是我们最需要警惕的情形；目前搜索到 q=47 仍未出现。

---

## 3. 偶数 n=2^a·odd 的 2-adic 条件分析

### 3.1 奇偶性（严格）

写 `n=2^a u`，u 奇。Kummer/Legendre：
`v₂(C(3n,n)) = 2 s₂(u) − s₂(3u)`，等于 `u+2u` 的二进制进位数。
因此
- `C(3n,n)` 为奇数 ⇔ u 的二进制无相邻 1；
- 若 u 有相邻 1，则 C(3n,n) 偶，`C−3` 奇，`v₂(C−3)=0`，2-adic 条件必失败（除 a=0 无 2 条件）。

### 3.2 2-adic Ljunggren 型差同余（数值强支持，未严格证明）

对 N≥1，令 `R(N)=C(6N,2N)/C(3N,N)`。数值发现：

> **(∗) 猜想/数值引理**：`v₂(C(6N,2N)−C(3N,N)) = 3 v₂(N) + 2 + v₂(C(3N,N))`。
> 等价地 `v₂(R(N)−1) = 3 v₂(N) + 2`。

验证：
- 精确 math.comb 检查 N=1..600，0 例外；
- 300 个随机 N≤10⁹（v₂(N)≤5，u 无相邻 1）用模 2^K 表算法检查，0 例外；
- 对 N=3,7,11,13,15,19,23,25,27,29,31,35,39 等（C 偶）也验证了带 `+v₂(C)` 的一般形式。

### 3.3 推论：f(a,u) 的稳定机制（在 (∗) 下；数值亦完全吻合）

对奇数 u 无相邻 1（保证 C 奇），定义
`f(a,u)=v₂(C(3·2^a u,2^a u)−3)`（a≥1），`K_a=3a+2`。

由 (∗)，`D_a=C(3·2^{a+1}u,2^{a+1}u)−C(3·2^a u,2^a u)` 满足 `v₂(D_a)=K_a`。
于是 `f(a+1)` 与 `f(a)` 的关系完全由 `f(a)` 与 `K_a` 的比较决定：
- 若 `f(a)<K_a`：`f(a+1)=f(a)`；归纳得对一切 b≥a，`f(b)=f(a)`（稳定）。
- 若 `f(a)>K_a`：`f(a+1)=K_a`；且因 `K_a< K_{a+1}=K_a+3`，之后 `f(b)=K_a` 对所有 b≥a+1 稳定。
- 若 `f(a)=K_a`：`f(a+1)≥K_a`，可能继续保持高值（例如 u=549: f(1)=5=K₁, f(2)=14, f(3)=8）；
  之后会进入上两种情形之一而稳定，除非出现特殊 2-adic 链 `f(a)=3a+2` 对所有大 a 成立。

因此对固定 u，除非它是特殊 2-adic 解（使 F(a)→3 且每步恰好 f(a)=3a+2），`f(a,u)` 在很小的 a 后稳定为有限值 L(u)；此时条件 `f(a,u)≥3a` 只能对有限个 a 成立（a 增大时 3a 最终超过 L(u)）。

实测 f(a,u)（mod 2²¹ 表算法；a=0..7）：

| u | 二进制 | f(0),f(1),...,f(7) |
|---|---|---|
| 1 | 1 | inf,2,2,2,2,2,2,2 |
| 5 | 101 | 3,2,2,2,2,2,2,2 |
| 9 | 1001 | 1,1,1,1,1,1,1,1 |
| 17 | 10001 | 1,1,1,1,1,1,1,1 |
| 137 | 10001001 | 2,3,3,3,3,3,3,3 |
| 145 | 10010001 | 2,3,3,3,3,3,3,3 |
| 265 | 100001001 | 2,4,4,4,4,4,4,4 |
| 521 | 1000001001 | 2,5,7,7,7,7,7,7 |
| 549 | 1000100101 | 2,5,14,8,8,8,8,8 |
| 577 | 1001000001 | 2,5,7,7,7,7,7,7 |
| 581 | 1001000101 | 2,4,4,4,4,4,4,4 |
| 1185 | 10010100001 | 2,3,3,3,3,3,3,3 |

要点：
- `C` 奇时 f(a,u) 可以是 1（如 u=9,17,...）、2（u=1,5）、3、4、5、7、8、14 等，并不总 ≥3a；
  只有少数 u、少数 a 能满足 `f(a,u)≥3a`。
- 例 u=549：a=1 时 f=5≥3 通过，a=2 时 f=14≥6 通过，a=3 时 f=8<9 失败，a≥3 稳定于 8 永远失败。
- 例 u=137：a=1 时 f=3=3a 通过，a≥2 时 f=3<3a 失败。
- 这是“2-adic 条件何时可能”的精确算法：对给定 u 只需算 f(1),f(2),...（用模 2^K 表算法）直到稳定，即可判定哪些 a 通过。

### 3.4 对 q-smooth m 的限制与 q=5,7,11 的结构性排除

对 n=qm（m 为 q-smooth，q≥5），若 m 偶，写 `m=2^a m_odd`（a≥1），则
`n=2^a u`，其中 `u=q·m_odd`。

**(一) 2-adic 条件单独不能排除 3-free 的 q-smooth m。**
存在 3-free、q-smooth、偶数的 m 使 2-adic 条件通过（n=qm）：
- (q,m)=(29,10)：m=2·5，q=29；n=290，u=145，a=1；精确 `v₂(C(870,290)−3)=3=3a`（通过）；
- (q,m)=(53,10)：f(1,145)=4≥3；
- (q,m)=(79,14)：m=2·7，u=553，f=5≥3；
- 更多例子 (47,374)、(97,338) 等，见 §3.5 搜索。
但这些 pair 都在 q 或 r|m 处失败（如 (29,10) 在 29、5 处均有进位，v=0），所以 2-adic 不是充分排除工具。
另外，若 m 奇（a=0），n 奇，根本没有 2-adic 条件——这正是奇数 3-free 命中更危险的原因。

**(二) q=5 的条件性全灭。**
q=5 时 5-光滑且 3-free 的 m 只能是 `m=2^a`（a≥1；因素数<5只有 2,3）。
则 n=5·2^a，u=5。`f(1,5)=2< K_1=5`，由 §3.3 的稳定规则得对一切 a≥1，`f(a,5)=2`。
而 `3a≥3>2`，所以 2-adic 条件对所有 a≥1 失败。
即：**即使 q=5 有 P 反例，也不能升级为主反例**（依赖 (∗) 稳定引理；f(a,5)=2 已数值验证 a=1..8，且 a≥2 可由 (∗) 推出）。
实际搜索 q=5 到 5^500 的 3-free 候选只有 m=8,16,128 等（自动机接受），扫描范围内无 q³ 命中。

**(三) q=7 的无条件全灭。**
q=7 时 7-光滑且 3-free 的 m=`2^a 5^b`。
- 若 a≥1（偶数 m）：`u=7·5^b ≡ 7·1 ≡ 3 (mod 4)`（5^b≡1 mod4）。所以 u 的二进制末两位为 11，
  必含相邻 1 ⇒ C(3n,n) 偶 ⇒ v₂(C−3)=0<3a，2-adic 失败。
- 若 a=0（奇数 m）：m=5^b，b≥1。n=7·5^b，写 n=5^b·7；因 7=12_5，2·7=24_5，
  在 5 进制最低位 2+4=6≥5 产生进位，故 5 | C(3n,n) ⇒ v₅(C−3)=0<3b，5-adic 失败。
（数值验证 b≤29；`7·5^b mod4=3` 对所有 b 成立）因此 q=7 的 P/P′ 反例**无论如何不能升级**。

**(四) q=11 的无条件全灭。**
q=11 时 11-光滑且 3-free 的 m=`2^a 5^b 7^c`。
- 若 b≥1（5|m）：n=11·5^b·7^c=5^b·A，A=11·7^c。由于 7^c mod25 以 4 为周期
  （7^0≡1, 7^1≡7, 7^2≡-1, 7^3≡18 mod25），按 c mod4 检查 A 的最低 1~2 个 5 进制位：
  - c≡0 mod4：A≡11 mod25，A 的 5 进制末两位为 21_5（d0=1,d1=2）；2A 末两位为 42_5（e0=2,e1=4）；
    第二位 2+4=6≥5，产生进位。
  - c≡1 mod4：A≡11·7=77≡2 mod5，个位 d0=2；2A 个位 e0=4；d0+e0=6≥5，产生进位。
  - c≡2 mod4：A≡11·(-1)≡4 mod5，个位 d0=4；2A 个位 e0=3；d0+e0=7≥5，产生进位。
  - c≡3 mod4：A≡11·18=198≡23 mod25=43_5（d0=3,d1=4）；2A≡46≡21 mod25=41_5（e0=1,e1=4）；
    第一位 3+1=4<5，但第二位 4+4=8≥5，产生进位。
  故所有 c≥0 都产生进位 ⇒ 5|C(3n,n) ⇒ v₅(C−3)=0。
  已对 1≤b≤14, 0≤c≤14 用 Kummer 进位验证全部成立，与上述模 5/25 论证一致（可推广到所有 b,c）。
- 若 b=0, c≥1（7|m）：n=11·7^c。7 进制无进位，且 Lucas 给出
  `C(3n,n) ≡ C(5,4)·C(4,1) = 5·4 ≡ 6 (mod 7)`（3n、n、2n 的 7 进制数字由 11=14_7 移位 c 位得到；
  3n 的对应位为 5,4）。故 C−3≡3 mod7 ⇒ v₇(C−3)=0<3c，7-adic 失败。
  已数值验证 c=1..10 均 ≡6 mod7。
- 若 b=c=0，m=1 被排除。
因此 q=11 的 P/P′ 反例也不能升级（与 2-adic 无关，5/7-adic 直接杀死）。
（对 q=5,7,11 的 3-free 搜索本身也 0 命中，所以这些是“即使有命中也不能升级”的保险结论；q=5 的部分依赖 (∗)，q=7,11 是严格/可严格化的进位与 Lucas 计算。）

### 3.5 直接搜索 n=qm（小范围）

`search_nqm.py`：NMAX=2,000,000，q∈{5,7,11,13,17,19,23,29,31,37,41,43,47}，
枚举所有 q-光滑 m≥2 使 n=qm≤NMAX，对每个素因子用 Kummer + Jacobsthal/Ljunggren + 精确模二项式检查。

结果：
- 总 pair 数：**38,095**（3-free 16,032）；
- q 处（即 `q^3|C(3m,m)−3`）通过：**0**；
- 非 q 素因子全通过：**0**；
- 主猜想反例（全通过）：**0**。
（q=19 的最小命中的 m 约 2.68e9，远大于本直接搜索的 m≤105,263，故本范围看不到。）
日志：`search_nqm.log`, `search_nqm_results.json`。

---

## 4. 条件性结论：P/P′ 反例升级为主反例的判据

设 `q≥5` 素，`m>1` 为 q-光滑，`q∤m`，且 `q³ | C(3m,m)−3`（即 (q,m) 是 P 反例；若再加 3∤m 则是 P′ 反例）。
令 `n=qm`。

**在 q 处**：由 Jacobsthal（q≥5 素，q∤m）`C(3n,n) ≡ C(3m,m) mod q³`，故 `q³ | C(3n,n)−3` 自动成立。
（更强地 `v_q(C(3n,n)−C(3m,m)) ≥ 3+v_q(6m³)=3`。）

**n 为主猜想反例的充要条件**（在 q 处自动通过的前提下）：
记 `m=∏ r^{e_r}`。
1. **(U1) 3∤m**。否则 3|n，且 n 不是 3 的幂（q≥5|n），由已证 p=3 引理 `v₃(C(3n,n)−3)=1<3e₃`，失败。
2. **(U2) 若 2|m**（a=e₂≥1，n=2^a u，u=q·(m/2^a) 奇）：必须 `C(3n,n)` 奇（u 无相邻 1），且
   `v₂(C(3n,n)−3) ≥ 3a`。否则 v₂=0 或 <3a，失败。若 2∤m，则无此条件。
3. **(U3) 对每个奇素数 r≥5 且 r^{e}||m**：
   由一步 Ljunggren（Jacobsthal 迭代一步）`C(3n,n) ≡ C(3n/r,n/r) mod r^{3e}`（因 n 中 r 的指数为 e）；
   必须 `r^{3e} | C(3n/r,n/r)−3`。
   若 r | C(3n,n)（等价 n+2n 在 r 进制有进位），则 r∤C−3，直接失败；否则需实际算模 r^{3e}。
   （对 e=1，这就是 `r³ | C(3n/r,n/r)−3`；不能进一步用 `C(3m,m)` 或 `C(3n/r²,...)` 替代。）

若 (U1)(U2)(U3) 全部成立，则 n=qm 是主猜想的合数反例；反之任何一条失败，n 不是反例。
注意 q 处已自动满足，因此**升级与否完全由 m 的素因子条件 (U1)-(U3) 决定**。

**对已知 15 个命中的检验**：
- q=19 m1、q=19 m2、q=29,37,41,43,47 的 13 个命中均含 3，违反 (U1)；
  且它们的每个 r|m 还在 n 处 v_r=0（更强失败）。
- q=31 m 满足 (U1)，但违反 (U2)：v₂(C−3)=0<57；同时违反 (U3) 对所有 r=5,17,19,23（v_r=0）。
- 因此**已知命中无一升级；而且失败不是单纯 2/3 障碍，而是每个 r|m 都失败**。
- **奇数 3-free 命中**（会绕过 (U2)，只需 (U3)）在当前所有搜索中不存在；
  若未来发现，应优先检查 (U3) 的每一个奇素因子。

**P 与 P′ 的现状**：
- P 已假（q=19 两个反例，见 §1.3）；
- P′ 已假（q=31 一个 3-free 反例，见 §1.5、§2.2）；
- 因此“最大素因子 q 处必败”的路线不能作为主猜想的充分证明；但仍需注意：
  所有已发现 P/P′ 反例升级都在小素因子/所有 r|m 处失败，尚未出现主猜想反例。

---

## 5. 文件与复现命令

工作目录：`D:\数学\.pm\lead\work_2c7\sub2\p-main-counterexample\`

| 文件 | 作用 |
|---|---|
| `enumerate_candidates.py` | 旧 digit-pass 枚举（历史对照；已证明不完整） |
| `enumerate_automaton.py` | 精确 Kummer 自动机枚举 q=5..23，输出 `candidates_auto_q*.json`、`candidates_auto_meta.json` |
| `analysis_auto.py`, `valuation_v2.py` | 对自动机候选测 q³ 与 n=qm 各素因子局部条件，输出 `analysis_auto_q*.json` |
| `extended_search.py` | 扩展到 q=5..23 更大 K（K=300,120,40,28,20/22,18/20,14/16），输出 `extended_search_results*.json` |
| `search_3free.py` | 排除 3 的 q-光滑 m 专用搜索（q=5..47），输出 `search_3free_results.json` |
| `search_nqm.py` | 直接搜索 n=qm≤2,000,000（q≤47），输出 `search_nqm_results.json` |
| `verify_hits.py` | 全部 15 个已知命中的独立复核 + n=qm 逐素因子估值，输出 `verify_hits_results.json`、`verify_hits.log` |
| `verify_2adic.py` | 2-adic 差同余 (∗)、f(a,u) 表、q=7/11 结构性进位/Lucas 检查，输出 `verify_2adic.log` |
| `modbin.py` | 从 `sub/comp-search/modbin.py` 复制的模二项式基础库（未修改 lead 原文件） |

复现命令：
```bash
cd /d/数学/.pm/lead/work_2c7/sub2/p-main-counterexample
python enumerate_automaton.py 5 7 11 13 17 19 23
python analyze_auto.py 5 7 11 13 17 19 23
python extended_search.py
python search_3free.py 5 7 11 13 17 19 23 29 31 37 41 43 47
python search_nqm.py
python verify_hits.py
python verify_2adic.py
```

---

## 6. Evidence report

### What I ran（跑了什么）
1. `python enumerate_candidates.py 5 7 11` and `python enumerate_candidates.py 13 17 19 23`
   (old sufficient digit-pass filter): reproduced P_BRIEF counts q=5:1, q=7:17, q=11:29,
   q=13:82, q=17:174, q=19:543, q=23:824.
2. `python enumerate_automaton.py 5 7 11` and `python enumerate_automaton.py 13 17 19 23`
   (exact 2-state Kummer automaton): candidate counts 9, 44, 186, 478, 1708, 4230, 9164.
   A separate Python check compared the automaton with `modbin.carries_in_double` for
   q=5,7,11,13,17,19,23 and all m=1..5000: 0 mismatches.
3. `python analyze_auto.py 5 7 11 13 17 19 23`
   (for every candidate: q^3-test at m and every prime-power condition at n=qm):
   produced `analysis_auto_q*.json`, `analysis_auto_all.log`; q=19 had exactly 2 q^3 hits
   m1=2681754075 and m2=1473154452000000; allpass=0.
4. Independent verification snippet (own `binom_pp` p-adic factorial implementation,
   self-tested against `math.comb` for all 0<=k<=n<=80 and several (p,q)):
   re-computed C(3m,m) mod 19^3, 19^4 for m1,m2; checked carry in m+2m base 19 = 0,
   old digit-pass = False, and p=3 valuations at n=19m.
5. `python extended_search.py` (automaton, larger K):
   q=5 K=300, q=7 K=120, q=11 K=40, q=13 K=28, q=17 K=20, q=19 K=18, q=23 K=14.
   Additional one-off call of `extended_search.search_q` for q=17 K=22, q=19 K=20, q=23 K=16.
   Logs: `extended_search.log`, `extended2.log`, JSON results.
6. `python search_3free.py` (q=5..23, primes<q excluding 3, large K) and
   `python search_3free.py 29 31 37 41 43 47`.
   Logs: `search_3free.log`, `search_3free_29_47.log`, `search_3free_results.json`.
7. `python search_nqm.py` (all q-smooth m with n=qm<=2,000,000, q<=47):
   log `search_nqm.log`, JSON `search_nqm_results.json`.
8. `python verify_hits.py` (independent p-adic factorial implementation for all 15 known
   hits: C(3m,m) mod q^3 and q^4; all prime-power conditions at n=qm):
   outputs `verify_hits.log`, `verify_hits_results.json`.
9. `python verify_2adic.py`: exact `math.comb` check of (*) for N=1..600; 300 random
   N<=10^9 modular checks; table f(a,u); f(a,5); q=7/11 carry and Lucas checks.
   Output: `verify_2adic.log`.
10. Other one-off Python snippets:
    - `modbin.binom_mod_prime_power(3m,m,29,4)` and `(3n,n,29,4)` for q=29 hit;
    - q-local valuations at n=qm for q=19,29,31,37 hits (mod q^4);
    - exact/mod checks of 2-adic-passing pairs (29,10),(53,10),(79,14),(47,374), etc.

### What it showed（显示了什么）
1. Old digit-pass counts matched P_BRIEF but missed legal candidates; exact automaton found
   the two q=19 hits. Independent check: for m1,
   `C(3m1,m1) mod 19^3=3`, `mod 19^4=27439=3+4*19^3`; for m2,
   `mod 19^3=3`, `mod 19^4=123465=3+18*19^3`. Both have 3|m and fail at p=3:
   `C(3n,n) mod 9 = 0`, `C(3n,n)-3 mod 9 = 6`, hence v_3=1.
2. Extended full-smooth search: main hits table unchanged except q=19's same two hits;
   q=19 K=20: smooth 24,305,701, automaton 4,557, 3-free 1,026, hits=2; q=23 K=16:
   smooth 26,046,668, automaton 11,538, 3-free 2,233, hits=0; q=17 K=22 hits=0;
   q=5,7,11,13 no hits.
3. 3-free search: all zero hits for q=5..23 (K=500,200,60,50,36,30,24) and
   q=29,37,41,43,47 (K=15,13,12,11,11); q=31 K=15 had exactly 1 hit:
   m=819760912156590080=2^19*5*17^2*19^6*23 (even), the known lead hit.
   Therefore no odd 3-free hit was found up to q=47 and these bounds.
4. `verify_hits.py`: all 15 hits satisfy q^3 | C(3m,m)-3; allpass=0.
   Every r|m fails at n=qm:
   - 3|m: v_3(C(3n,n)-3)=1 (3 cases as smallest failing prime: q=19 m1,
     q=37 4662417009483, q=43 622200333092751);
   - every r!=3, including 2: Kummer carry => v_r(C(3n,n)-3)=0.
   Smallest failing prime counts: {2: 12, 3: 3}.
   q=29 hit correction: C(3m,m) mod 29^4=3, so v_29(C(3m,m)-3)>=4 (not 3);
   at n=29m, C(3n,n) mod 29^4=390227, v_29=3.
   q=31 hit special checks: v_2(C(3n,n))=23, C(3n,n) mod 2^10=0 => v_2(C-3)=0<57;
   carries at 5,17,19,23 are 16,11,5,3 => v=0; at 31, v_31(C(3n,n)-3)=3 (mod 31^4=268122).
5. `search_nqm.py`: 38,095 pairs (16,032 3-free); q^3 test passes=0,
   all-non-q pass=0, allpass=0. So no n=qm counterexample in this range.
6. `verify_2adic.py`:
   - exact check N=1..600: 0 mismatches with
     v_2(C(6N,2N)-C(3N,N)) = 3v_2(N)+2+v_2(C(3N,N));
   - 300 random N<=10^9: 0 mismatches;
   - f(a,u) table: u=5: [3,2,2,...]; u=549: [2,5,14,8,8,8,...]; u=521: [2,5,7,7,...];
   - f(a,5)=2 for a=1..8;
   - q=11: 5 | C(3n,n) checked for 1<=b<=14, 0<=c<=14; C(3*11*7^c,11*7^c) mod 7 =6 for c=1..10;
   - q=7: 7*5^b mod 4=3 for b=0..9; 5 | C(3n,n) for 1<=b<=29.
7. 2-adic-passing 3-free q-smooth pairs found/verified: (29,10): exact v_2(C(3n,n)-3)=3;
   (53,10): 4; (79,14): 5; each still fails at q and at some r|m (e.g. (29,10) carries at 29 and 5, v=0).

### What I did not verify（哪些没验证）
- Did not prove the 2-adic difference congruence (*) rigorously (no Lean/paper proof);
  only exact N=1..600 and 300 random large-N modular checks. Consequently f(a,5)=2 for
  a>=9 and the q=5 conditional no-upgrade statement rely on (*) (a=1..8 directly computed).
- Did not run Lean or any formal proof, and did not call ProofMesh (forbidden by task rules).
- Did not exhaustively prove absence of 3-free/odd-3-free hits beyond the searched bounds:
  q=5..23 K values and q=29..47 K values in §1.5 are finite; q>47 was not searched.
- Did not search q=19 beyond 19^20; q=17 beyond 17^22; q=23 beyond 23^16.
- Did not compute exact v_q(C(3n,n)-3) at n=qm for q>=41 hits (only q^3 pass was verified
  for all 15 hits; exact n-level v_q was checked only for q=19,29,31,37).
- Did not directly verify `valuation_v2.py` exhaustively against `math.comb` over a large
  random grid; it was cross-checked indirectly via the independent `binom_pp` implementation
  for the 15 hits and via small binomial self-tests.
- Did not prove that every possible P/P' hit fails at every r|m; that statement is empirical
  for the 15 known hits, not a general theorem.
- Did not investigate whether a special 2-adic u exists with f(a,u)=3a+2 for infinitely many a;
  numerical samples u<=a few thousand, a<=7/8 all stabilized.
- Did not search all n up to 2e6 for arbitrary n; `search_nqm.py` only covered n=qm with q
  prime <=47, q-smooth m, m>1, and n<=2e6 (plus the separate candidate q-smooth searches).
