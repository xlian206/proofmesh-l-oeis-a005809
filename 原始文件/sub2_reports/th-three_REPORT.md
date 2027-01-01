# th-three 报告：\(3\mid n\) 情形——P3.lean 审计与纯 3 幂分支的 Lean 补全

日期：2027-01-01
目录：`D:\数学\.pm\lead\work_2c7\sub2\th-three\`
工具：Lean 4.36 + Mathlib v4.36.0（本地 `lean.sh`，未调用 ProofMesh，未修改任何外部文件/目录）

## 0. 结论摘要

1. **P3.lean 审计通过**：独立重新编译 `rc=0`、0 个 error；9 个引理/定理逐条核对无逻辑缺口。它严格证明：
   \[
   3\mid n,\ n\ne0,\ n\ne 3^e\ (\forall e)\quad\Longrightarrow\quad n^3\nmid \binom{3n}{n}-3 .
   \]
2. **纯 3 幂分支已完整解决并 Lean 形式化**（新增 `P3pow.lean`，编译通过）：
   - 对一切 \(e\ge1\)，令 \(A_e=\binom{3^{e+1}-1}{3^e-1}\)，则
     \[
     A_e\equiv 28\pmod{81}.
     \]
     因而 \(v_3(A_e-1)=3\)，进而对 \(n=3^e\) 有
     \[
     v_3\!\left(\binom{3n}{n}-3\right)=4\qquad(e\ge1).
     \]
   - 故 \(e\ge2\) 时 \(n=3^e\) 为合数且 \(v_3=4<6\le 3e\)，所以
     \[
     (3^e)^3\nmid \binom{3\cdot 3^e}{3^e}-3\qquad(e\ge2)
     \]
     （Lean 定理 `LeanP3Pow.pow_three_not_dvd`）。
   - \(e=1\) 即 \(n=3\) 时 \(\binom{9}{3}-3=81=3\cdot27\)，整除成立；\(n=3\) 是奇素数，与主猜想一致。
3. **合并定理**（`Full.lean` 编译通过，`LeanP3Full.div_iff_eq_three`）：
   \[
   1<n,\ 3\mid n\quad\Longrightarrow\quad n^3\mid \binom{3n}{n}-3\ \Longleftrightarrow\ n=3.
   \]
   即：**一切被 3 整除的合数均被严格排除**；\(3\mid n\) 情形在主猜想下完全解决。
4. 数值验证（脚本 `verify_pow3.py`，精确整数/模 \(3^{12}\) 运算）与所有 Lean 结论一致：\(e=1,\dots,6\) 精确算出 \(v_3=4\)，\(e=1,\dots,10\) 验证 \(A_e\equiv28\pmod{81}\)，且 \(3\le n\le300,\ 3\mid n\) 中满足 \(n^3\mid\binom{3n}{n}-3\) 的只有 \(n=3\)。
5. 主猜想本身仍开放；剩余合数候选必须满足 \(3\nmid n\)（见 §8）。本报告不声称解决 \(3\nmid n\) 的情形。

---

## 1. 目标命题

主猜想（Detlefs 2013，OEIS A005809 / TheoremDB P11704）：
\[
\forall\, n>1:\qquad n^3\mid\binom{3n}{n}-3\iff n\text{ 是奇素数}.
\]

本子任务负责 \(3\mid n\) 的全部情形。写
\[
n=3^a m,\qquad a\ge1,\quad 3\nmid m .
\]
则分两支：

- **(A) 非纯幂支**：\(m>1\)（从而 \(n\) 为合数且不是 3 的幂）。需证 \(n^3\nmid\binom{3n}{n}-3\)。已有 `P3.lean` 声称已证，本报告审计之。
- **(B) 纯 3 幂支**：\(m=1\)，即 \(n=3^a\)。其中 \(a=1\)（\(n=3\) 为奇素数）应满足整除；\(a\ge2\)（合数）需证不满足。原 `lean-p3/REPORT.md` 明确标注此支未形式化；本报告补全。

被审计文件：`D:\数学\.pm\lead\work_2c7\sub\lean-p3\P3.lean`（257 行，只读，未改动）。
交付目录：仅写 `D:\数学\.pm\lead\work_2c7\sub2\th-three\`。

---

## 2. 结果一览（严格区分证明层级）

| 编号 | 陈述 | 状态 | 位置 |
|---|---|---|---|
| R1 | \(3\mid n,\ n\ne0,\ \neg\exists e,\ n=3^e\Rightarrow n^3\nmid\binom{3n}{n}-3\) | **已证（Lean 内核检查，原有）** | `P3.lean:198`，定理 `LeanP3.three_dvd_not_pow_three_not_dvd`；本报告独立重编译通过 |
| R2 | \(\forall e\ge1,\ \binom{3^{e+1}-1}{3^e-1}\equiv28\pmod{81}\) | **已证（Lean，新增）** | `P3pow.lean:284`，`LeanP3Pow.choose_modEq_28` |
| R3 | \(\forall e\ge1,\ v_3\!\left(\binom{3\cdot3^e}{3^e}-3\right)=4\) | **已证（Lean 推导 + 数学推论；Lean 文件中以推论 R2 的模 81 形式体现）** | 见 §4.2、§5；核心即 R2 |
| R4 | \(\forall e\ge2,\ (3^e)^3\nmid\binom{3\cdot3^e}{3^e}-3\) | **已证（Lean，新增）** | `P3pow.lean:309`，`LeanP3Pow.pow_three_not_dvd` |
| R5 | \(1<n,\ 3\mid n\Rightarrow\bigl(n^3\mid\binom{3n}{n}-3\iff n=3\bigr)\) | **已证（Lean，新增合并定理）** | `Full.lean:613`，`LeanP3Full.div_iff_eq_three` |
| R6 | \(3\le n\le300,\ 3\mid n\) 时仅 \(n=3\) 命中；\(A_e\equiv28\pmod{81}\)（\(e\le10\)）；\(v_3=4\)（\(e\le6\) 精确） | **有限数值验证** | `verify_pow3.py`，输出 `verify_output.txt` |
| R7 | \(A_e\bmod3^{12}\) 自 \(e\ge3\) 稳定为 \(164782\)；\(P_k\equiv1\pmod{3^{12}}\)（\(4\le k\le10\)） | **数值观察（未证明，证明不需要）** | §7 |
| R8 | 主猜想（全部 \(n>1\)） | **猜想，仍开放**；本工作关闭其中 \(3\mid n\) 的合数支 | — |

> 严格性说明：R2、R4、R5 由 Lean 4.36 内核类型检查；`#print axioms` 显示仅依赖 `[propext, Classical.choice, Quot.sound]`（见 `axioms.log`），无 `sorry`、无 `native_decide`、无自定义公理。R1 为原有 Lean 证明，本报告独立重编译并对证明文本做逐条审计（§3）。

