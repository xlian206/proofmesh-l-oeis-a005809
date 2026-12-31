# L-oeis-a005809 攻坚总结（2026-12-31 初版；2027-01-01 修订）

## 0. 结论

- **没有完成完整证明，也没有找到主猜想反例。** 未向 ProofMesh 提交任何 proof，未假称解决。
- **2027-01-01 重大更新**：原“最大素因子路线”的核心命题 **P 已被反驳**：q=19、m=2681754075=3^7·5^2·7^3·11·13 与 m=1473154452000000=2^8·3^14·5^6·7·11 均为 19-光滑，满足 19³|C(3m,m)−3（且 v_19=3）。加 3∤m 的受限命题 **P′ 也被反驳**：q=31、m=819760912156590080=2^19·5·17^2·19^6·23 为 31-光滑、3-free，满足 31³|C(3m,m)−3。但 n=19m 在 p=3 失败、n=31m 在 p=2 失败，均不是主猜想反例。最大素因子路线失效，主猜想仍开放。
- 目标命题（Gary Detlefs 2013，OEIS A005809；TheoremDB P11704）：
  > 对 n>1，`n^3 | C(3n,n) - 3` 当且仅当 n 是奇素数。
- **这是公开未解猜想**：OEIS 仍标 "Conjecture"；TheoremDB 状态 Open；Left to Solve 页面 Open（1/3 steps proved，至少 12 人尝试、交回 25 次、无已验证解）；公开数值搜索无反例到 10^9。
- 素数方向是已知定理（Meštrović arXiv:1111.3057 §6 eq (35)：p≥5 时 `C(np,p)≡n mod p^3`，取 n=3；p=3 直接 `C(9,3)-3=81`），对应任务节点 `micro_2c7bf2518ffb21ff_1` 已 VERIFIED。
- 本轮由主线程 + 十余个子智能体完成了一批**部分结果、归约、数值验证和两份 Lean 编译通过的局部定理**。两个待证节点 `_2`（偶数）与 `_3`（奇合数）仍 OPEN；只在节点检查点保存了局部 Lean 代码，随后释放租约（详见 §7）。2027-01-01 的 P 攻坚结论与新报告见 §2.5、§4b。

## 1. 任务与公开归约

- 任务 `L-oeis-a005809`；本轮只接/持有两个 normal 节点：
  - `micro_2c7bf2518ffb21ff_2`：`∀ n, n>1 → Even n → ¬ Nat.ModEq (n^3) (Nat.choose (3*n) n) 3`
  - `micro_2c7bf2518ffb21ff_3`：`∀ n, n>1 → Odd n → Nat.ModEq (n^3) (Nat.choose (3*n) n) 3 → Nat.Prime n`
- Left to Solve 已有 Lean 归约三套（本地存于 `leftsolve/`）：
  - **R1**（PR #63843）：n≤101 有限检查；n≥102 时，除 3 外任 p|n 无 Kummer 进位，且 3|n 时恰有一次进位；剩素方向与奇偶两类逆向假设。
  - **R2**（PR #192530）：一步提升 + 素数幂与混合合数判据。H1：`∀p≥5 prime, ¬ C(3p,p)≡3 mod p^6`（等价排除所有真素数幂反例）；H2：混合输入的较小指标失败判据。
  - **R3**（PR #285714）：H1：`∀p≥5 prime, Σ_{i=1}^{p-1}(w−3p²w²)≠0 mod p⁴`，`w=(i(p−i))^{-1}`（与 H1 等价）；H2：无进位+混合 cube-hit 障碍。
- 结论：**所有公开归约的关键假设仍 open**；本题实质等价于“广义 Wolstenholme 型逆命题”，与 Jones 的 Wolstenholme 逆命题同类困难。

## 2. 本轮核心数学结果

### 2.1 精确乘积分解

