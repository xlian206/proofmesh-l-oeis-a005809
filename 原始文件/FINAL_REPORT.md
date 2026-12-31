# L-oeis-a005809 攻坚总结（2026-12-31）

## 0. 结论

- **没有完成完整证明，也没有找到反例。** 未向 ProofMesh 提交任何 proof，未假称解决。
- 目标命题（Gary Detlefs 2013，OEIS A005809；TheoremDB P11704）：
  > 对 n>1，`n^3 | C(3n,n) - 3` 当且仅当 n 是奇素数。
- **这是公开未解猜想**：OEIS 仍标 "Conjecture"；TheoremDB 状态 Open；Left to Solve 页面 Open（1/3 steps proved，至少 12 人尝试、交回 25 次、无已验证解）；公开数值搜索无反例到 10^9。
- 素数方向是已知定理（Meštrović arXiv:1111.3057 §6 eq (35)：p≥5 时 `C(np,p)≡n mod p^3`，取 n=3；p=3 直接 `C(9,3)-3=81`），对应任务节点 `micro_2c7bf2518ffb21ff_1` 已 VERIFIED。
- 本轮由主线程 + 10 个子智能体完成了一批**部分结果、归约、数值验证和两份 Lean 编译通过的局部定理**。两个待证节点 `_2`（偶数）与 `_3`（奇合数）仍 OPEN；只在节点检查点保存了局部 Lean 代码，随后释放租约（详见 §7）。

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
  C(3p^e m,p^e m) ≡ C(3p,p)    (mod p^6)   对 e≥2。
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

### 2.4 p=3 分支：完整初等证明（论文级，部分 Lean 化）

设 n>1，3|n。写 n=3^e m，3∤m。
- **m>1**：`v_3(C(3n,n)−3)=1`（所有 e≥1、m>1）。故 `1<3e`，失败。
- **m=1（n=3^e）**：`v_3(C(3n,n)−3)=4`（e≥1；数值 e≤7）。e=1 即 n=3 为素数满足；e≥2 时 `4<3e`（3e≥6），失败。
- 因此 3 的倍数中**只有 n=3 满足**。
- 证明（granville REPORT §4）：
  - Kummer+最低位：3∤m ⇒ a:=v_3(C(3m,m))≥1。
  - Granville q=1 unit-part：`C(9m,3m)/3^a ≡ C(3m,m)/3^a mod 3`。
  - Lucas：若 a=1、m>1，则 `C(3m,m)/3 = C(3m−1,m−1) ≡ 2 mod 3`。
  - 若 a≥2，C(9m,3m)≡0 mod 9；若 a=1，C(9m,3m)/3≡2 mod 3 ⇒ C≡6 mod 9。两情形均 C−3≡3 或 6 mod 9，v_3=1。
  - n=3^e 用 p=3 的逐层提升与 `C(27,9)≡C(9,3) mod 3^6`，得 v_3=4。

### 2.5 最大素因子路线与根类

- 设奇合数 n，q=P⁺(n) 最大素因子，n=q^e m（q∤m）。由 Jacobsthal：
  - e=1：`C(3n,n)≡C(3m,m) mod q^3`；故若 `q^3 ∤ C(3m,m)−3`，q 处失败。
  - e≥2：进一步提升，见 §2.2–2.3。
- 路线归结为命题 **P**：q≥5 素数，q∤m，m>1，`q^3 | C(3m,m)−3 ⇒ P⁺(m)>q`。
  - 等价地：若 m 的素因子全 <q（q-光滑），则 q³ 不整除 F(m)−1。
- 数值支持：
  - p≤100、m≤10^4 全扫描：除平凡 m=1 与 p|m 的升降链外，所有解满足 m>p 且 P⁺(m)>p；无 p-光滑非平凡解。
  - **本轮修正并严格枚举根类**：`F(m) mod q^3` 对 m 的周期不是 q⁴（先前的周期测试有空区间漏洞），实测周期为 q⁵（q=5,7,11 上 q⁴ 移位均不成立）。在 1≤m≤q⁵ 内全部根：
    - q=5：`{1,5,25,125,163,191,625,778,815,955,3125}`；非 q 的幂的根：163,191,778(2·389),815(5·163),955(5·191)，均有素因子 >5。
    - q=7：`{1,7,49,343,701,2401,4907(7·701),9612(2²·3³·89),10012(2²·2503),16807}`；均含 >7 素因子。
    - q=11：`{1,11,121,161,1331,1771,14641,19481,19521(3⁴·241),52187(23·2269),52307(19·2753),161051}`；均含 >11 素因子。
  - 即对 q=5,7,11，若周期确为 q⁵，P 对**所有** m 成立（因任意 q-光滑 m 的模 q⁵ 剩余类也在枚举中）。但周期 q⁵ 未对一般 q 证明，且 q≥13 未枚举；P 整体仍未证明。
- 反例路径说明：p-光滑 m 若命中根类，只说明最大素因子 q 局部通过；n=qm 还需其余素因子 r|m 的 r³ 条件同时成立才构成反例。未发现此类同时命中。

### 2.6 偶数情形（节点 `_2`）