---

## 3. P3.lean 审计

### 3.1 编译复核

在**不修改**原文件的前提下执行：

```bash
bash /d/数学/.pm/lead/lean.sh "D:/数学/.pm/lead/work_2c7/sub/lean-p3/P3.lean" 300
```

结果：`rc=0`，0 个 error；日志 `p3_audit.log` 仅含 1 条 `ring → ring_nf` 建议信息（来自 `choose_iterate_mod3` 中的 `ring`，非 error，与 `sub/lean-p3/out.log` 一致）。这独立复现了原 `REPORT.md` 的编译声明。

### 3.2 逐条审计（行号对应原 `P3.lean`）

| 行 | 名称 | 审计意见 |
|---|---|---|
| 8 | `choose_three_mul` | `Nat.choose_mul_right` 取 \(m=3\)：\(\binom{3n}{n}=3\binom{3n-1}{n-1}\)（\(n\ne0\)）。正确，无截断问题（\(n\ge1\) 时 \(3n-1\ge n-1\)）。 |
| 14 | `choose_step_two_two_mod3` | 调用 Mathlib Lucas 递归 `Choose.choose_modEq_choose_mod_mul_choose_div_nat`；当 \(N\equiv K\equiv2\pmod3\) 时，\(\binom{N\%3}{K\%3}=\binom22=1\)，故 \(\binom NK\equiv\binom{\lfloor N/3\rfloor}{\lfloor K/3\rfloor}\pmod3\)。正确。 |
| 23 | `choose_iterate_mod3` | 对 \(k\ge1\) 归纳：每步 \(N=3^km-1,\ K=3^{k-1}m-1\) 均为 \(\equiv2\pmod3\)，且 \(N/3=3^{k-1}m-1,\ K/3=3^{k-2}m-1\)（\(k\ge2\)），归纳给出 \(\binom{3^km-1}{3^{k-1}m-1}\equiv\binom{3m-1}{m-1}\pmod3\)。边界 \(k=1\) 自反，\(k=0\) 由 `omega` 排除。除法等式由 `omega` 验证。正确。 |
| 65 | `choose_reduce_pow_mul_mod3` | \(n=3^em\)（\(e\ge1,m\ge1\)）：\(\binom{3n-1}{n-1}=\binom{3^{e+1}m-1}{3^em-1}\equiv\binom{3m-1}{m-1}\pmod3\)。是上一条 \(k=e+1\) 的直接特例。正确。 |
| 75 | `choose_mod3_of_mod1` | \(m=3q+1,\ m>1\Rightarrow q\ge1\)。\(\binom{3m-1}{m-1}=\binom{9q+2}{3q}\equiv\binom20\binom{3q}{q}=\binom{3q}{q}=3\binom{3q-1}{q-1}\equiv0\pmod3\)。正确。 |
| 97 | `choose_three_mul_add_one_mod3` | 对 \(g(q)=\binom{3q+1}{q}\) 强归纳证 \(g(q)\equiv0\) 或 \(1\pmod3\)：\(q=3r\Rightarrow g\equiv\binom{3r}{r}\equiv0\)；\(q=3r+1\Rightarrow g(q)\equiv\binom{3r+1}{r}=g(r)\)；\(q=3r+2\Rightarrow g\equiv\binom12\binom{3r+2}{r}=0\)。底 \(q=0\) 为 1。递归变量 \(r<q\) 正确。正确。 |
| 156 | `choose_mod3_of_mod2` | \(m=3q+2\)：\(\binom{3m-1}{m-1}=\binom{9q+5}{3q+1}\equiv\binom21\binom{3q+1}{q}=2g(q)\pmod3\)，由 \(g(q)\in\{0,1\}\) 得 \(0\) 或 \(2\)。正确。 |
| 183 | `choose_three_mul_sub_one_mod3_ne_one` | \(m>1,\ 3\nmid m\Rightarrow m\equiv1\) 或 \(2\pmod3\)，上两条分别给 \(\equiv0\) 或 \(\in\{0,2\}\)，故 \(\ne1\)。正确。 |
| 198 | `three_dvd_not_pow_three_not_dvd` | 主定理。\(n=3^em\)（分解来自 `Nat.exists_eq_pow_mul_and_not_dvd`），\(3\mid n\Rightarrow e\ge1\)；\(m=1\) 与 `hpow` 矛盾，故 \(m>1\)。由 `choose_reduce_pow_mul_mod3` 与 `choose_three_mul_sub_one_mod3_ne_one` 得 \(a_n:=\binom{3n-1}{n-1}\equiv a_m\not\equiv1\pmod3\)。若 \(n^3\mid\binom{3n}{n}-3=3(a_n-1)\)，因 \(3\mid n\Rightarrow9\mid n^3\)，得 \(9\mid3(a_n-1)\)，消去 3 得 \(3\mid a_n-1\)，即 \(a_n\equiv1\pmod3\)，矛盾。其中用到 \(a_n\ge1\)（由 `Nat.choose_pos` 证）以保证自然数减法 \(3(a_n-1)\) 不截断。**逻辑完整，无缺口。** |