记 `F(n)=C(3n,n)/3=C(3n−1,n−1)=∏_{k=1}^{n−1}(1+2n/k)`。若 `n=p^e m`（p∤m），按 v_p(k) 分组得精确恒等式
```
F(n) = F(m) · ∏_{r=1}^{e} P_r ,   P_r = ∏_{1≤u<p^r m, p∤u} (1 + 2 p^r m / u).
```
数值（p=5,7，m 多组，r≤3）：
- `P_r ≡ 1 (mod p^{3r})` 且 `v_p(P_r−1)=3r`（p∤m）；
- 一阶和 `v_p(S_r)=2r`、二阶和 `v_p(T_r)=r`，两项在 p^{3r} 阶同时贡献，故精确阶 3r。
- 形式化/严格证明仅部分给出（S_r、T_r 的估值未全部严格化）；这是 padic-theory 报告的主要数值规律。

### 2.2 Jacobsthal / Ljunggren 提升

- 文献（Meštrović eq (37)(39)）：p≥5 素数，`v_p(C(pa,pb)−C(a,b)) ≥ 3 + v_p(ab(a−b))`；迭代得
  ```
  C(3p^e m, p^e m) ≡ C(3p^{e−1}m, p^{e−1}m)  (mod p^{3e}).
  ```
  数值对拍 130+ 组（p=5,7,11,13,17,19，e=1,2,3）全部通过，且差的实际 v_p 多为 3e 或 3e+1。
- 由此：
  ```
  C(3p^e m,p^e m) ≡ C(3m,m)    (mod p^3)   对所有 e≥1；
  C(3p^e m,p^e m) ≡ C(3pm,pm)  (mod p^6)   对 e≥2；
  C(3p^e,p^e)     ≡ C(3p,p)    (mod p^6)   对 e≥2（仅 m=1；一般 m>1 不成立）。
  ```
  **注意更正**：`C(3p^e m,p^e m) ≡ C(3m,m) (mod p^{3e})` 对 e≥2 **不成立**（反例 p=5,e=2,m=1：差 v_5=3<6）。部分子智能体摘要中此句有误，以本节为准。
- 若 p≠3 且 p|C(3n,n)，则 `v_p(C(3n,n)−3)=0`（进位素数秒杀）。
- 对 e≥2：若 `g(p,m):=v_p(C(3pm,pm)−3)<6`，则 `v_p(C(3p^e m,p^e m)−3)=g(p,m)<6≤3e`，该素因子处必失败。

### 2.3 Bernoulli 数与 Wolstenholme 素数

- 精确到 p⁴：`R(pm):=C(3pm,pm)/C(3m,m) ≡ 1 − 2 p³ m³ B_{p−3} (mod p⁴)`（p≥5，p∤m）。
- 取 m=1：`C(3p,p) ≡ 3 − 6 p³ B_{p−3} (mod p⁴)`（与 Meštrović eq (44)/Helou–Terjanian 一致；p=5..23 数值核对）。
- 若 p 不是 Wolstenholme 素数（p∤num(B_{p−3})），则 `v_p(C(3p,p)−3)=3`，所有 p^e（e≥2）在 p 处失败。
- 已知 Wolstenholme 素数 16843、2124679：直接模 p⁷ 计算得 `v_p(C(3p,p)−3)=4 < 6`，故 n=p² 在这两个素数处也失败。**未发现使 `p^6 | C(3p,p)−3` 的素数；排除这种“超 Wolstenholme 素数”是公开级难题**（必要条件含 p² | num(B_{p−3})）。
- 数值观察：`g(p,m)=v_p(C(3pm,pm)−3)` 在 p=5,m≤200000（5∤m）分布最大 5（两处 g=5：m=5041=71²、102031）；p=7,m≤80000 最大 4；p=11 最大 3；p=13 最大 3。**`g(p,m)<6` 仅有有限数值支持，未证明。**

### 2.4 p=3 分支：初等证明（部分细节待补；非 3 幂分支已 Lean 化）

