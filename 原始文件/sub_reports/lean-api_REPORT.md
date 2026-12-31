# Lean 4.36 / Mathlib API 侦察报告（A005809）

环境：Lean 4.36.0，Mathlib rev `fc4f59e5`（项目 `/d/goldbach-env/lean-setup/proj`）。
编译命令：`bash /d/数学/.pm/lead/lean.sh <abs.lean> 300`。
产出文件：本目录 `test_api.lean`（全部通过，exit 0；约 28 s 编译/加载，其中主要是 import 加载），`probe.lean`（#check 探针）。

## 1. 直接可用的 Mathlib 引理（已实测 `#check` / 编译）

### 1.1 二项式系数与阶乘
| 全名 | 语句（简） |
|---|---|
| `Nat.choose_mul_factorial_mul_factorial` | `k ≤ n → n.choose k * k! * (n-k)! = n!` |
| `Nat.choose_eq_factorial_div_factorial` | `k ≤ n → n.choose k = n! / (k! * (n-k)!)` |
| `Nat.choose_mul_succ_eq` | `n.choose k * (n+1) = (n+1).choose k * (n+1-k)` |
| `Nat.choose_succ_right_eq` | `n.choose (k+1) * (k+1) = n.choose k * (n-k)` |
| `Nat.add_one_mul_choose_eq` | `(n+1) * n.choose k = (n+1).choose (k+1) * (k+1)` |
| `Nat.choose_symm` | `k ≤ n → n.choose (n-k) = n.choose k` |
| `Nat.choose_pos` | `k ≤ n → 0 < n.choose k` |
| `Nat.choose_one_right` | `n.choose 1 = n` |
| `Nat.mul_factorial_pred` | `n ≠ 0 → n * (n-1)! = n!` |

### 1.2 Lucas 定理（文件 `Mathlib/Data/Nat/Choose/Lucas.lean`，命名空间是 **`Choose`** 而非 `Nat.Choose`！）
全部需要 `[Fact p.Prime]`：
| 全名 | 语句（简） |
|---|---|
| `Choose.choose_mul_mul_modEq_choose_nat` | `(p*a).choose (p*b) ≡ a.choose b [MOD p]` |
| `Choose.choose_mul_mul_modEq_choose` | 同上，`[ZMOD p]`（`ℤ` 强制转换） |
| `Choose.choose_modEq_choose_mod_mul_choose_div_nat` | `n.choose k ≡ (n%p).choose (k%p) * (n/p).choose (k/p) [MOD p]` |
| `Choose.choose_modEq_prod_range_choose_nat` / 别名 `Choose.lucas_theorem_nat` | 完整 Lucas：`n < p^a, k < p^a` 时 `≡ ∏ i∈range a, ...` |
| `Choose.choose_modEq_prod_range_choose` / 别名 `Choose.lucas_theorem` | 同上 `[ZMOD p]` |
| `Choose.choose_modEq_choose_mul_prod_range_choose` | 截断版（多一项 `n/p^a choose k/p^a`） |

注意：`lucas_theorem_nat` 不在根命名空间，是 `Choose.lucas_theorem_nat`。

### 1.3 素性、Kummer、p-adic 赋值
| 全名 | 语句（简） |
|---|---|
| `Nat.factorization_choose` | `p.Prime → k ≤ n → log p n < b → (n.choose k).factorization p = #{i∈Ico 1 b : p^i ≤ k%p^i + (n-k)%p^i}` |
| `Nat.factorization_choose'` | `(n+k).choose k` 版本 |
| `Nat.factorization_choose_prime_pow` | `k ≤ p^n, k≠0 → ((p^n).choose k).factorization p = n - k.factorization p` |
| `Nat.factorization_factorial` | `p.Prime → log p n < b → n!.factorization p = ∑ i∈Ico 1 b, n / p^i` |
| `Nat.Prime.emultiplicity_choose` | 同 Kummer 的 `emultiplicity` 版（`Data.Nat.Multiplicity`） |
| `Nat.Prime.emultiplicity_factorial` | Legendre 定理 `emultiplicity` 版 |
| `Nat.Prime.dvd_factorial` | `p.Prime → (p ∣ n! ↔ p ≤ n)` |
| `Nat.Prime.dvd_choose_pow_iff` | `p.Prime → (p ∣ (p^n).choose k ↔ k≠0 ∧ k≠p^n)` |
| `Nat.Prime.pow_dvd_iff_le_factorization` | `p.Prime → n≠0 → (p^k ∣ n ↔ k ≤ n.factorization p)` |
| `Nat.factorization_le_iff_dvd` | `d≠0 → n≠0 → (d.factorization ≤ n.factorization ↔ d ∣ n)` |
| `Nat.factorization_mul` / `factorization_pow` | 乘法/幂的赋值可加/可乘 |
| `Nat.Prime.multiplicity_self` | `[Fact p.Prime] → multiplicity p p = 1` |
| `Nat.multiplicity_choose` / `Nat.multiplicity_factorial` | **注意**：在 `Mathlib.NumberTheory.Padics.PadicVal.Basic` 中实际根名为 `multiplicity_choose`、`multiplicity_factorial`（`[Fact p.Prime]`），不是 `Nat.multiplicity_*`；`Nat.multiplicity_choose` `#check` 报 Unknown。 |