### 3.3 审计结论

- 未发现 P3.lean 有任何逻辑错误、未证假设、隐藏截断或越界问题；其唯一"未覆盖"的是 `hpow` 排除的 \(n=3^e\)（纯 3 幂）分支。
- 原 `lean-p3/REPORT.md` §4 所给"可行证明草稿"（\(A_e\equiv28\pmod{81}\)）数学上正确；本工作已把它严格形式化并补上全部组装（见 §4、§5）。

---

## 4. 纯 3 幂分支：数学证明

### 4.1 核心同余 \(A_e\equiv28\pmod{81}\)

设 \(e\ge1\)，令 \(M=3^{e+1}\)，定义
\[
A_e:=\binom{3^{e+1}-1}{3^e-1}=\binom{M-1}{2\cdot3^e}\in\mathbb Z
\]
（对称性：\(M-1-(3^e-1)=2\cdot3^e\)）。对 \(0\le k\le M-1\) 有下降阶乘恒等式
\[
\binom{M-1}{k}=\prod_{i=1}^{k}\frac{M-i}{i}\in\mathbb Q.
\]
取 \(k=2\cdot3^e=2M/3\)，注意 \(M-i>0\)（\(i\le2\cdot3^e<3^{e+1}=M\)），于是
\[
A_e=\prod_{i=1}^{2\cdot3^e}\frac{M-i}{i}=\prod_{i=1}^{2\cdot3^e}\frac{3^{e+1}-i}{i}.
\]
对每个 \(i\in[1,2\cdot3^e]\) 唯一写 \(i=3^j u\)，其中 \(j\ge0,\ 3\nmid u\)。因 \(i\le2\cdot3^e\)，有 \(0\le j\le e\)；令 \(k=e-j\)，则 \(u\le2\cdot3^k\)。又 \(3^{e+1}-i=3^j(3^{k+1}-u)\)，故约去 \(3^j\) 后
\[
A_e=\prod_{k=0}^{e}P_k,\qquad
P_k:=\prod_{\substack{1\le u\le 2\cdot3^k\\ 3\nmid u}}\frac{3^{k+1}-u}{u}.
\]
记 \(U_k=\{u\in\mathbb N:1\le u\le2\cdot3^k,\ 3\nmid u\}\)，\(N_k=\prod_{u\in U_k}(3^{k+1}-u)\)，\(D_k=\prod_{u\in U_k}u\)，则 \(P_k=N_k/D_k\) 且 \(3\nmid D_k\)。

逐项计算：