设 n>1，3|n。写 n=3^e m，3∤m。
- **m>1**：`v_3(C(3n,n)−3)=1`（所有 e≥1、m>1）。故 `1<3e`，失败。
- **m=1（n=3^e）**：`v_3(C(3n,n)−3)=4`（e≥1；数值 e≤7）。e=1 即 n=3 为素数满足；e≥2 时 `4<3e`（3e≥6），失败。
- 因此 3 的倍数中**只有 n=3 满足**。
- 严格性说明：已编译 Lean `P3.lean` 严格证明了非 3 幂分支；上面窗口估计 R_3(3^r m)≡1 (mod 3^{3r}) 仅在 r≤3,m≤10 数值核对，完整展开尚未补齐，故“完整初等证明”措辞偏强（p-audit 审计）。
- 证明（granville REPORT §4）：
  - Kummer+最低位：3∤m ⇒ a:=v_3(C(3m,m))≥1。
  - Granville q=1 unit-part：`C(9m,3m)/3^a ≡ C(3m,m)/3^a mod 3`。
  - Lucas：若 a=1、m>1，则 `C(3m,m)/3 = C(3m−1,m−1) ≡ 2 mod 3`。
  - 若 a≥2，C(9m,3m)≡0 mod 9；若 a=1，C(9m,3m)/3≡2 mod 3 ⇒ C≡6 mod 9。两情形均 C−3≡3 或 6 mod 9，v_3=1。
  - n=3^e 用 p=3 的逐层提升与 `C(27,9)≡C(9,3) mod 3^6`，得 v_3=4。

### 2.5 最大素因子路线：P 与 P′ 已被反驳（2027-01-01 改写）

- 设奇合数 n，q=P⁺(n) 最大素因子，n=q^e m（q∤m）。由 Jacobsthal：
  - e=1：`C(3n,n)≡C(3m,m) mod q^3`；故若 `q^3 ∤ C(3m,m)−3`，q 处失败。
  - e≥2：进一步提升，见 §2.2–2.3。
- 路线原归结为命题 **P**（已反驳）：q≥5 素数，q∤m，m>1，`q^3 | C(3m,m)−3 ⇒ P⁺(m)>q`。
  - 即不存在 q-光滑 m>1（q∤m）满足 q³|C(3m,m)−3。
- **反例（q=19）**：
  - `m1=2681754075=3^7·5^2·7^3·11·13`（19∤m1，19-光滑）；`C(3m1,m1) mod 19^3=3`，`mod 19^4=27439=3+4·19^3`，故 v_19(C−3)=3。
  - `m2=1473154452000000=2^8·3^14·5^6·7·11`（19∤m2，19-光滑）；`C mod 19^4=123465=3+18·19^3`，v_19(C−3)=3。
  - 两者 19 进制数字（低位在前）为 `[6,12,4,1,1,0,0,3]`、`[5,12,5,5,5,2,4,0,5,5,12,12]`，精确通过 Kummer 无进位自动机；由 modbin、Granville 窗口乘积、递归 p-adic 阶乘等多路独立复核。
- **受限版本 P′（再加 3∤m）也为假**：`q=31, m=819760912156590080=2^19·5·17^2·19^6·23`（31-光滑、3-free），数字 `[3,5,8,8,4,6,16,15,0,5,8,1,1]`，`C mod 31^3=3`、`mod 31^4=417077=3+14·31^3`，v_31(C−3)=3。
- **旧结论更正**：
  - `F(m) mod q^3` **不是周期函数**：对任意 e≥3，F(1)=1 而 F(1+q^e)≡3 (mod q^3)（Granville 窗口；q=5,7,11 核对）。初版“实测周期 q⁵”错误；`1≤m≤q⁵` 根表只是有限数据，不能推出 P。
  - “每位 d_i≤⌊(q−1)/3⌋”只是充分条件，不是必要条件（q=5,m=3=3_5：2m=11_5，和=14_5 无进位但 d=3>1）。正确判据是 2m 倍乘进位自动机（c_0=0，e_i=(2d_i+c_i) mod q，c_{i+1}=⌊(2d_i+c_i)/q⌋，要求 d_i+e_i<q）。旧候选表遗漏大量候选（含 m1,m2）。
  - `1≤m≤q^5` 的旧根表数值本身正确（q=5,7,11 分别为 11/10/12 个根），仅作有限数据保留。
