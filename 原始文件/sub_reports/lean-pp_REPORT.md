# lean-pp 报告：n = 2^a 分支与素数幂小情形（Lean 4.36 / Mathlib v4.36）

日期：2026-12-31
目录：`D:\数学\.pm\lead\work_2c7\sub\lean-pp\`

## 0. 结论速览

| 文件 | 内容 | 编译结果 | 公理 | 状态 |
|---|---|---|---|---|
| `PowTwo.lean` | **n = 2^a（a ≥ 1）完整证明**：`¬ (2^a)^3 ∣ C(3·2^a,2^a) − 3` 及 `¬ Nat.ModEq ((2^a)^3) (C(3·2^a,2^a)) 3`；含一般同余 `C(3·2^a,2^a) ≡ 7 (mod 8)` | **RC = 0**（`compile.log`，约 8–12 s） | `[propext, Classical.choice, Quot.sound]`（**无 sorry / 无 native_decide**） | **完成** |
| `PrimePower.lean` | p = 5, e = 2：`¬ (5^2)^3 ∣ C(3·5^2,5^2) − 3` 与 ModEq 形式，纯 kernel `decide` | **RC = 0**（`compile_primepower.log`） | `[propext]`（无 sorry / 无 trustCompiler） | **完成（仅此一个情形）** |
| `PrimePowerNative.lean` | p=7,e=2；p=5,e=3；p=11,e=2 的 `native_decide` 验证 | RC = 0（`compile_native.log`） | 含 `_native.native_decide.ax_*`（**Lean.trustCompiler**） | 仅作数值/计算证据，**不建议直接交 ProofMesh** |
| 一般 p^e（p ≥ 5 素数，e ≥ 2）| `p^{3e} ∤ C(3p^e,p^e) − 3` 一般定理 | — | — | **未形式化**（见 §4 障碍与路线） |

`PowTwo.lean` 中 **没有任何 `sorry`**；`#print axioms` 输出仅
`propext, Classical.choice, Quot.sound`。

## 1. 编译命令（均已实际运行）

```bash
# 主文件（n = 2^a 分支，RC=0）
bash /d/数学/.pm/lead/lean.sh /d/数学/.pm/lead/work_2c7/sub/lean-pp/PowTwo.lean 300

# p = 5, e = 2（纯 kernel decide，RC=0）
bash /d/数学/.pm/lead/lean.sh /d/数学/.pm/lead/work_2c7/sub/lean-pp/PrimePower.lean 120

# 附加 native_decide 小情形（RC=0，但依赖 trustCompiler）
bash /d/数学/.pm/lead/lean.sh /d/数学/.pm/lead/work_2c7/sub/lean-pp/PrimePowerNative.lean 120
```

环境：`D:\goldbach-env\lean-setup`，Lean 4.36.0 + Mathlib v4.36；`lean.sh` 在
`/d/goldbach-env/lean-setup/proj` 下 `lake env lean`。全部为按需 import
（`Mathlib.Data.Nat.Choose.Vandermonde/Factorization`, `ZMod.Basic`,
`Algebra.Ring.Parity`, `Mathlib.Tactic`），单次编译 ~8–12 s。

## 2. `PowTwo.lean` 已验证引理/定理清单

文件命名空间 `LeanPP`。

### 2.1 2-adic 赋值与基础 helper

1. `factorization_two_choose_two_pow`：
   `0 < k < 2^a → (Nat.choose (2^a) k).factorization 2 = a - k.factorization 2`
   （直接由 Mathlib `Nat.factorization_choose_prime_pow` 得到，Kummer 定理在 2 的幂处的特例）。
2. `factorization_two_le_of_lt_two_pow`：
   `0 < k < 2^a → k.factorization 2 ≤ a - 1`。
3. `eight_dvd_choose_mul_choose`：
   `1 ≤ k < 2^a → 8 ∣ Nat.choose (2 * 2^a) k * Nat.choose (2^a) k`。
   证明：两个因子 2-adic 赋值分别为 `a+1-v2(k)` 与 `a-v2(k)`，和为
   `2a+1-2v2(k) ≥ 2a+1-2(a-1) = 3`，故 8 整除乘积。
4. `factorization_two_choose_half`：
   `a ≥ 1 → (Nat.choose (2^a) (2^(a-1))).factorization 2 = 1`。
5. `sq_eq_one_mod_eight_of_odd`：`y % 2 = 1 → y^2 % 8 = 1`
   （写 `y = 2t+1`，`y^2 = 4t(t+1)+1`，`t(t+1)` 偶）。
6. `sq_eq_four_of_factorization_two_one`：
   `x.factorization 2 = 1 → (x : ZMod 8)^2 = 4`
   （写 `x = 2y`，`y` 奇，故 `x^2 = 4y^2 ≡ 4 (mod 8)`）。

### 2.2 两个模 8 求和计算