- \(k=0\)：\(U_0=\{1,2\}\)，\(P_0=\frac{3-1}{1}\cdot\frac{3-2}{2}=1\)。
- \(k=1\)：\(U_1=\{1,2,4,5\}\)，
  \[
  P_1=\frac{8}{1}\cdot\frac{7}{2}\cdot\frac{5}{4}\cdot\frac{4}{5}=28 .
  \]
- \(k=2\)：\(U_2=\{1,2,4,5,7,8,10,11,13,14,16,17\}\)（12 个元素）。对每个 \(u\in U_2\)，
  \(\frac{27-u}{u}=\frac{27}{u}-1\)。模 \(81\) 展开乘积（含 \(\ge2\) 个 \(27\) 的项含因子 \(27^2=729\equiv0\pmod{81}\)）：
  \[
  P_2\equiv(-1)^{12}-27\sum_{u\in U_2}u^{-1}\pmod{81}.
  \]
  这里 \(u\) 与 \(3\) 互素，\(u^{-1}\) 为模 \(3\) 逆元；\(u^{-1}\equiv u\pmod3\)。\(U_2\) 中模 3 余 1 与余 2 的数各 6 个，故
  \(\sum_{u\in U_2}u^{-1}\equiv 6\cdot1+6\cdot2=18\equiv0\pmod3\)，从而 \(27\sum u^{-1}\equiv0\pmod{81}\)，得
  \[
  P_2\equiv1\pmod{81}.
  \]
  （严格整数表述：\(N_2\equiv D_2\pmod{81}\)，因为 \(D_2\) 与 3 互素。）
- \(k\ge3\)：\(81=3^4\mid3^{k+1}\)，故对每个 \(u\in U_k\) 有 \(3^{k+1}-u\equiv-u\pmod{81}\)。又
  \[
  |U_k|=2\cdot3^k-2\cdot3^{k-1}=4\cdot3^{k-1}
  \]
  为偶数，于是
  \[
  N_k\equiv\prod_{u\in U_k}(-u)=(-1)^{|U_k|}D_k\equiv D_k\pmod{81},
  \]
  即 \(P_k\equiv1\pmod{81}\)（整数意义 \(N_k\equiv D_k\pmod{81}\)）。

综上，对一切 \(e\ge1\)，
\[
A_e=\prod_{k=0}^{e}P_k\equiv 1\cdot28\cdot\prod_{k=2}^{e}1=28\pmod{81}.
\]
这就是 R2。注意：
- 证明只用到 \(P_2\) 的显式有限计算与 \(k\ge3\) 的平凡估计，不需要任何未证定理；
- 从 \(e=1\) 起成立（\(e=0\) 时 \(A_0=\binom20=1\not\equiv28\)，但纯幂分支只需 \(e\ge1\)）。

### 4.2 推论：\(v_3=4\) 与纯幂分支的完整判定

设 \(n=3^e\)（\(e\ge1\)），\(A=\binom{3n-1}{n-1}=A_e\)。由 \(A\equiv28\pmod{81}\) 得
\[
A-1\equiv27\pmod{81}\quad\Longrightarrow\quad 27\mid A-1,\ \ 81\nmid A-1,
\]
即 \(v_3(A-1)=3\)。再由恒等式
\[
\binom{3n}{n}=3\binom{3n-1}{n-1}=3A
\]
得
\[
\binom{3n}{n}-3=3(A-1),\qquad v_3\!\left(\binom{3n}{n}-3\right)=3+1=4.
\]
因此：

- \(e=1\)：\(n=3\)，\(n^3=27\)，\(\binom93-3=81=3\cdot27\)，整除成立，\(v_3=4\)；
- \(e\ge2\)：\(n^3=3^{3e}\)，而 \(3e\ge6>4=v_3\)，所以
  \[
  n^3\nmid\binom{3n}{n}-3 .
  \]

（实际上对一切 \(e\ge1\) 都有 \(v_3=4\)，故整除当且仅当 \(3e\le4\)，即仅 \(e=1\)。）

---

## 5. Lean 形式化细节（`P3pow.lean`，349 行）

文件只 `import Mathlib`，命名空间 `LeanP3Pow`。核心设计：**避免 `Padic`/有理数同余谓词**，用"整数交叉相乘 + 模 81 消去互素分母"实现 3-adic 论证。

### 5.1 对象与乘积恒等式