- **升级检查**：精确自动机搜索 q=5..47 共找到 20 个 P/P′ 命中（q=19:2, 29:1, 31:1, 37:3, 41:4, 43:5, 47:4；命中表见归档 13 或 `sub2/p-main-counterexample/REPORT.md`、`sub2/p-general-search/unified_results.json`）。所有命中取 n=qm 后：
  - 17 个偶数命中在 p=2 处失败（Kummer 进位使 C(3n,n) 偶，故 v₂(C−3)=0<3v₂(n)）；
  - 3 个奇数命中均含 3（q=19 m1、q=37 4662417009483、q=43 622200333092751），在 p=3 处失败（v₃(C−3)=1<3v₃(n)）；
  - q=31 的 3-free 命中 n=31m 仍在 p=2 失败（C mod 2^10=0，v₂(C−3)=0<57），且 5,17,19,23 处全部因 Kummer 进位而 v=0。
  - 目前没有奇数且 3-free 的命中（q≤47；p-general-search 对 q=19..47 的奇数 3-free 定向搜索 11 万余候选亦 0 命中）；没有主猜想反例。
- **结论**：最大素因子 q 处必败的路线（P 或 P′）不能作为主猜想的充分证明；P/P′ 反例本身不等于主猜想反例。后续须研究“为何已知命中都在 2 或 3 失败”或直接寻找同时通过所有局部条件的 n。

### 2.6 偶数情形（节点 `_2`）

- **无偶数反例 n≤2,000,000**（even-case 用 mod 2^64 快速算法，已与 math.comb 对 n≤1000 核对）。
- `v_2(C(3n,n)) = s_2(n)+s_2(2n)−s_2(3n)`；C(3n,n) 奇 ⇔ n 的二进制无相邻 1（其实只看奇部 m 也等价，因 2^a 移位不改进位数）。若 C 偶，则 C−3 奇，v_2=0 立即失败。n≤2e6 偶数中 982290 个这样直接排除。
- 剩余 17710 个无相邻 1 的偶数中，满足 2-adic 达标 `v_2(C−3)≥3a`（n=2^a m）的候选 1643 个；**1643/1643 都在最大奇素因子处失败**。
- n=2^a：`v_2(C(3·2^a,2^a)−3)=2`（a=1..20 数值；Lean 已证 C≡7 mod 8，足以推出 (2^a)^3 不整除 C−3，a≥1）。
- `v_2(C−3)` 随 a 可变但不单调（如 m=549：a=1..5 为 2,5,14,8,8,...），所以不能简单归约到固定 m 或固定 a。
- 偶数含奇素因子 p 时，用 p 的 Jacobsthal 归约可部分处理（n=2p 时 C(3n,n)≡C(6,2)=15 mod p³，故 v_p(C−3)=v_p(12)=0，p≥5）。

### 2.7 反例搜索

- n≤10000 精确 math.comb：满足 n³|C(3n,n)−3 的恰好是奇素数（1228 个），无合数。
- squarefree n=pq（p≤31 prime）：完整分解 N_p=C(3p,p)−3；N_p 的立方素因子只有 p³，以及 p=5 时的 2³（N_5=3000=2³·3·5³，2<p）；不存在 q>p 使 q³|N_p；无解。
- 三素因子、n>10^4 全量搜索未执行（comp-search 被收尾中止；只给出 modbin.py 模块，已验证 n≤500）。
- wolstenholme 的 mod p 扫描：n<300000 奇合数 124003 个中 123852 个被某 p≥5 的 mod p 障碍直接排除；3∤n 且非素数幂的幸存者只有 791=7·113（但 v_7=v_113=1，仍失败）。偶数 3-free 非 2 幂 99982 个全部被 mod p 排除。
- **未发现任何合数反例。**

## 3. Lean 形式化（编译通过，无 sorry）

环境：Lean 4.36.0 + Mathlib rev fc4f59e5；命令 `bash /d/数学/.pm/lead/lean.sh <abs.lean> 240`。

