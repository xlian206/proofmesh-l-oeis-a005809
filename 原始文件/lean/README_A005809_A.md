# A005809 素数情形的 Lean 复核

[独立模块](A005809_A.lean) 对应[报告 §3.2–3.3](../sub2_reports/th-wolstenholme_REPORT.md)。主猜想仍开放。

设 p 为素数，D = C(3p,p) − 3，W = C(2p−1,p−1) − 1，H 为前 p−1 项调和数，b 为根命名空间中的 `bernoulli (p-3)`。除 `a005809_A` 外，以下声明均在 `A005809` 命名空间内。

| 声明 | 条件 | 结论 |
| --- | --- | --- |
| `a005809_A` | p ≥ 5 | b 的分母在 `ZMod (p^4)` 中可逆，D ≡ −6p³b (mod p⁴) |
| `choose_three_iff` | p ≥ 5 | p⁴ ∣ D ↔ p ∣ num(b) |
| `wolstenholme_iff` | p ≥ 5 | p⁴ ∣ W ↔ p ∣ num(b) |
| `choose_three_iff_wolstenholme` | p ≥ 5 | p⁴ ∣ D ↔ p⁴ ∣ W |
| `harmonic_congruence` | p ≥ 7 | D ≡ 18pH (mod p⁵) |
| `valuation_eq` | p ≥ 7，vₚ(H) ≤ 3 | vₚ(D) = vₚ(H) + 1 |
| `fifth_iff` | p ≥ 7 | p⁵ ∣ D ↔ vₚ(H) ≥ 4 |

A(1) 用 `(b.num : ZMod (p^4)) * (b.den : ZMod (p^4))⁻¹` 表示 b。A(3) 对 D 使用 `multiplicity`，对 H 使用 `padicValRat`。定理 B 的形式化范围是上表中的调和数同余和整除判据。报告的模 p⁶ 展开和 β 公式仍待形式化。

## 复现

从包含此文件的干净检出根目录运行，需要 Bash、Git 和 Elan。模块只导入 `Mathlib.NumberTheory.Bernoulli`、`Mathlib.NumberTheory.Harmonic.Int` 和 `Mathlib.Tactic`。

```bash
set -eu
MODULE_DIR="$PWD/原始文件/lean"
CHECK_DIR=$(mktemp -d)
elan toolchain install leanprover/lean4:v4.36.0
git clone https://github.com/leanprover-community/mathlib4.git "$CHECK_DIR/mathlib"
cd "$CHECK_DIR/mathlib"
git checkout --detach fc4f59e577feb1a4956671bc04ac18aaaf8cd842
lake exe cache get
lake env lean --version
lake env lean -DwarningAsError=true --root="$MODULE_DIR" -o "$CHECK_DIR/A005809_A.olean" "$MODULE_DIR/A005809_A.lean"
export LEAN_PATH="$CHECK_DIR:$(lake env printenv LEAN_PATH)"
leanchecker -v A005809_A
```

Lean 4.36.0（`611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`）编译时的 `#print axioms` 输出如下。`leanchecker` 在已导入的环境中重放本模块的声明。

```text
'a005809_A' depends on axioms: [propext, Classical.choice, Quot.sound]
'A005809.choose_three_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'A005809.wolstenholme_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'A005809.choose_three_iff_wolstenholme' depends on axioms: [propext, Classical.choice, Quot.sound]
'A005809.harmonic_congruence' depends on axioms: [propext, Classical.choice, Quot.sound]
'A005809.valuation_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'A005809.fifth_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## 证明来源

数学命题和估值条件来自仓库报告。Codex 辅助编写有限乘积反射、三角区域求和、Faulhaber 公式与模约化等引理，以及 A(2)、A(3) 和定理 B 的调和数判据。TheoremOS 收到已证的辅助引理和用 `scaled_zero` 提升同余的提示后，整理了辅助引理，补全 `mixed_scale_eq` 并组合出 `a005809_A`。Codex 将证明合并为单文件并统一命名空间。上述 Lean 源码均有 AI 参与。