| 行 | 声明 | 内容 |
|---|---|---|
| 8–15 | `U`,`Np`,`Dp`,`B` | \(U_e=\{1\le u\le2\cdot3^e:3\nmid u\}\)；\(N_e=\prod_{u\in U_e}(3^{e+1}-u)\)，\(D_e=\prod_{u\in U_e}u\)；\(B_e=\prod_{i=1}^{2\cdot3^e}\frac{3^{e+1}-i}{i}\in\mathbb Q\) |
| 17 | `choose_sub_one_eq_prod` | \(\binom{N-1}{k}=\prod_{i=1}^k\frac{N-i}{i}\in\mathbb Q\)（\(k\le N-1\)），对 \(k\) 归纳，用 `Nat.choose_succ_right_eq` |
| 41 | `choose_eq_B` | \(\binom{3^{e+1}-1}{3^e-1}=B_e\in\mathbb Q\)，用 `Nat.choose_symm` 与上条 |
| 56 | `B_zero` | \(B_0=1\)（显式展开两项） |
| 65 | `P_eq` | \(\prod_{u\in U_e}\frac{3^{e+1}-u}{u}=\frac{N_e}{D_e}\)，用 `Finset.prod_div_distrib` 与 `Nat.cast_prod` |
| 71 | `B_succ` | **关键递归**：\(B_{e+1}=B_e\cdot\frac{N_{e+1}}{D_{e+1}}\)。证明把 \([1,2\cdot3^{e+1}]\) 按 \(3\mid i\) 拆分：非倍数部分恰为 \(P_{e+1}\)；倍数部分令 \(i=3u\) 后项变为 \(\frac{3^{e+1}-u}{u}\)，用 `Finset.prod_bij`（映射 \(i\mapsto i/3\)）重排为 \(B_e\) |
| 243 | `B_eq_prod_ratio` | \(B_e=\prod_{k=0}^e\frac{N_k}{D_k}\)，由 `B_succ` 归纳 |

### 5.2 模 81 同余 \(N_k\equiv D_k\)（\(k\ge2\)）

| 行 | 声明 | 内容 |
|---|---|---|
| 133 | `card_U` | \((U_k).\text{card}=4\cdot3^{k-1}\)（\(k\ge1\)）：用 `Finset.card_filter_add_card_filter_not` 与倍数集 \(\{3u:1\le u\le2\cdot3^{k-1}\}\) 的 `Finset.card_image_of_injOn` 计数 |
| 167 | `even_card_U` | \(2\mid|U_k|\)（\(k\ge1\)） |
| 173–177 | `Np_zero` 等 | \(N_0=D_0=2,\ N_1=1120,\ D_1=40,\ N_2\equiv D_2\pmod{81}\)；均由 `decide` 经内核归约验证（非 `native_decide`） |
| 187 | `Np_modEq_Dp_ge3` | \(k\ge3\Rightarrow N_k\equiv D_k\pmod{81}\)。在 `ZMod 81` 中：\(3^{k+1}=0\)（因 \(81=3^4\mid3^{k+1}\)），故每因子 \(3^{k+1}-u=-u\)；`Finset.prod_neg` 给出 \((-1)^{|U_k|}\prod u\)，由 `Even.neg_one_pow` 与偶基数得 \(=D_k\)；再用 `ZMod.natCast_eq_natCast_iff` 转回 `Nat.ModEq` |
| 209 | `Np_modEq_Dp` | \(k\ge2\Rightarrow N_k\equiv D_k\pmod{81}\)（\(k=2\) 用 `Np_two_modEq`） |

### 5.3 分母互素与组装

| 行 | 声明 | 内容 |
|---|---|---|
| 217 | `not_three_dvd_finset_prod` | 3 为素数：若每个因子不被 3 整除则乘积不被 3 整除（`Finset.induction_on` + `Nat.prime_three.dvd_mul`） |
| 229, 235 | `not_three_dvd_Dp`, `not_three_dvd_prod_Dp_range` | \(3\nmid D_k\)，\(3\nmid\prod_{k\le e}D_k\) |
| 252 | `prod_Np_modEq` | 对 \(e\ge1\)：\(\prod_{k=0}^eN_k\equiv28\prod_{k=0}^eD_k\pmod{81}\)。由 `Nat.le_induction` 从 \(e=1\) 起归纳；步进乘 \(N_{e+1}\equiv D_{e+1}\)（\(e+1\ge2\)） |
| 263 | `choose_mul_prod_Dp_eq` | **整数恒等式**：\(\binom{3^{e+1}-1}{3^e-1}\cdot\prod_{k=0}^eD_k=\prod_{k=0}^eN_k\)。由 `choose_eq_B`、`B_eq_prod_ratio` 在 \(\mathbb Q\) 中约分后 `exact_mod_cast` 得整数等式 |
| 284 | `choose_modEq_28` | 设 \(A=\binom{3^{e+1}-1}{3^e-1}\)，由整数恒等式与 `prod_Np_modEq` 得 \(A\cdot D\equiv28D\pmod{81}\)（\(D=\prod D_k\)）；因 \(3\nmid D\) 故 \(\gcd(81,D)=1\)（`Nat.prime_three.coprime_iff_not_dvd`、`Nat.coprime_pow_left_iff`），用 `Nat.ModEq.cancel_left_div_gcd` 消去 \(D\) 得 \(A\equiv28\pmod{81}\) |
| 309 | `pow_three_not_dvd` | **主定理 R4**：\(e\ge2\Rightarrow\neg(3^e)^3\mid\binom{3\cdot3^e}{3^e}-3\)。取 \(A=\binom{3^{e+1}-1}{3^e-1}\)，用 `choose_modEq_28` 得 \(A\%81=28\)，从而 \(81\nmid A-1\) 而 \(3^4\mid A-1\)。若 \(h:(3^e)^3\mid\binom{3\cdot3^e}{3^e}-3\)，由 \(\binom{3\cdot3^e}{3^e}=3A\) 得 \((3^e)^3\mid3(A-1)\)；又 \(e\ge2\Rightarrow3^5\mid3^{3e}=(3^e)^3\)，故 \(3^5\mid3(A-1)\)，消去 3 得 \(3^4\mid A-1\)，即 \(81\mid A-1\)；于是 \(A\equiv1\pmod{81}\) 与 \(A\equiv28\pmod{81}\) 矛盾（`A % 81` 同时为 1 与 28，`omega` 收尾）。 |