| 文件 | 状态 | 内容 |
|---|---|---|
| `sub/lean-p3/P3.lean` | **RC=0, 0 error, 无 sorry**（本轮重编译确认） | `three_dvd_not_pow_three_not_dvd`: `3|n → n≠0 → (¬∃e, n=3^e) → ¬ n^3 | C(3n,n)−3`。即所有含因子 3 且非 3 的幂的 n 已形式化排除。含 9 个引理：C(3n,n)=3C(3n−1,n−1)、Lucas mod 3 迭代、C(3m−1,m−1)%3≠1 等。 |
| `sub/lean-pp/PowTwo.lean` | **RC=0, 无 sorry，公理仅 propext/Classical.choice/Quot.sound** | `not_modEq_choose_three_of_pow_two`: `a≥1 → ¬ Nat.ModEq ((2^a)^3) (C(3·2^a,2^a)) 3`；先证 `C(3·2^a,2^a)≡7 [MOD 8]`，再推出。 |
| `sub/lean-p3/Check.lean` | rc=1 | 仅是 API 探查（`Nat.dvd_sub'` 不存在），非证明，可忽略。 |
| `sub/lean-pp/PrimePower*.lean` | 未完成/空日志 | 素数幂 p^e 分支未完成，无编译通过证书。 |

- 未证 Lean 缺口：p=3 的 n=3^e 分支（数学证明已有，Lean 需证 `C(3^{e+1}−1,3^e−1)≡28 mod 81`）；一般素数幂；偶数一般情形；q=5 分支（需 Granville 定理）。命题 P 已被反驳，不再作为待证目标。
- Mathlib API 侦察见 `sub/lean-api/REPORT.md`：有 `Choose.lucas_theorem_nat`（需 [Fact p.Prime]）、`Nat.factorization_choose`、`Nat.Prime.dvd_choose`；无 Jacobsthal/Wolstenholme 现成定理。

## 4. 子智能体报告索引（`work_2c7/sub/`）

| 目录 | 内容 |
|---|---|
| `lit-hunter/REPORT.md` | 文献与公开状态（OEIS/TheoremDB/Left to Solve/Mestrovic）；无现成证明、无反例 |
| `padic-theory/REPORT.md` | 乘积分解、Jacobsthal、最大素因子归约、L1–L14 可 Lean 化引理清单 |
| `largest-prime/REPORT.md` | p≤100,m≤10⁴ 解搜索（有限数据仍有效）；命题 P（后被 q=19 反例否定） |
| `even-case/REPORT.md` | 偶数 n≤2e6 扫描、1643 候选、v2 结构、n=2^a |
| `comp-search/REPORT.md` | n≤10000 精确搜索、p≤31 素数对、modbin.py |
| `granville/REPORT.md` | Granville 公式、R(pm) mod p⁶ 展开、p=3 完整证明、g(p,m) 搜索 |
| `wolstenholme/REPORT.md` | Wolstenholme 逆命题文献、Bernoulli 公式、Wolstenholme 素数 v=4、mod p 扫描 |
| `lean-api/REPORT.md` | Mathlib API 清单与基础测试文件 |
| `lean-p3/REPORT.md` | P3.lean 定理列表、p=3 数值与 Lean 障碍 |
| `lean-pp/REPORT.md` | PowTwo.lean 结果（如尚未生成，以文件本身与 compile.log 为准） |

代码/数值脚本都在各子目录；`leftsolve/` 保存 Left to Solve 的 agent.txt、R1/R2/R3 步骤文本与 PR diff。

## 4b. 2027-01-01 命题 P 攻坚阶段报告索引（`work_2c7/sub2/`）

