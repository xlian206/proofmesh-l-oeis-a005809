# th-lean 报告：3 的纯幂分支 `n = 3^e (e ≥ 2)` 的 Lean 4 形式化

日期：2027-01-01
目录：`D:\数学\.pm\lead\work_2c7\sub2\th-lean\`
工具：Lean 4.36 + Mathlib v4.36（`/d/goldbach-env/lean-setup/proj`，经 `/d/数学/.pm/lead/lean.sh` 调用 `lake env lean`）。
未调用 ProofMesh API；未修改目录外任何文件。

## 0. 结论速览

| 文件 | 内容 | 编译结果 | 公理依赖 | 状态 |
|---|---|---|---|---|
| `PureThree.lean`（357 行） | **纯 3 幂分支完整证明**：`e ≥ 2 → ¬ (3^e)^3 ∣ C(3·3^e, 3^e) − 3`，以及 `Nat.ModEq` 形式；核心同余 `A_e = C(3^{e+1}−1, 3^e−1) ≡ 28 (mod 81)`（∀ e ≥ 1） | **RC = 0**（`compile5.log`，0 error） | `[propext, Classical.choice, Quot.sound]`（**无 `sorryAx`、无 `Lean.trustCompiler`/`native_decide`**） | **完成** |
| `P3.lean`（副本，257 行） | 既有结果：`3 ∣ n` 且 `n` 非 3 的幂时 `n^3 ∤ C(3n,n) − 3` | **RC = 0**（`p3_copy.log`；仅有 1 条 `ring → ring_nf` 建议信息） | `[propext, Classical.choice, Quot.sound]`（`p3_axioms.log`；无 `sorryAx`） | 原样通过复验 |
| `PowTwo.lean`（副本，377 行） | 既有结果：`n = 2^a (a ≥ 1)` 时 `(2^a)^3 ∤ C(3·2^a,2^a) − 3` | **RC = 0**（`powtwo_copy.log`；仅有未使用变量等 linter warning） | `[propext, Classical.choice, Quot.sound]`（文件末尾 `#print axioms` 输出，无 `sorry`） | 原样通过复验 |

> 本报告只声称 **`PureThree.lean` 中列出的定理经 Lean 4.36 内核实际编译通过（RC=0，无 `sorry`）**。
> 未把探索草稿或数值观察说成已证。

## 1. 目标命题（精确数学陈述）

主猜想（OEIS A005809 / TheoremDB P11704）：对整数 `n > 1`，
\[
n^3 \mid \binom{3n}{n}-3 \quad\Longleftrightarrow\quad n \text{ 是奇素数}.
\]

本任务针对**纯 3 幂分支**：

> **定理（本文件形式化）**：对每个整数 `e ≥ 2`，令 `n = 3^e`，则
> \[
> (3^e)^3 = 3^{3e} \nmid \binom{3\cdot 3^e}{3^e}-3.
> \]

说明：`e = 1` 时 `n = 3` 是素数，且 `C(9,3) − 3 = 84 − 3 = 81`，`3^3 = 27 \mid 81`；因此 `e ≥ 2` 恰好是该分支的全部合数情形。`n = 3^e (e≥2)` 是合数，本定理排除了它们成为主猜想反例的可能。

对应 Lean 声明（`PureThree.lean`）：

```lean
theorem three_pow_three_not_dvd (e : ℕ) (he : 2 ≤ e) :
    ¬ (3 ^ e) ^ 3 ∣ Nat.choose (3 * 3 ^ e) (3 ^ e) - 3

theorem not_modEq_choose_three_pow_three (e : ℕ) (he : 2 ≤ e) :
    ¬ Nat.ModEq ((3 ^ e) ^ 3) (Nat.choose (3 * 3 ^ e) (3 ^ e)) 3
```

（第二章已证明、且与本文件组合可覆盖全部 `3 ∣ n, n > 1`：
- 若 `3 ∣ n` 且 `n` 不是 3 的幂：由 `P3.lean` 的 `LeanP3.three_dvd_not_pow_three_not_dvd` 排除；
- 若 `n = 3^e`：`e = 1` 即 `n = 3`（素数，满足同余，`27 ∣ 81`）；`e ≥ 2` 由本文件 `three_pow_three_not_dvd` 排除。
因此 `3 ∣ n, n > 1` 时，满足 `n^3 ∣ C(3n,n)−3` 的只有 `n = 3`。
这里“组合”是数学上的分情形结论；两个文件各自独立编译，未写成单个合并的 Lean 定理。）