### 5.4 公理与编译

- `P3pow.lean`：`rc=0`，0 error（`compile.log` 为空）。
- `#print axioms`（`CheckAxioms.lean` 追加打印，输出 `axioms.log`）：
  `choose_modEq_28`、`pow_three_not_dvd` 与合并定理均只依赖 `[propext, Classical.choice, Quot.sound]`。
- 全文无 `sorry`/`admit`/`native_decide`/自定义 `axiom`。

---

## 6. 合并定理：\(3\mid n\) 情形的完整刻画

`Full.lean`（660 行）由三部分拼接：
1. 第 1–257 行：原 `P3.lean` 的**逐字副本**（命名空间 `LeanP3`；原文件未改动）；
2. 第 258–605 行：本报告 `P3pow.lean` 去掉重复 `import` 行后的内容（命名空间 `LeanP3Pow`）；
3. 第 606–660 行：桥接文件 `bridge.lean`，命名空间 `LeanP3Full`。

桥接主定理（`Full.lean:613`）：

```lean
theorem div_iff_eq_three (n : ℕ) (hn1 : 1 < n) (hn3 : 3 ∣ n) :
    n ^ 3 ∣ Nat.choose (3 * n) n - 3 ↔ n = 3
```

证明结构：
- **(⇒)** 反设 \(n\ne3\)。写 \(n=3^em,\ 3\nmid m\)（`Nat.exists_eq_pow_mul_and_not_dvd`），由 \(3\mid n\) 与 \(3\nmid m\) 得 \(e\ge1\)。
  - \(m>1\)：先证 \(n\) 非 3 的幂（若 \(n=3^k\)，则 \(3^e\mid3^k\Rightarrow e\le k\)，写 \(k=e+(k-e)\)，由 \(3^e\cdot3^{k-e}=3^e m\) 消去 \(3^e\) 得 \(m=3^{k-e}\)；\(k-e=0\) 与 \(m>1\) 矛盾，\(k-e>0\) 给出 \(3\mid m\) 矛盾），再调用 `three_dvd_not_pow_three_not_dvd`，与整除假设矛盾。
  - \(m=1\)：\(n=3^e\)；\(e=0\) 与 \(1<n\) 矛盾，\(e=1\) 得 \(n=3\) 与 \(n\ne3\) 矛盾，\(e\ge2\) 时调用 `pow_three_not_dvd` 矛盾。
- **(⇐)** \(n=3\)：`decide` 验证 \(3^3=27\mid\binom93-3=81\)。

编译：`rc=0`，0 error（`full_compile.log` 只含 P3.lean 原有的 `ring → ring_nf` 建议信息）。`#print axioms LeanP3Full.div_iff_eq_three` 仅 `[propext, Classical.choice, Quot.sound]`。

**备注（边界卫生）**：假设 \(1<n\) 不可省——\(n=0\) 时 \(0^3=0\mid\binom00-3=0\) 在自然数减法下平凡成立，而 \(n=0\) 不是素数；\(n=1\) 时 \(1\mid0\) 也成立，但 \(3\nmid1\) 不在本定理假设内。主猜想本身要求 \(n>1\)，故无影响。

---

## 7. 数值验证（有限证据，不替代证明）

脚本 `verify_pow3.py`（Python 3.11，精确大整数 `math.comb` 与模 \(3^{12}\) 分组乘积），输出保存于 `verify_output.txt`。

### 7.1 精确计算（\(e=1,\dots,6\)）

| \(e\) | \(n=3^e\) | \(A_e\bmod81\) | \(v_3(A_e-1)\) | \(v_3(\binom{3n}{n}-3)\) | 是否满足 \(n^3\mid\binom{3n}{n}-3\) |
|---|---|---|---|---|---|
| 1 | 3 | 28 | 3 | 4 | 是（\(27\mid81\)，\(n=3\) 素数） |
| 2 | 9 | 28 | 3 | 4 | 否（\(3^6=729\nmid\)，实际 \(v_3=4\)） |
| 3 | 27 | 28 | 3 | 4 | 否 |
| 4 | 81 | 28 | 3 | 4 | 否 |
| 5 | 243 | 28 | 3 | 4 | 否 |
| 6 | 729 | 28 | 3 | 4 | 否 |