7. `choose_three_mul_mod_eight`（Vandermonde）：
   `a ≥ 1 → (C(3·2^a, 2^a) : ZMod 8) = 1 + (C(2·2^a, 2^a) : ZMod 8)`。
   证明：`Nat.add_choose_eq` 得 `C(3m,m) = Σ_{i=0}^{m} C(2m,i) C(m,m−i)`；
   `1 ≤ i ≤ m−1` 时由引理 3 该项 `≡ 0 (mod 8)`；端点 `i=0` 给 1，`i=m` 给 `C(2m,m)`。
   实现上用 `Finset.add_sum_erase` 剥去 `i=0` 与 `i=m`，余项用 `Finset.sum_eq_zero`。
8. `central_choose_mod_eight`（平方行恒等式）：
   `a ≥ 1 → (C(2·2^a, 2^a) : ZMod 8) = 6`。
   证明：`Nat.sum_range_choose_sq` 得 `C(2m,m) = Σ_{i=0}^{m} C(m,i)^2`。
   端点 `i=0,m` 各给 1；`1 ≤ i ≤ m−1, i ≠ 2^(a-1)` 时
   `v2(C(m,i)) = a − v2(i) ≥ 2`，故 `4 ∣ C(m,i)`，平方被 8 整除；
   唯一特殊项 `i = 2^(a-1)` 的赋值恰为 1（引理 4），由引理 6 平方 `≡ 4 (mod 8)`。
   合计 `1 + 1 + 4 ≡ 6 (mod 8)`。

### 2.3 主定理

9. `choose_three_pow_two_mod_eight`：
   `a ≥ 1 → (Nat.choose (3 * 2^a) (2^a) : ZMod 8) = 7`
   （由 7、8 相加：`1 + 6 = 7`）。
10. `choose_three_pow_two_modEq_eight`：
    `a ≥ 1 → Nat.ModEq 8 (Nat.choose (3 * 2^a) (2^a)) 7`。
11. `choose_three_pow_two_sub_three_mod_eight`：
    `a ≥ 1 → Nat.ModEq 8 (Nat.choose (3 * 2^a) (2^a) − 3) 4`
    （即 `C − 3 ≡ 4 (mod 8)`，故 `v2(C − 3) = 2`）。
12. `not_dvd_choose_sub_three_of_pow_two`（**主定理，整除形式**）：
    `a ≥ 1 → ¬ (2^a)^3 ∣ Nat.choose (3 * 2^a) (2^a) − 3`。
    证明：`(2^a)^3 = 2^{3a}`，`8 = 2^3 ∣ 2^{3a}`（因 `a ≥ 1`）；若 `(2^a)^3 ∣ C−3`
    则 `8 ∣ C−3`，但引理 11 给 `(C−3) % 8 = 4`，矛盾。
13. `not_modEq_choose_three_of_pow_two`（**节点 `_2` 的 2 的幂分支，ModEq 形式**）：
    `a ≥ 1 → ¬ Nat.ModEq ((2^a)^3) (Nat.choose (3 * 2^a) (2^a)) 3`。
    证明：由 `Nat.modEq_iff_dvd'`（`C ≥ 3` 由 `(C−3)%8=4` 推出）把 `C ≡ 3 (mod (2^a)^3)`
    化为 `(2^a)^3 ∣ C − 3`，用引理 12 矛盾。

> 注：节点 `_2` 要求所有偶数 n；本文件只覆盖 `n = 2^a`（a ≥ 1，即 2 的幂）。
> 一般偶数含奇素因子，需要 §4 中 p ≥ 5 的 Jacobsthal 型工具，本文件未形式化。

## 3. `PrimePower.lean`：p = 5, e = 2（kernel 安全）

- `five_sq_not_dvd`：`¬ (5^2)^3 ∣ Nat.choose (3 * 5^2) (5^2) − 3`
  （即 `5^6 = 15625 ∤ C(75,25) − 3`，等价于 `v5(C(75,25) − 3) = 3` 的“不被 5^6 整除”部分）。
- `five_sq_not_modEq`：`¬ Nat.ModEq ((5^2)^3) (Nat.choose (3 * 5^2) (5^2)) 3`。
- 证明方式：`by decide`（纯 kernel 归约，无 `native_decide`）。
  `#print axioms` 仅 `[propext]`。
- `PrimePowerNative.lean`（辅助，**依赖 `Lean.trustCompiler`**）：
  `seven_sq_not_dvd`（7^2, e=2）、`five_cube_not_dvd`（5^3, e=3）、
  `eleven_sq_not_dvd`（11^2, e=2），均 `by native_decide`。
  kernel `decide` 对 p=7,e=2 与 p=5,e=3 触发 `max recursion depth`（见 `DecideTest2.lean` 试验，
  未计入交付），故这些仅作计算证据；**一般 p^e 未形式化**。

## 4. 未完成部分：一般 p^e（p ≥ 5，e ≥ 2）的障碍与路线

目标：`p^{3e} ∤ C(3p^e,p^e) − 3`，已知（数值上）`v_p(C(3p^e,p^e) − 3) = 3`（e ≥ 2），而 `3 < 3e`。