| 目录 | 内容 |
|---|---|
| `p-general-search/REPORT.md` | 精确 Kummer 自动机 + 余数过滤；q=5..47 搜索；发现 q=19（P 反例）与 q=31（P′ 反例）；统一结果 `unified_results.json` |
| `p-audit/REPORT.md` | 独立审计：非周期证明（m=1 vs 1+q^e）、根表核验、digit-bound 非必要、P/P′ 反例复核、逐句更正文本、子报告错误清单 |
| `p-main-counterexample/REPORT.md` | 20 个命中逐素因子升级检查（全部失败）；q=31 例子；2-adic 引理数值；无奇数 3-free 命中；直接搜索 n=qm≤2e6 |
| `p-q5/REPORT.md` | q=5 候选表（10 个含 1）、3-free 候选、e=1 严格 v₂=2（Granville p=2,q=5 得 C≡23 mod32）、e≥2 覆盖与未决数字引理 |
| `p-q11/REPORT.md` | q=11/13 精确候选（11^300 内 187，13^100 内 479，饱和）；3-free 候选；165.8M 小素因子指数盒；障碍分析（非光滑见证 m=161） |
| `p-induction/REPORT.md` | 一般 2-adic 提升引理、q=5 严格分支、q=7/11/13 有限盒排除与数字引理障碍 |
| `p-granville/REPORT.md` | 带进位状态 Granville 窗口公式与局部因子表（q=5,7,19,31）；三反例逐窗口复核；群生成/随机性启发式 |
| `p-literature/REPORT.md` | 受限数字光滑数文献（Senge–Straus、Stewart、Bugeaud、Erdős #406 等）；无现成定理覆盖 P′；Wolstenholme 逆命题类比 |
| `p-q19-deep/`、`p-pfree-search/` | q=19 深入搜索、q≥53 的 3-free/奇数 3-free 搜索（进行中/报告） |

## 5. 仍未解决的核心

1. **最大素因子命题 P（已反驳）及其 3-free 版本 P′（已反驳）**：反例见 §2.5。最大素因子路线失效；20 个已知命中均不能升级为主猜想反例，但“为何所有命中都在 2 或 3 失败”以及是否存在能同时通过全部局部条件的 n，仍无证明。
2. **e≥2 的统一处理**：`g(p,m)<6` 未证；若存在 `p^6 | C(3p,p)−3` 的素数（必要条件 p²|num(B_{p−3})），n=p² 可能成为反例候选。已知两个 Wolstenholme 素数均 v=4 失败。注意：对 e≥3 不能用 `C(3p^e,p^e)≡C(3p,p) mod p^{3e}`，只能用 mod p^6。
3. **混合合数同时条件 / 替代路线**：即使某素因子局部通过，需证明至少另一个素因子失败；P 已假后必须直接处理多个素因子的联合条件。
4. **小素因子分支**：q=5 的 e=1,a≥1 与 e≥2,a=0 已严格排除；其余依赖有限数字引理（5^e 非 fibbinary 等）。q=7,11,13 只有有限盒数值排除，未全称化。
5. **偶数一般情形**：2-adic 不充分（1643 个候选），需与奇素因子联动；n=2^a 已证。
6. **Lean**：p=3 的 3^e 分支、素数幂、偶数一般情形、q=5 分支均未形式化。

## 6. 下一步建议

- 若继续理论攻坚：不要再用 P/P′ 作充分路线；可攻 g(p,m)<6 与 Wolstenholme 型素数排除、小素因子分支的通用数字引理、或“最大素因子局部命中必在小素因子处失败”的联合条件定理。
- 若继续数值：用精确 Kummer 自动机搜索 q-光滑或一般 m，优先找奇数且 3-free 的最大素因子命中（q≤47 无），并检查所有素因子局部条件；或直接对 n 到 10^7–10^8 做 CRT 快速搜索（仍未发现反例的概率高）。
- 若做形式化：先把 p=3 的 3^e 分支（`C(3^{e+1}−1,3^e−1)≡28 mod 81`）补进 P3.lean，可得到“所有 3 的倍数”完整 Lean 定理；再把 PowTwo 与 P3 组装为局部筛；q=5 分支需要先形式化 Granville 型同余。

## 7. 平台动作

- 节点 `_2`、`_3` 租约均曾被 xlian206 持有（epoch 3），期间用 `save_checkpoint` 续期并保存局部 Lean 代码：
  - `_2` 检查点：PowTwo.lean（`not_modEq_choose_three_of_pow_two`）+ 偶数情形数值摘要；
  - `_3` 检查点：P3.lean（`three_dvd_not_pow_three_not_dvd`）+ p=3 分支摘要。
- **未提交任何 proof、未修改任务状态**；收尾时释放两个租约（`save_checkpoint` 带 `release=true`，不带内容字段以保留代码）。
- 所有原始数据与报告在 `D:\数学\.pm\lead\work_2c7\`；本文件为总报告。