其中 \(A_1=28\)，\(A_2=\binom{26}{8}=1562275\)（\(1562275\bmod81=28\)），\(A_e\) 均由等式 \(\binom{3n}{n}=3A_e\) 交叉核对（脚本断言）。

### 7.2 分组乘积模 \(3^{12}\)（\(k=0,\dots,10\)）

| \(k\) | \(|U_k|\) | \(P_k\bmod3^{12}\) | \(P_k\bmod81\) |
|---|---|---|---|
| 0 | 2 | 1 | 1 |
| 1 | 4 | 28 | 28 |
| 2 | 12 | 302536 | 1 |
| 3 | 36 | 196831 | 1 |
| 4 | 108 | 1 | 1 |
| 5–10 | \(324,\dots,78732\) | 1 | 1 |

由此 \(A_e\bmod3^{12}\)（\(e=1,\dots,10\)）：\(e=1:28\)；\(e=2:499393\)；\(e\ge3:164782\)；全部 \(\equiv28\pmod{81}\)。并得到 \(A_e\bmod3^9=7318\)（\(e\ge2\)），与 `lean-p3/REPORT.md` 的数值记录一致。

> **仅数值观察（R7，未证明，证明不需要）**：\(P_k\equiv1\pmod{3^{12}}\) 对 \(4\le k\le10\)，故 \(A_e\bmod3^{12}\) 在 \(3\le e\le10\) 稳定为 \(164782\)。是否对一切 \(k\ge4\) 成立未在本工作中证明。

### 7.3 \(3\mid n\) 范围扫描

对 \(3\le n\le300\) 且 \(3\mid n\) 的所有 \(n\)（共 100 个），精确计算 \(\binom{3n}{n}\bmod n^3\)，满足 \(n^3\mid\binom{3n}{n}-3\) 的恰为 \(n=3\)（输出 `hits: [3]`）。与 R5 一致。

---

## 8. 与已知结果的关系及剩余缺口

### 8.1 在整体猜想中的位置

- 素数方向 \(p\)：已知定理（\(p\ge5\) 的 Wolstenholme/Meštrović 型 \(\binom{np}{p}\equiv n\pmod{p^3}\)；\(p=3\) 直接计算 \(\binom93-3=81\)），不在本工作范围。
- \(n=2^a\)：子任务已 Lean 证明 \(\binom{3\cdot2^a}{2^a}\equiv7\pmod8\)，故 \(v_2=2<3a\)，全部排除。
- \(n=3^em,\ m>1,\ 3\nmid m\)：原有 `P3.lean` 严格排除（R1，本报告审计通过）。
- \(n=3^e\)：**本报告新增**严格证明并 Lean 化：\(e=1\)（素数 3）成立，\(e\ge2\) 全部排除（R2–R4）。
- 因此：**所有 \(3\mid n\) 的合数均不满足 \(n^3\mid\binom{3n}{n}-3\)**；\(3\mid n\) 分支（含素数 \(n=3\) 的肯定例）已完全严格判定（R5）。

### 8.2 明确缺口（不属于本子任务，仍开放）

- **\(3\nmid n\) 的合数 \(n\)**：主猜想仍需排除这些 \(n\)。包括：
  - 偶合数：\(n=2^a\) 已排除；\(n=2^a\cdot(\text{奇数})\) 尚未全部处理；
  - 奇合数且最小素因子 \(p\ge5\)：\(q=5\) 分支已有部分严格排除（见共享简报 §2.3：\(e=1,a\ge1\) 与 \(e\ge2,a=0\) 已排除，其余指数情形依赖未全称证明的数字引理）；
  - 更高素因子与一般 \(n\) 的合数方向仍开放。
- 本报告**不**声称解决主猜想；不涉及 \(3\nmid n\) 情形。
- R7 的模 \(3^{12}\) 稳定性仅为有限数值观察，未证明也不影响 R2–R5 的严格性。

### 8.3 与 P3pow 证明有关的备注

- 本工作在 `P3pow.lean` 中顺带形式化了若干可复用工具：Lucas 模 3 迭代约化的接口在 `P3.lean` 已有；新增了 \(\binom{N-1}{k}\) 的有理乘积公式、按 3-adic 层分组乘积、`ZMod 81` 中偶基数乘积技巧、以及 `Nat.ModEq.cancel_left_div_gcd` 消去互素分母的模式。这些可复用于其他"模素数幂"拼接。
- 未调用任何网络 API / ProofMesh；未修改主报告、归档、`github_repo/` 或 `lean-p3/` 下文件（`lean-p3/` 仅被读取与以 `lake env lean` 只读方式重编译）。