**命名变更坑**：`padicValNat_*` 系列（`padicValNat_choose` 等）自 2026-10-28 起在源码中全部是 `@[deprecated] alias`，当前首选名是 `Nat.Prime.multiplicity_*`（`emultiplicity` 版在 `Data.Nat.Multiplicity`）或直接用 `Nat.factorization_*`。`padicValNat` 函数本身仍可用（`Mathlib/Data/Nat/PadicValNat.lean`）。

### 1.4 `Nat.Prime` 基本
`Nat.Prime.dvd_choose`（`a<p → b-a<p → p≤b → p ∣ b.choose a`）、`Nat.Prime.dvd_choose_add`、`Nat.Prime.dvd_choose_self`、`Nat.prime_two/three/five/seven/eleven`、`Nat.Prime.two_le/one_lt/ne_one/pos`、`Nat.Prime.dvd_mul`（在 `Prime.Defs`）、`Nat.Prime.eq_two_or_odd`、`Nat.Prime.odd_iff`（`Odd p ↔ 3 ≤ p`）、`Nat.Prime.dvd_iff_not_coprime`、`Nat.Prime.coprime_iff_not_dvd`、`Nat.minFac_prime` 等。
`Nat.Prime.dvd_choose` 在 `Mathlib/Data/Nat/Choose/Dvd.lean`，**不会**被 Lucas 自动带入，需显式 `import Mathlib.Data.Nat.Choose.Dvd`（本测试已 import）。

### 1.5 `Nat.ModEq`（`Mathlib/Data/Nat/ModEq.lean`，记法 `a ≡ b [MOD n]`）
- 等价：`Nat.modEq_zero_iff_dvd : a ≡ 0 [MOD n] ↔ n ∣ a`；`Nat.modEq_iff_dvd : a ≡ b [MOD n] ↔ (n:ℤ) ∣ b-a`；`Nat.modEq_iff_dvd' (h : a ≤ b)`。
- 运算：`Nat.ModEq.refl/symm/trans/comm`、`.add`、`.mul`、`.pow`、`.add_left/right`、`.mul_left/right`、`.sub`（需两边可减）、`.dvd'`（`n ∣ b-a`）、`Nat.ModEq.of_dvd`（模数缩放）、`.of_mul_left/right`、`.cancel_left/right_of_coprime`（gcd=1）、`Nat.modEq_and_modEq_iff_modEq_lcm`、`natCast_modEq_natCast`（进 `ℤ`）、`ZMod.natCast_eq_natCast_iff : (a : ZMod c) = (b : ZMod c) ↔ a ≡ b [MOD c]`。
- 注意 `Nat.ModEq` 是 `Prop` 的 `def`（`(a % n = b % n)`），`norm_num`/`decide` 对具体数字可用；`Nat.ModEq` 与 `ZMod` 之间用 `ZMod.natCast_eq_natCast_iff`。

### 1.6 奇偶与 `ZMod`
- `Even`/`Odd` 定义在 `Mathlib/Algebra/Ring/Parity.lean`（`Odd a := ∃ k, a = 2*k+1`）。
- `even_iff_two_dvd : Even a ↔ 2 ∣ a`；`odd_iff`；`not_even_iff_odd : ¬Even n ↔ Odd n`；`not_odd_iff_even`；`Even.add_odd`、`Odd.add_odd`、`Odd.mul`、`Odd.pow`、`Even.pow_of_ne_zero`、`Even.mul_left/right`、`even_two_mul` 等。
- `ZMod.natCast_eq_zero_iff`、`ZMod.natCast_eq_zero_iff_even : (n : ZMod 2) = 0 ↔ Even n`、`ZMod.natCast_eq_natCast_iff`。`ZMod p` 对 `p.Prime` 有 field 实例（`Fact p.Prime`）。
- 注：`norm_num` **不能**直接算 `Nat.choose 12 4 = 495`（未展开 `Nat.choose`）；`decide` 可以（实测 `C(30,10)`、`C(12,4)` 均通过），大 n 可用 `norm_num [Nat.choose_eq_factorial_div_factorial]` 或 `native_decide`。`omega` 对线性 `ℕ` 算术（如 `3*n - n = 2*n`）直接可用。