## 2. 完整证明（与 `PureThree.lean` 一一对应）

记
\[
A_e := \binom{3^{e+1}-1}{3^e-1} \quad (e \ge 0),\qquad
U_e := \{u \in \mathbb N : 1 \le u \le 2\cdot 3^e,\ 3 \nmid u\},
\]
\[
Q_e := \prod_{u \in U_e} \frac{3^{e+1}-u}{u},\qquad
N_e := \prod_{u \in U_e} (3^{e+1}-u),\qquad
D_e := \prod_{u \in U_e} u.
\]

### 2.1 组合数乘积公式（`choose_prod`，第 23 行）

对 `M ≥ 1`、`k ≤ M−1`，在 `ℚ` 中
\[
\binom{M-1}{k} = \prod_{i=1}^{k} \frac{M-i}{i}.
\]
Lean 证明：对 `k` 归纳，使用 `Nat.choose_succ_right_eq`：
`C(M-1,k+1)·(k+1) = C(M-1,k)·(M-1-k)`，在 `ℚ` 中消去 `k+1` 后与 `Ioc 0 (k+1) = insert (k+1) (Ioc 0 k)` 的乘积递推匹配（`choose_prod`）。

### 2.2 层级拆分（`splitting`，第 68 行）

由对称性 `C(3^{e+1}−1, 3^e−1) = C(3^{e+1}−1, 2·3^e)` 及 2.1：
\[
A_e = \prod_{i=1}^{2\cdot 3^e} \frac{3^{e+1}-i}{i}.
\]
把 `i ∈ [1, 2·3^e]` 按 `3 ∣ i` 与 `3 ∤ i` 分为两类。
- `3 ∤ i` 的乘积恰为 `Q_e`；
- `i = 3j`（`1 ≤ j ≤ 2·3^{e-1}`）时
  \[
  \frac{3^{e+1}-3j}{3j} = \frac{3^e-j}{j},
  \]
  这些因子的乘积由 2.1 为 `C(3^e−1, 2·3^{e-1}) = A_{e-1}`。

故（`e ≥ 1`）
\[
\boxed{A_e = Q_e \cdot A_{e-1}} \qquad (\text{Lean: } \texttt{splitting}).
\]
其中 `A_0 = C(2,0) = 1`。

### 2.3 `Q_e = N_e / D_e` 与互素性

- `Q_eq_N_div_D`（第 132 行）：在 `ℚ` 中由 `Finset.prod_div_distrib` 得 `Q_e = N_e / D_e`。
- `D_pos`（第 146 行）：`0 < D_e`（每个 `u ∈ U_e` 有 `u ≥ 1`）。
- `D_coprime_81`（第 153 行）：每个 `u ∈ U_e` 满足 `3 ∤ u`，由 `Nat.Prime.coprime_pow_of_not_dvd` 得 `Coprime u (3^4)`，再用 `Nat.Coprime.prod_left` 得
  \[
  \gcd(D_e, 81) = 1,\qquad 81 = 3^4.
  \]

### 2.4 模 81 同余 `N_e ≡ D_e (mod 81)`（`ND_modEq`，第 204 行）

**情形 `e ≥ 3`**：此时 `e+1 ≥ 4`，故 `81 = 3^4 ∣ 3^{e+1}`，于是对每个 `u ∈ U_e`，
\[
3^{e+1}-u \equiv -u \pmod{81}.
\]
因此
\[
N_e \equiv \prod_{u\in U_e}(-u) = (-1)^{|U_e|} D_e \pmod{81}.
\]
`U_card_even`（第 164 行）证明 `|U_e|` 为偶数：`U_e` 是 `Ioc 0 (2·3^e)` 中不被 3 整除的数，而
`#{x ∈ Ioc 0 n : 3 ∣ x} = n / 3`（Mathlib `Nat.Ioc_filter_dvd_card_eq_div`），故
\[
|U_e| = 2\cdot 3^e - \left\lfloor \frac{2\cdot 3^e}{3} \right\rfloor
      = 2\cdot 3^e - 2\cdot 3^{e-1} = 4\cdot 3^{e-1},
\]
为偶数。于是 `N_e ≡ D_e (mod 81)`。