### 4.1 数值验证（本会话用 Python 复算）

- `v_p(C(3p,p) − 3) = 3` 对全部素数 `5 ≤ p < 2000` 成立（0 个例外）。
- `C(3p^e,p^e) ≡ C(3p,p) (mod p^6)` 对 p = 5,7,11 与 e = 2,3 成立（差值模 p^6 为 0）。
- 把 `C(3p^e,p^e) = 3 · R_1 R_2 ⋯ R_e`，其中
  `R_c = ∏_{1≤u≤p^c−1, p∤u} (1 + 2p^c/u)`，则 `R_1 = C(3p−1,p−1)`，
  且数值上对 p = 5,7,11,13、c = 2,3,4 有 `R_c ≡ 1 (mod p^8)`（至少 `mod p^6`；
  c=2 时 `v_p(R_2−1)=6`）。这解释了 `C(3p^e,p^e) ≡ C(3p,p) (mod p^6)`（e ≥ 2）的经验事实。

### 4.2 理论路线（需形式化的关键引理）

1. **Jacobsthal/Ljunggren 型同余**：p ≥ 5 素数，
   `C(pA, pB) ≡ C(A,B) (mod p^{3 + v_p(AB(A−B))})`
   （取 A = 3p^{e−1}, B = p^{e−1} 得 `C(3p^e,p^e) ≡ C(3p^{e−1},p^{e−1}) (mod p^{3e})`；
   反复使用并配合 p=5,7 等小 e 的检查可得 `C(3p^e,p^e) ≡ C(3p,p) (mod p^6)` 对 e ≥ 2）。
   Mathlib 中**没有** Jacobsthal/Wolstenholme/Babbage 相关定理（已全局 grep 确认）；
   完整形式化该同余（用乘积展开 + 调和和估值）估计需数百行，超出本轮时间。
2. **基例非退化**：`v_p(C(3p,p) − 3) = 3`，即 `C(3p−1,p−1) = 1 + p^3·unit`。
   `C(3p−1,p−1) ≡ 1 (mod p^3)` 是 Wolstenholme 型结论（p ≥ 5）；
   但“恰好 v_p = 3”涉及 `B_{p−3}` 型系数，一般证明可能遇到 Wolstenholme 素数型例外
   （数值到 p < 2000 未发现例外；若出现 v_p ≥ 4 的例外，对 e=2 仍需单独论证 p^6 ∤）。
3. 一旦有 (1)(2)：`C(3p^e,p^e) − 3 = (C(3p,p) − 3) + p^6·t`，当 `v_p(C(3p,p)−3)=3`
   时有 `v_p(C(3p^e,p^e)−3) = 3 < 3e`（e ≥ 2），故 `p^{3e} ∤ …`。

### 4.3 本轮未做/未完成

- 一般 Jacobsthal 同余**未**在 Lean 中证明；
- `v_p(C(3p,p)−3)=3` 对一般素数 p **未**在 Lean 中证明；
- `PrimePower.lean` 只覆盖 p=5,e=2（kernel）；p=7,e=2、p=5,e=3、p=11,e=2 仅 `native_decide` 证据；
- 未触及奇数合数分支（节点 `_3`）与一般偶数分支。

## 5. 建议下一步

1. 把 `PowTwo.lean` 的 `not_modEq_choose_three_of_pow_two` 作为 `_2` 的可复用子引理接入（覆盖 n = 2^a）。
2. 若要推进 p^e 一般情形：
   - 先形式化“乘积分解” `C(3p^e,p^e) = 3 ∏_{c=1}^{e} R_c`（或直接 Jacobsthal 的 p-adic 乘积展开）；
   - 再证 `R_c ≡ 1 (mod p^6)`（c ≥ 2）与 `C(3p,p) ≡ 3 (mod p^3)`；
   - 基例 `p^4 ∤ C(3p,p)−3` 可先用 `decide` 处理小素数列（5,7,11,…），一般 p 需 Wolstenholme 型论证。
3. 具体小情形可直接用 `PrimePower.lean` 模式：kernel `decide` 对 p=5,e=2 已验证；更大数需 `native_decide`（若 ProofMesh 接受 `Lean.trustCompiler` 才可提交）。

## 6. 文件清单

```
D:\数学\.pm\lead\work_2c7\sub\lean-pp\
  PowTwo.lean             # 主交付：n = 2^a 分支完整证明（kernel 安全，RC=0）
  PrimePower.lean         # p=5,e=2 kernel decide（RC=0）
  PrimePowerNative.lean   # 附加小情形 native_decide（RC=0，含 trustCompiler）
  REPORT.md               # 本报告
  compile.log             # PowTwo.lean 编译输出（RC=0，axioms 检查）
  compile_primepower.log  # PrimePower.lean 编译输出
  compile_native.log      # PrimePowerNative.lean 编译输出
  DecideTest*.lean        # 试验文件（decide 耗时/深度测试，非交付）
```