---

## 9. 交付文件与复现

目录 `D:\数学\.pm\lead\work_2c7\sub2\th-three\`：

| 文件 | 说明 |
|---|---|
| `REPORT.md` | 本报告 |
| `P3pow.lean` | 纯 3 幂分支 Lean 4 证明（349 行，命名空间 `LeanP3Pow`，主定理 `pow_three_not_dvd`，关键同余 `choose_modEq_28`） |
| `Full.lean` | 合并文件：`P3.lean` 副本 + `P3pow.lean` + 桥接定理 `LeanP3Full.div_iff_eq_three`（660 行） |
| `bridge.lean` | 桥接定理源码（拼接到 `Full.lean` 末尾） |
| `verify_pow3.py` | 数值验证脚本（精确/模 \(3^{12}\)/范围扫描） |
| `verify_output.txt` | 上述脚本输出 |
| `CheckAxioms.lean` | `Full.lean` 加 `#print axioms` 的检查副本 |
| `axioms.log` | `#print axioms` 输出（4 个定理均为标准三公理） |
| `compile.log` | `P3pow.lean` 编译日志（成功，空） |
| `full_compile.log` | `Full.lean` 编译日志（`rc=0`，0 error） |
| `p3_audit.log` | 原 `P3.lean` 独立重编译日志（`rc=0`，0 error） |

复现命令（Git‑Bash / MSYS）：

```bash
cd "/d/数学/.pm/lead/work_2c7/sub2/th-three"

# 1) 独立重编译原 P3.lean（只读审计）
bash /d/数学/.pm/lead/lean.sh "D:/数学/.pm/lead/work_2c7/sub/lean-p3/P3.lean" 300 > p3_audit.log 2>&1; echo "P3 rc=$?"

# 2) 编译纯 3 幂分支
bash /d/数学/.pm/lead/lean.sh "D:/数学/.pm/lead/work_2c7/sub2/th-three/P3pow.lean" 300 > compile.log 2>&1; echo "P3pow rc=$?"

# 3) 重建并编译 Full.lean
cat "/d/数学/.pm/lead/work_2c7/sub/lean-p3/P3.lean" > Full.lean
tail -n +2 P3pow.lean >> Full.lean
cat bridge.lean >> Full.lean
bash /d/数学/.pm/lead/lean.sh "D:/数学/.pm/lead/work_2c7/sub2/th-three/Full.lean" 300 > full_compile.log 2>&1; echo "Full rc=$?"

# 4) 公理检查
cp Full.lean CheckAxioms.lean
cat >> CheckAxioms.lean <<'EOF'
#print axioms LeanP3Full.div_iff_eq_three
#print axioms LeanP3Pow.pow_three_not_dvd
#print axioms LeanP3Pow.choose_modEq_28
#print axioms LeanP3.three_dvd_not_pow_three_not_dvd
EOF
bash /d/数学/.pm/lead/lean.sh "D:/数学/.pm/lead/work_2c7/sub2/th-three/CheckAxioms.lean" 300 > axioms.log 2>&1

# 5) 数值验证
py -3.11 verify_pow3.py
```

最后验证状态：`P3 rc=0`、`P3pow rc=0`、`Full rc=0`、`CheckAxioms rc=0`，各日志中 error 数均为 0。

---

## 10. 下一步建议

1. **主猜想剩余部分**：转向 \(3\nmid n\) 的合数。
   - 偶 \(n\)：把 \(n=2^a m\)（\(m\) 奇）的 2-adic 条件与 \(m\) 处条件系统化；已有 \(n=2^a\) 的 Lean 结论可作为 2-adic 分层基础。
   - 奇合数且 \(p_{\min}\ge5\)：可先复核共享简报中 \(q=5\) 分支的"数字引理"并将其形式化；再用本报告 §5 的模素数幂工具（分组乘积 + 消去互素分母）处理小素数幂情形。
2. **本分支的加强（可选）**：把 \(A_e\equiv28\pmod{81}\) 加强为 \(A_e\equiv28\pmod{3^6}\)（或验证 §7 观察的模 \(3^{12}\) 稳定性）并形式化；这超出主猜想所需，但对理解 3-adic 结构有价值。
3. **整理可复用引理**：`P3pow.lean` 中的 `choose_sub_one_eq_prod`、`Finset` 按 3-adic 分组重排、`ZMod 81` 偶基数乘积、`Nat.ModEq.cancel_left_div_gcd` 消去模式可抽为公共工具文件，供其他素数幂分支使用。
4. **合并到主线报告时**：可直接引用 `LeanP3Full.div_iff_eq_three` 作为"\(3\mid n\) 情形完整解决"的形式化依据；同时保留原 `P3.lean` 审计结论（R1）与纯幂新证明（R2–R4）的独立陈述。