**情形 `e = 2`**：`U_2 = {1,2,4,5,7,8,10,11,13,14,16,17}`（`U_two`，第 187 行，`ext` + `omega`）。直接有限乘积计算（`N_two`、`D_two`，`norm_num`）：
\[
N_2 = 680581982080000,\qquad D_2 = 12197785600,
\]
二者模 81 均为 55，故 `N_2 ≡ D_2 (mod 81)`（`ND_modEq_two`，第 201 行）。

### 2.5 `A_e ≡ 28 (mod 81)`（`A_modEq`，第 291 行）

由 2.2、2.3，在 `ℚ` 中 `A_e = (N_e/D_e)·A_{e-1}`，而 `A_e, A_{e-1}, N_e, D_e` 均为整数，故（`A_step`，第 240 行）
\[
A_e \cdot D_e = N_e \cdot A_{e-1}\qquad(\mathbb N\text{ 中等式}).
\]
对 `e ≥ 2`，2.4 给出 `N_e ≡ D_e (mod 81)`，于是
\[
A_e D_e \equiv A_{e-1} D_e \pmod{81}.
\]
因 `gcd(D_e,81)=1`，可用 `Nat.ModEq.cancel_right_of_coprime` 消去 `D_e`，得
\[
A_e \equiv A_{e-1} \pmod{81}\qquad (e \ge 2).
\]
基点 `A_1 = C(8,2) = 28`（Lean 用内核归约验证 `A 1 = 28`）。归纳得
\[
\boxed{A_e \equiv 28 \pmod{81}\qquad \text{对所有 } e \ge 1.}
\]

### 2.6 集成为整除否定（`three_pow_three_not_dvd`，第 303 行）

由 `Nat.choose_mul_right`（`n = 3^e ≠ 0`）：
\[
\binom{3n}{n} = \frac{3n}{n}\binom{3n-1}{n-1} = 3\binom{3n-1}{n-1} = 3A_e.
\]
设 `A_e = 81q + 28`（由 2.5），则
\[
A_e - 1 = 81q + 27 = 27(3q+1),
\]
\[
\binom{3n}{n} - 3 = 3(A_e - 1) = 81(3q+1).
\]
因此 `(C(3n,n) − 3) % 243 = 81`（不是 0），即 `243 ∤ C(3n,n) − 3`。

当 `e ≥ 2` 时，`3e ≥ 6 ≥ 5`，故 `243 = 3^5 ∣ 3^{3e} = (3^e)^3`。
若 `(3^e)^3 ∣ C(3·3^e,3^e) − 3`，则由传递性 `243 ∣ C(3·3^e,3^e) − 3`，与上面 `(C−3) % 243 = 81` 矛盾。定理得证。

（`not_modEq_choose_three_pow_three` 第 339 行：由 `Nat.modEq_iff_dvd'` 把 `C ≡ 3 (mod (3^e)^3)` 化为 `(3^e)^3 ∣ C − 3`，再用主定理。）

### 2.7 证明结构对照表

| 数学步骤 | Lean 声明（`PureThree.lean`） | 行号 |
|---|---|---|
| `C(M−1,k) = ∏ (M−i)/i` (ℚ) | `choose_prod` | 23 |
| 层级集合 / 乘积 / 分子 / 分母 | `U, Q, N, D` | 55–65 |
| `A_e = Q_e · A_{e-1}` | `splitting` | 68 |
| `Q_e = N_e/D_e` | `Q_eq_N_div_D` | 132 |
| `D_e > 0`，`gcd(D_e,81)=1` | `D_pos`, `D_coprime_81` | 146, 153 |
| `|U_e|` 偶（`= 4·3^{e-1}`） | `U_card_even` | 164 |
| `U_2` 与 `e=2` 数值 | `U_two`, `N_two`, `D_two`, `ND_modEq_two` | 187, 193, 197, 201 |
| `N_e ≡ D_e (mod 81)` | `ND_modEq` | 204 |
| `A_e = C(3^{e+1}−1, 3^e−1)` | `A` | 237 |
| `A_e ≡ A_{e-1} (mod 81)` | `A_step` | 240 |
| `A_e ≡ 28 (mod 81)`（∀ e≥1） | `A_modEq` | 291 |
| **主定理（整除形式）** | `three_pow_three_not_dvd` | 303 |
| **主定理（`Nat.ModEq` 形式）** | `not_modEq_choose_three_pow_three` | 339 |

## 3. 编译与公理审计（实际运行结果）

### 3.1 编译命令

```bash
bash /d/数学/.pm/lead/lean.sh D:/数学/.pm/lead/work_2c7/sub2/th-lean/PureThree.lean 480 \
    > compile5.log 2>&1; echo "RC=$?" >> compile5.log
```