- **无偶数反例 n≤2,000,000**（even-case 用 mod 2^64 快速算法，已与 math.comb 对 n≤1000 核对）。
- `v_2(C(3n,n)) = s_2(n)+s_2(2n)−s_2(3n)`；C(3n,n) 奇 ⇔ n 的二进制无相邻 1（其实只看奇部 m 也等价，因 2^a 移位不改进位数）。若 C 偶，则 C−3 奇，v_2=0 立即失败。n≤2e6 偶数中 982290 个这样直接排除。
- 剩余 17710 个无相邻 1 的偶数中，满足 2-adic 达标 `v_2(C−3)≥3a`（n=2^a m）的候选 1643 个；**1643/1643 都在最大奇素因子处失败**。
- n=2^a：`v_2(C(3·2^a,2^a)−3)=2`（a=1..20 数值；Lean 已证 C≡7 mod 8，足以推出 (2^a)^3 不整除 C−3，a≥1）。
- `v_2(C−3)` 随 a 可变但不单调（如 m=549：a=1..5 为 2,5,14,8,8,...），所以不能简单归约到固定 m 或固定 a。
- 偶数含奇素因子 p 时，用 p 的 Jacobsthal 归约可部分处理（n=2p 时 C(3n,n)≡C(6,2)=15 mod p³，故 v_p(C−3)=v_p(12)=0，p≥5）。

### 2.7 反例搜索

- n≤10000 精确 math.comb：满足 n³|C(3n,n)−3 的恰好是奇素数（1228 个），无合数。
- squarefree n=pq（p≤31 prime）：完整分解 N_p=C(3p,p)−3，对每个 p 唯一立方素因子是 p³，故不存在 q>p 使 q³|N_p；无解。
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

- 未证 Lean 缺口：p=3 的 n=3^e 分支（数学证明已有，Lean 需证 `C(3^{e+1}−1,3^e−1)≡28 mod 81`）；一般素数幂；最大素因子命题 P；偶数一般情形。
- Mathlib API 侦察见 `sub/lean-api/REPORT.md`：有 `Choose.lucas_theorem_nat`（需 [Fact p.Prime]）、`Nat.factorization_choose`、`Nat.Prime.dvd_choose`；无 Jacobsthal/Wolstenholme 现成定理。

## 4. 子智能体报告索引（`work_2c7/sub/`）

| 目录 | 内容 |
|---|---|
| `lit-hunter/REPORT.md` | 文献与公开状态（OEIS/TheoremDB/Left to Solve/Mestrovic）；无现成证明、无反例 |
| `padic-theory/REPORT.md` | 乘积分解、Jacobsthal、最大素因子归约、L1–L14 可 Lean 化引理清单 |
| `largest-prime/REPORT.md` | p≤100,m≤10⁴ 解搜索；命题 P；修正 mod p³ 周期误解 |
| `even-case/REPORT.md` | 偶数 n≤2e6 扫描、1643 候选、v2 结构、n=2^a |
| `comp-search/REPORT.md` | n≤10000 精确搜索、p≤31 素数对、modbin.py |
| `granville/REPORT.md` | Granville 公式、R(pm) mod p⁶ 展开、p=3 完整证明、g(p,m) 搜索 |
| `wolstenholme/REPORT.md` | Wolstenholme 逆命题文献、Bernoulli 公式、Wolstenholme 素数 v=4、mod p 扫描 |
| `lean-api/REPORT.md` | Mathlib API 清单与基础测试文件 |
| `lean-p3/REPORT.md` | P3.lean 定理列表、p=3 数值与 Lean 障碍 |
| `lean-pp/REPORT.md` | PowTwo.lean 结果（如尚未生成，以文件本身与 compile.log 为准） |

代码/数值脚本都在各子目录；`leftsolve/` 保存 Left to Solve 的 agent.txt、R1/R2/R3 步骤文本与 PR diff。

## 5. 仍未解决的核心

1. **最大素因子命题 P**：q≥5 素数，q∤m，m>1，q³|C(3m,m)−3 ⇒ P⁺(m)>q。仅对 q=5,7,11 在模 q⁵ 根类枚举上验证；无一般证明。它等价于“q-光滑 m 不落在有限根类中”，是 Wieferich 型条件。
2. **e≥2 的统一处理**：`g(p,m)<6` 未证；若存在 `p^6 | C(3p,p)−3` 的素数（必要条件 p²|num(B_{p−3})），n=p² 可能成为反例候选。已知两个 Wolstenholme 素数均 v=4 失败。
3. **混合合数同时条件**：即使某个素因子局部通过，需证明至少另一个素因子失败。
4. **偶数一般情形**：2-adic 不充分（1643 个候选），需与奇素因子联动；n=2^a 已证。
5. **Lean**：p=3 的 3^e 分支、素数幂、偶数一般情形均未形式化。

## 6. 下一步建议

- 若继续理论攻坚：优先证明 P（或其弱化：q³|C(3m,m)−3 ⇒ m 有素因子 >q）或证明 g(p,m)<6；两者都具有公开问题难度（与 Wolstenholme 逆命题同级）。
- 若继续数值：用 q⁵ 周期根类枚举 q=13,17,19,...，并构造 q-光滑命中根类后检查同时素因子条件；或直接对 n 到 10^7–10^8 做 CRT 快速搜索（仍未发现反例的概率高）。
- 若做形式化：先把 p=3 的 3^e 分支（`C(3^{e+1}−1,3^e−1)≡28 mod 81`）补进 P3.lean，可得到“所有 3 的倍数”完整 Lean 定理；再把 PowTwo 与 P3 组装为局部筛。

## 7. 平台动作

- 节点 `_2`、`_3` 租约均曾被 xlian206 持有（epoch 3），期间用 `save_checkpoint` 续期并保存局部 Lean 代码：
  - `_2` 检查点：PowTwo.lean（`not_modEq_choose_three_of_pow_two`）+ 偶数情形数值摘要；
  - `_3` 检查点：P3.lean（`three_dvd_not_pow_three_not_dvd`）+ p=3 分支摘要。
- **未提交任何 proof、未修改任务状态**；收尾时释放两个租约（`save_checkpoint` 带 `release=true`，不带内容字段以保留代码）。
- 所有原始数据与报告在 `D:\数学\.pm\lead\work_2c7\`；本文件为总报告。
