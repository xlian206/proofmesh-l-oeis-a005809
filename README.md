# ProofMesh L-oeis-a005809 攻坚结果归档（2026-12-31）

> **状态声明（请先读）**：本仓库记录的是公开未解猜想 **L-oeis-a005809** 的一次攻坚尝试的**部分结果**。
> **没有完成完整证明，没有发现反例，也没有向 ProofMesh 提交任何 proof。**
> 本仓库不是平台验证证明或 receipt，请勿把其中的数值观察或推导草稿当作已证定理引用。

## 结果发布帖

公开结果发布帖（置顶 Issue）：<https://github.com/xlian206/proofmesh-l-oeis-a005809/issues/1>

## 命题

对整数 \(n>1\)：

\[
n^3 \mid \binom{3n}{n}-3 \quad\Longleftrightarrow\quad n \text{ 是奇素数}.
\]

该命题由 Gary Detlefs 于 2013 年提交 OEIS [A005809](https://oeis.org/A005809)，编号 [TheoremDB P11704](https://theoremdb.org/statements/P11704)。截至 2026-12-31：

- OEIS 条目仍标注 **Conjecture**；
- TheoremDB 状态为 **Open**；
- [Left to Solve 页面](https://lefttosolve.com/p/oeis-a005809) 为 **Open**（1 of 3 steps proved，至少 12 人尝试、交回 25 次、无已验证解、公开搜索无 \(\le 10^9\) 反例）；
- 素数方向是已知定理：\(p\ge5\) 时 \(\binom{np}{p}\equiv n\pmod{p^3}\)（Meštrović, [arXiv:1111.3057](https://arxiv.org/abs/1111.3057), §6 eq (35)），取 \(n=3\) 即得；\(p=3\) 时 \(\binom{9}{3}-3=81\)。对应 ProofMesh 节点 `micro_2c7bf2518ffb21ff_1` 已 VERIFIED。

## 本仓库内容

| 文件 / 目录 | 说明 |
|---|---|
| [13_L-oeis-a005809_公开猜想攻坚结果归档_2026-12-31.txt](13_L-oeis-a005809_公开猜想攻坚结果归档_2026-12-31.txt) | 完整归档文本（TXT） |
| [13_L-oeis-a005809_公开猜想攻坚结果归档_2026-12-31.docx](13_L-oeis-a005809_公开猜想攻坚结果归档_2026-12-31.docx) | 完整归档 Word 文档（含标题、表格、页眉页脚） |
| [00_归档说明.txt](00_归档说明.txt) | 归档目录说明 |
| [原始文件/FINAL_REPORT.md](原始文件/FINAL_REPORT.md) | 总报告 Markdown |
| [原始文件/lean/P3.lean](原始文件/lean/P3.lean) | 已通过 Lean 编译的 p=3 局部定理 |
| [原始文件/lean/PowTwo.lean](原始文件/lean/PowTwo.lean) | 已通过 Lean 编译的 \(n=2^a\) 局部定理 |
| [原始文件/sub_reports/](原始文件/sub_reports/) | 10 个子智能体的详细报告 |
| [原始文件/PROOFMESH_STATUS_excerpt.md](原始文件/PROOFMESH_STATUS_excerpt.md) | 平台状态记录摘录 |
| [scripts/](scripts/) | 关键数值脚本（根类枚举、modbin、偶数扫描、Granville 验证等） |

## 主要结果速览

- **p=3 分支完整初等证明**：3 的倍数中只有 \(n=3\) 满足。写 \(n=3^e m\)（\(3\nmid m\)）：\(m>1\) 时 \(v_3(\binom{3n}{n}-3)=1\)；\(m=1\)（\(n=3^e\)）时 \(v_3=4\)，\(e\ge2\) 时 \(4<3e\) 失败。
- **p-adic 分解与提升**：\(F(n)=\binom{3n}{n}/3=F(m)\prod_{r=1}^e P_r\)，数值验证 \(P_r\equiv1\pmod{p^{3r}}\)、\(v_p(P_r-1)=3r\)；一步 Ljunggren 同余
  \(\binom{3p^e m}{p^e m}\equiv\binom{3p^{e-1}m}{p^{e-1}m}\pmod{p^{3e}}\)；
  \(\binom{3p^e m}{p^e m}\equiv\binom{3m}{m}\pmod{p^3}\)；
  \(e\ge2\) 时 \(\equiv\binom{3pm}{pm}\pmod{p^6}\)。
  （注意：对 \(e\ge2\)，\(\equiv\binom{3m}{m}\pmod{p^{3e}}\) 不成立，反例 \(p=5,e=2,m=1\)。）
- **Bernoulli–Wolstenholme**：\(\binom{3p}{p}\equiv3-6p^3B_{p-3}\pmod{p^4}\)。非 Wolstenholme 素数处 \(v_p=3\)；已知 Wolstenholme 素数 16843、2124679 处实算 \(v_p=4<6\)，故 \(n=p^2\) 在这两处均失败。数值搜索 \(g(p,m)=v_p(\binom{3pm}{pm}-3)\)：\(p=5,m\le200000\) 最大 5；\(p=7,m\le80000\) 最大 4；未发现 \(g\ge6\)。
- **最大素因子路线**：奇数合数归结为命题 P：\(q\ge5\) 素数，\(q\nmid m\)，\(m>1\)，\(q^3\mid\binom{3m}{m}-3\Rightarrow P^+(m)>q\)。\(q=5,7,11\) 在完整周期 \(q^5\) 上枚举根类，非平凡 \(q\)-光滑根只有 \(q\) 的幂；P 无一般证明。
- **偶数情形**：\(n\le2{,}000{,}000\) 无偶数反例；\(n=2^a\) 时 \(v_2(\binom{3n}{n}-3)=2\)；2-adic 达标候选 1643 个全部在最大奇素因子处失败。
- **反例搜索**：\(n\le10000\) 精确无合数（恰好 1228 个奇素数）；\(p\le31\) 的 squarefree \(pq\) 无解；\(n<3\times10^5\) 的 mod \(p\) 扫描仅剩 \(791=7\cdot113\)（\(v_7=v_{113}=1\) 仍失败）。**未发现任何合数反例。**

## Lean 文件

环境：Lean 4.36.0 + Mathlib rev `fc4f59e5`。文件均 `import Mathlib`，可用 `lean <file>` 或 Lake 环境编译。

| 文件 | 状态 | 定理 |
|---|---|---|
| `原始文件/lean/P3.lean` | 编译 RC=0，无 `sorry` | `three_dvd_not_pow_three_not_dvd`：\(3\mid n\to n\ne0\to(\neg\exists e,\ n=3^e)\to\neg n^3\mid\binom{3n}{n}-3\) |
| `原始文件/lean/PowTwo.lean` | 编译 RC=0，无 `sorry`，标准公理 | `not_modEq_choose_three_of_pow_two`：\(a\ge1\to\neg\operatorname{Nat.ModEq}((2^a)^3)\,(\binom{3\cdot2^a}{2^a})\,3\) |

未完成：p=3 的 \(n=3^e\) 分支的 Lean 化（数学证明已有）、一般素数幂分支、偶数一般情形。

## 复现脚本

- `python scripts/root_classes.py`：枚举 \(q=5,7,11\) 时 \(F(m)\equiv1\pmod{q^3}\) 在 \(1\le m\le q^5\) 的全部根并分解（需要 `sympy`）。
- `scripts/modbin.py`：模 \(n^3\) 计算 \(\binom{3n}{n}\) 的纯 Python 模块（comp-search）。
- `scripts/binom2.py`、`scripts/even_scan2.py`：偶数情形的 2-adic 扫描。
- `scripts/granville_search_g.py`、`scripts/granville_verify_special.py`：\(g(p,m)\) 搜索与 Granville/特殊同余验证。

## 参考链接

- OEIS A005809：<https://oeis.org/A005809>
- TheoremDB P11704：<https://theoremdb.org/statements/P11704>
- Left to Solve：<https://lefttosolve.com/p/oeis-a005809>
- R. Meštrović, *Wolstenholme's theorem: Its Generalizations and Extensions in the last hundred and fifty years (1862–2012)*：<https://arxiv.org/abs/1111.3057>
- A. Granville, *Arithmetic properties of binomial coefficients I: Binomial coefficients modulo prime powers* (1997)

## 平台动作与声明

- 本轮只持有 ProofMesh 节点 `micro_2c7bf2518ffb21ff_2`（偶数）与 `micro_2c7bf2518ffb21ff_3`（奇合数），均为 OPEN；收尾时已释放租约，检查点中保留了 `P3.lean` / `PowTwo.lean` 代码。
- **未提交任何 proof，未修改节点状态，未发布任务笔记或 replan 提案。**
- 本归档是内部研究留档，不是 ProofMesh 平台 proof/receipt，不含任何令牌。
- 所有数值结论均受所列范围限制；未列证明的断言均为数值观察或推导草稿，不可当作已证定理引用。