`lean.sh` 位于 `/d/数学/.pm/lead/lean.sh`，作用是在 `/d/goldbach-env/lean-setup/proj` 下执行 `lake env lean`（带 olean 读取失败重试）。`PureThree.lean` 仅 `import Mathlib`。

### 3.2 结果（`compile5.log` 原文尾部）

```text
'LeanPureThree.three_pow_three_not_dvd' depends on axioms: [propext, Classical.choice, Quot.sound]
'LeanPureThree.not_modEq_choose_three_pow_three' depends on axioms: [propext, Classical.choice, Quot.sound]
RC=0
```

- 编译返回码：**RC=0**；`compile5.log` 中没有任何 `error` 行（只有上述 `#print axioms` 输出和 `RC=0`）。
- `#print axioms` 显示两条主定理仅依赖标准公理 `propext, Classical.choice, Quot.sound`；**不含 `sorryAx`，不含 `Lean.trustCompiler`**。
- 全文件 `grep -n "sorry\|admit\|native_decide\|trustCompiler"` 无任何命中；`n = 2` 的有限计算用显式集合 + `norm_num`/内核归约，`A 1 = 28` 用 `decide`（纯内核），未用 `native_decide`。
- 早先版本（`compile1.log`–`compile4.log`）的错误均已修复；`compile5.log` 为最终通过日志。

### 3.3 目录中两个既有文件副本的复验

- `P3.lean` 副本（与 `sub/lean-p3/P3.lean` 字节相同）：`bash lean.sh .../P3.lean 360 > p3_copy.log`，**RC=0**；日志仅含 1 条 `ring → ring_nf` 建议信息，无 error；文件内无 `sorry`/`admit`/`native_decide`。另将同一文件加 `#print axioms LeanP3.three_dvd_not_pow_three_not_dvd` 编译为 `P3_axiomcheck.lean`，**RC=0**，`p3_axioms.log` 末尾输出
  `'LeanP3.three_dvd_not_pow_three_not_dvd' depends on axioms: [propext, Classical.choice, Quot.sound]`。
- `PowTwo.lean` 副本（与 `sub/lean-pp/PowTwo.lean` 字节相同）：`bash lean.sh .../PowTwo.lean 360 > powtwo_copy.log`，**RC=0**；仅有未使用变量等 linter warning；末尾 `#print axioms` 输出
  `[propext, Classical.choice, Quot.sound]`（三条定理均同），无 `sorry`、无 `native_decide`。

（`P3_axiomcheck.lean` 是仅在副本末尾追加一行 `#print axioms` 的审计文件，用于读取公理列表，不改变任何既有证明。）

## 4. 数值复核（Python，独立于 Lean）

用 `py -3.11` 精确整数运算复核（`e = 1..5`）：

- `A_e = C(3^{e+1}−1, 3^e−1)` 对 `e = 1,2,3,4,5` 满足 `A_e mod 81 = 28`、`A_e mod 243 = 28`；
- `C(3·3^e, 3^e) − 3` 对 `e = 1..5` 均满足 `mod 243 = 81`（故 `e ≥ 2` 时不被 `3^{3e}` 整除）；
- 有限乘积恒等式复核：`A_1 = 28`，`A_2 = 1562275 = Q_2 · 28`（`Q_2 = 1562275/28`），`A_3 = 768759815833950334240`，`A_4 = 269572918465689199546734209051755410627688223148907168976762338687`，与 `∏ Q_k` 递推一致；
- `e=2`：`U_2 = {1,2,4,5,7,8,10,11,13,14,16,17}`，`N_2 = 680581982080000 ≡ 55 (mod 81)`，`D_2 = 12197785600 ≡ 55 (mod 81)`。

这些数值只作为交叉校验与直觉来源；Lean 中是全称证明，不依赖数值列表（除 `e=2` 的有限验证，而它作为单独一般性论证的基例被严格证明）。

## 5. 与已知结果的关系