## 2. `test_api.lean` 中已编译通过的 helper（可直接复制到证明文件）

| 引理 | 内容 |
|---|---|
| `A005809.choose_three_mul_self_eq_three_mul` | `1 ≤ n → (3*n).choose n = 3 * (3*n-1).choose (n-1)` |
| `A005809.choose_three_mul_self_eq_factorial_div` | `(3*n).choose n = (3*n)! / (n! * (2*n)!)` |
| `A005809.choose_three_mul_self_mul_factorial` | `(3*n).choose n * n! * (2*n)! = (3*n)!` |
| `A005809.three_dvd_choose_three_mul_self` | `1 ≤ n → 3 ∣ (3*n).choose n` |
| `A005809.choose_three_mul_self_modEq_zero` | `1 ≤ n → (3*n).choose n ≡ 0 [MOD 3]` |
| `A005809.choose_three_mul_self_sub_three` | `1 ≤ n → (3*n).choose n - 3 = 3 * ((3*n-1).choose (n-1) - 1)` |
| `A005809.choose_three_mul_prime_modEq_three` | `p.Prime → (3*p).choose p ≡ 3 [MOD p]` |
| `A005809.choose_three_mul_prime_pow_modEq_three` | `p.Prime → (3*p^e).choose (p^e) ≡ 3 [MOD p]`（对所有 `e`，`p=2,3` 也成立） |
| `A005809.factorization_choose_three_mul_self` | `p.Prime → ((3*n).choose n).factorization p = #{i∈Ico 1 (log_p(3n)+1) : p^i ≤ n%p^i + (2n)%p^i}` |
| `A005809.prime_pow_dvd_iff_factorization_le` | `p.Prime → n≠0 → (p^k ∣ n ↔ k ≤ n.factorization p)` |
| `A005809.even_three_mul_iff` / `odd_three_mul_iff` | `Even (3*n) ↔ Even n`，`Odd (3*n) ↔ Odd n` |
| `ZMod` 桥示例 | `((3*p).choose p : ZMod p) = 3` |

小 `n` 自动化：`decide`（如 `C(12,4)=495`、`C(30,10)=30045015`）与 `omega` 均已验证。
（注：`test_api.lean` 已复编译确认无 warning、exit 0。）

## 3. 不可用 / 需自证的引理

1. **Jacobsthal / Babbage / Wolstenholme 高阶同余不在 Mathlib**：全局 grep `jacobsthal|wolstenholme|babbage` 无结果；`choose.*[MOD p^` 也没有。因此
   - `C(pa,pb) ≡ C(a,b) mod p^{3+v_p(ab(a-b))}`（`p≥5`）
   - `C(3p^e m,p^e m) ≡ C(3pm,pm) mod p^6`（`e≥2`）
   都必须自证（或只证所需弱形式）。
2. **没有 `C(3n,n)` 的 2-adic/3-adic 现成公式**，也没有 `3 ∣ C(3n,n)` 现成引理（已用阶乘恒等式自证，见 `test_api.lean`）。
3. **没有 `p^e` 缩放不变性** `v_p(C(3 p^e m, p^e m)) = v_p(C(3m,m))`（`p∤m` 或任意 `m`）的现成引理。这是继续攻 `_3`（奇合数）最值得补的形式化引理，证明路线有二：
   - **Kummer 进位集**（推荐，纯组合）：`Nat.factorization_choose` 给 `v_p(C(3n,n)) = #{i≥1 : p^i ≤ n%p^i + (2n)%p^i}`。对 `n=p^e m`，`i≤e` 时 `n%p^i=0` 条件恒假；`i=e+j` 时
     `(p^e m)%p^{e+j} = p^e (m%p^j)`（`Nat.mul_mod_mul_left` 类引理），条件等价于 `p^j ≤ m%p^j + (2m)%p^j`；再用 `log_p(3 p^e m)=e+log_p(3m)`（`Nat.log_mul_base` 归纳）与 `Finset.card_bij (i ↦ i-e)` 即得。
   - **Legendre 公式**（`Nat.factorization_factorial`）：`v_p((p^e c)!) = c(p^e-1)/(p-1) + v_p(c!)`，代入 `(3n)! - n! - (2n)!` 三项首项恰好抵消。