1. **素数方向**：已知定理（`p ≥ 5` 时 `C(np,p) ≡ n (mod p^3)`，Meštrović arXiv:1111.3057 §6 eq (35)；`p = 3` 时 `C(9,3) − 3 = 81`）。本文件只处理合数中 `n = 3^e (e ≥ 2)` 这一支，不涉及素数方向。
2. **`P3.lean`（既有的 `3 ∣ n` 分支）**：`P3.lean` 已严格证明：若 `3 ∣ n`、`n ≠ 0` 且 `n` 不是 3 的幂，则 `n^3 ∤ C(3n,n) − 3`。本文件补齐了它明确留下的唯一情形 `n = 3^e`（`e ≥ 2`）。两者合起来覆盖 `3 ∣ n` 的全部 `n > 1`：
   - `n = 3`：素数，`27 ∣ 81`；
   - `n ≠ 3` 且 `3 ∣ n`：`n` 不是素数，`n^3 ∤ C(3n,n) − 3`。
   即对 `3 ∣ n, n > 1`：`n^3 ∣ C(3n,n) − 3 ⇔ n = 3`（在 `3 ∣ n` 范围内）。
3. **`PowTwo.lean`（`n = 2^a` 分支）**：与本文件相互独立；其已证 `C(3·2^a,2^a) ≡ 7 (mod 8)` 并排除 `n = 2^a`。本文件证明了类似的 3 进版本 `C(3^{e+1},3^e) ≡ 3 (mod 81)`（等价于 `A_e ≡ 28 mod 81`）。
4. **未覆盖部分（不要夸大）**：主猜想的合数方向仍然开放。本文件与 `P3.lean` 只覆盖含因子 3 的合数（以及 `PowTwo.lean` 覆盖 2 的纯幂）；不含因子 3 的奇合数（最小素因子 `p ≥ 5`）、一般偶数（含奇素因子）及一般 `p^e (p ≥ 5, e ≥ 2)` 都未在此形式化。`n = 3^e` 这一支的解决不构成主猜想合数方向的完整证明。

## 6. 文件清单

```
D:\数学\.pm\lead\work_2c7\sub2\th-lean\
  PureThree.lean        # 交付主文件：纯 3 幂分支完整形式化（RC=0，无 sorry）
  REPORT.md             # 本报告
  compile1.log ... compile5.log  # 迭代编译日志（compile5.log 为最终 RC=0）
  P3.lean               # 既有 sub/lean-p3/P3.lean 的逐字节副本（复验 RC=0）
  PowTwo.lean           # 既有 sub/lean-pp/PowTwo.lean 的逐字节副本（复验 RC=0）
  p3_copy.log           # P3.lean 副本编译日志（RC=0）
  powtwo_copy.log       # PowTwo.lean 副本编译日志（RC=0）
  P3_axiomcheck.lean    # P3.lean 副本 + #print axioms 一行（审计用）
  p3_axioms.log         # P3 主定理公理列表日志
  Probe.lean, Probe2.lean, probe2.log
                        # API/语法探测与有限乘积计算测试，非交付证明
```

说明：`PureThree.lean` 是本次工作唯一新增的证明文件；`P3.lean`、`PowTwo.lean` 仅复制到本目录用于独立复验，未改内容。所有写入均限制在 `D:\数学\.pm\lead\work_2c7\sub2\th-lean\` 内。

## 7. 下一步建议

1. **合并 `3 ∣ n` 分支**：可将 `P3.lean` 的 `three_dvd_not_pow_three_not_dvd` 与本文件的 `three_pow_three_not_dvd` 接入同一顶层定理（例如在专门的汇总文件中用 `by_cases hpow : ∃ e, n = 3^e` 分情形），得到 `n > 1 ∧ 3 ∣ n → (n^3 ∣ C(3n,n)−3 ↔ n = 3)`；目前两文件独立编译，数学上已可组合，但尚未写成单个 Lean 定理。
2. **推广 `A_e ≡ 28 (mod 81)` 的思路到 `p ≥ 5` 的 `p^e` 分支**：本文件的层级乘积拆分/模幂比较框架可能与 Jacobsthal 型同余结合，但 `p ≥ 5` 需要 `C(3p,p)−3` 的精确 `p`-进赋值（Wolstenholme 型）与 `e ≥ 2` 的稳定性，难度远高于 `p = 3`；本轮未形式化。
3. **一般合数**：仍需处理不含因子 3 的合数；这是主猜想合数方向的真正剩余部分，不能由本分支推出。
4. 若要把 `PureThree.lean` 提交到 ProofMesh（本任务未调用 API），建议只提交 `PureThree.lean` 中 `three_pow_three_not_dvd` / `not_modEq_choose_three_pow_three` 及其无 `sorry` 的支撑引理；公理列表为 `[propext, Classical.choice, Quot.sound]`，无 `Lean.trustCompiler`。