4. **`(3n-1 choose n-1)` 与 `C(3n,n)` 的 3-adic 关系**：`v_3(C(3n,n)-3)` 数据（n=3m, 3∤m 时 v3=1）没有现成引理，需要单独做。
5. `Nat.Prime.dvd_choose`（`Data/Nat/Choose/Dvd.lean`）需显式 import；`Mathlib.Data.Nat.Choose.Lucas` 不传递导入它。

## 4. 推荐形式化路线

1. **统一化简**（已就绪）：`C(3n,n) = 3 C(3n-1,n-1)`，故
   `n^3 | C(3n,n) - 3 ↔ n^3 | 3 (C(3n-1,n-1) - 1)`。
   - 若 `3 ∣ n`：`n^3 | 3 X` 时若 `n=3m`，需 `9 m^3 | X`；结合 `v3(C-3)=1`（n=3m,3∤m,m>1）可排除。对 `n=3^e m` 用 §3.3 的缩放引理归约。
   - 若 `3 ∤ n`：`n^3 | 3 X ↔ n^3 | X`，即 `n^3 | C(3n-1,n-1)-1`；用 Lucas/Kummer 处理各素因子。
2. **素数方向**（已 VERIFIED，可复用）：`C(3p,p) ≡ 3 mod p` 用 `Choose.choose_mul_mul_modEq_choose_nat`（已形式化），三阶 `mod p^3` 需自证 Jacobsthal 特例 `p≥5`（用阶乘展开 + `1/p` 的 p-adic 展开：`C(pm, pm/3)` 之类；或直接对 `(1+x)^{3p}` 系数做 `(1+x)^p = 1 + x^p + p·(...)` 展开）。
3. **偶数情形的攻击点**（数据：`v2(C-3)=2` 对 `n=2^e`；但 n=274 时 v2=3 足够，失败在 137）：
   - 先证 `C(3n,n)` 奇偶：`2 ∣ C(3n,n) ↔ n 的二进制有相邻 1`（Kummer `p=2` 进位集），故多数偶数 `C-3` 为奇数直接失败；
   - `C(3n,n)` 奇时 `C(3n,n) = 3 C(3n-1,n-1)`，`3n-1` 与 `n-1` 均奇；`C(3n,n) ≡ 7 or 3 (mod 8)`，v2(C-3) ≤ 3；因 `n` 偶时 `8 | n^3`，只有 `v2(n)=1` 且 `C≡3 mod 8`（如 n=274）能过 2-adic 关，之后需用奇素因子 `p | n` 配合 Jacobsthal `C(3n,n) ≡ C(3n/p,n/p) mod p^...` 击破——这正是 §3.3 缩放引理与 Jacobsthal 的用武之地。
4. 先形式化 §3.3 的 `factorization_choose_three_mul_prime_pow_mul`（Kummer 进位集 `card_bij`），再形式化 Jacobsthal 弱形式（`p≥5` 时 `C(3pm,pm) ≡ C(3m,m) mod p^3`，对 `m=1` 即 `C(3p,p) ≡ 3 mod p^3`），这两条是 `_2`/`_3` 的共同瓶颈。

## 5. 编译与环境备注
- 首次 `lake env lean` 可能因 Windows olean 映射报 `failed to read file`，`lean.sh` 自带 3 次重试；本次编译均一次成功。冷启动约 28 s（probe 12 s，首轮 test_api 28 s），热缓存复编译约 9 s，无 warning、exit 0。
- 最小 import 集合（实测 12 s 编译 probe）：`Mathlib.Data.Nat.Choose.Lucas`、`Mathlib.Data.Nat.Choose.Dvd`、`Mathlib.Data.Nat.Choose.Factorization`、`Mathlib.NumberTheory.Padics.PadicVal.Basic`、`Mathlib.Data.Nat.ModEq`、`Mathlib.Tactic`。完整 `import Mathlib` 未测试（会更慢）；`Mathlib.Tactic` 提供 `omega`/`decide`/`norm_num`。
- 本次未调用 ProofMesh。
