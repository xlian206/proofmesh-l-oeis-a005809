# ProofMesh L-oeis-a005809 攻坚结果归档（2026-12-31 初版；2027-01-01 修订）

> **状态声明（请先读）**：本仓库记录的是公开未解猜想 **L-oeis-a005809** 的一次攻坚尝试的**部分结果**。
> **没有完成完整证明，没有发现主猜想反例，也没有向 ProofMesh 提交任何 proof。**
> 2027-01-01 更新：原“最大素因子路线”的核心命题 **P** 已被 q=19 的 19-光滑反例否定；其 3-free 版本 **P′** 也被 q=31 的 31-光滑反例否定；其奇数且 3-free 版本 **P″** 也被 q=59 的 59-光滑反例否定。但这些都只是局部路线的反例，**不是主猜想反例**（n=19m 在 p=3 失败，n=31m 在 p=2 失败，n=59m 在 r=11 等中间素因子处失败）。详见下方与归档 §3.4。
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

## 2027-01-01 重大更新：命题 P、P′ 与 P″ 被反驳

- **命题 P 为假**（q=19）：
  - \(m_1=2681754075=3^7\cdot5^2\cdot7^3\cdot11\cdot13\)，19-光滑，\(19\nmid m_1\)；
  - \(m_2=1473154452000000=2^8\cdot3^{14}\cdot5^6\cdot7\cdot11\)，19-光滑，\(19\nmid m_2\)；
  - 两者均满足 \(19^3\mid\binom{3m}{m}-3\)，且 mod \(19^4\) 分别为 27439、123465（故 \(v_{19}=3\)）。
- **受限命题 P′（再加 \(3\nmid m\)）也为假**（q=31）：
  - \(m_3=819760912156590080=2^{19}\cdot5\cdot17^2\cdot19^6\cdot23\)，31-光滑、\(3\nmid m_3\)；
  - \(\binom{3m_3}{m_3}\bmod31^3=3\)，mod \(31^4=417077\)（故 \(v_{31}=3\)）。
- **奇数且 3-free 的命题 P″ 也为假**（q=59）：
  - \(m_4=2242702526034641=11^2\cdot23^4\cdot31^2\cdot41^3\)，59-光滑、奇数、\(3\nmid m_4\)；
  - \(\binom{3m_4}{m_4}\bmod59^3=3\)，mod \(59^4=8009784=3+39\cdot59^3\)（故 \(v_{59}=3\)）。
- **均不能升级为主猜想反例**：\(n=19m_1\) 在 p=3 处 \(v_3(\binom{3n}{n}-3)=1<21\)；\(n=31m_3\) 在 p=2 处 \(\binom{3n}{n}\bmod2^{10}=0\)，故 \(v_2(\binom{3n}{n}-3)=0<57\)，且在 5,17,19,23 处也因 Kummer 进位而局部估值为 0。\(n=59m_4=11^2\cdot23^4\cdot31^2\cdot41^3\cdot59\) 为奇数且 3-free（2-adic/3-adic 条件自动通过），但在 \(r=11\)（\(a=2\)）处 \(M=n/11^2\)，\(\binom{3M}{M}\bmod11^3=0\ne3\)，故 \(v_{11}(\binom{3n}{n}-3)<3<6\)，失败；在 23、31、41 处也同样失败，仅 59 处通过。
- 精确 Kummer 自动机搜索第一轮共得 **417 个**局部命中（第二轮后累计 **489 个**）：q≤47 的 20 个（P/P′，含 1 个 3-free 偶数命中；除 q=29 的 \(m=22039290\) 有 \(v_{29}=4\) 精确外，其余 19 个 \(v_q=3\)），以及 q=53..151 的 **397 个 3-free 命中**（313 偶 + 84 奇；逐 q 为 53:1, 59:3, 61:3, 67:4, 71:5, 73:11, 79:13, 83:10, 89:7, 97:10, 101:12, 103:16, 107:26, 109:34, 113:33, 127:49, 131:43, 137:51, 139(L=8):22, 149(L=8):15, 151(L=8):29；均满足 \(C(3m,m)\equiv3\pmod{q^3}\)，其中 396 个 exact \(v_q=3\)，例外 q=127 的 \(m=357711268049422346\) 有 \(v_{127}\ge4\)，已复核 mod \(127^4\) 为 3）。取 \(n=qm\) 后全部失败：330 个偶数命中在 2 处失败，3 个含 3 的奇数命中在 3 处失败，84 个奇数且 3-free 命中首败于 r=5（45 个）、r=7（14 个）、r=11（15 个，含 q=59）、r=13（4 个）、r=17（2 个）、r=19（1 个）、r=23（1 个）、r=37（1 个）、r=41（1 个）。未发现主猜想反例；q=157、163 已完成 L=8（第二轮新增 72 个命中，全部未升级）；q=139、149、151 的 L=9、q=167,173,179,181 的 L=8 与 q≥157 的含 3 对照未搜索。
- 理论攻坚（2027-01-01 起共 20 个并行子方向）已得严格新结果：①“所有偶数 n>2 必在 r=2 失败”为假——n=274=2·137 满足 \(v_2(\binom{822}{274}-3)=3\)，无穷族 \(n_k=2(2^k+9)\)（k≥7）满足 \(\binom{3n_k}{n_k}\equiv3\pmod8\)；n=274 已在 137 处失败故不是主猜想反例，但全族奇数局部失败未证（只对小样本核验到 k=13），不能断言整个无穷族都不是反例；②n=2^aN 时正确提升为 \(\binom{3n}{n}\equiv5\binom{3N}{N}\pmod8\)，2-进必要条件是 \(\binom{3N}{N}\equiv7\pmod8\)；③n=3^e（e≥2）分支已 Lean 编译通过（PureThree.lean，无 sorry），至此 3|n 情形全部严格覆盖（仅 n=3 满足）；④奇数 3-free 时“所有素因子局部条件通过 ⇔ \(\mathrm{rad}(n)^3\mid\binom{3n}{n}-3\)”，m 平方自由时等价于主猜想反例。
- **旧结论更正**：\(F(m)\bmod q^3\) **不是周期函数**（\(F(1)=1\)，\(F(1+q^e)\equiv3\pmod{q^3}\) 对 e≥3）；旧“周期 \(q^5\)”说法错误。候选的 q 进制每位 \(d_i\le\lfloor(q-1)/3\rfloor\) 只是充分条件，不是必要条件；正确判据是 2m 倍乘进位的有限自动机（反例 q=5, m=3=3₅）。

## 第二轮定向攻坚（2027-01-01，第 16 版）

第二轮 10 个方向（`r2-*`，报告见 `原始文件/sub2_reports/r2-*_REPORT.md`，总述 `原始文件/R2_SUMMARY.md`）的主要新结果：

- **L₇（q=5 数字引理）**：已证对奇数 fibbinary \(n\)，\(C(3n,n)\equiv(-1)^r3^{1+G}\pmod 8\)（\(r\) 为 1 位间隙中长度 ≥4 的个数，\(G\) 为长度 =3 的个数），故 \(C\equiv7\iff r,G\) 均奇；令 \(\mathcal N\) 为该自动集，则 \(L_7\iff 5^e\notin\mathcal N\) 对所有 \(e\ge1\)。验证到 \(e\le10^{11}\)（模 \(2^{60}\) 扫描 537,340 个候选，提升到 \(2^{120}\) 剩 4 个，\(2^{240}\) 及以上只剩 \(e=1\)）。L₇ 未证未驳、无反例。
- **M₃**：在 \(1\le a<4\cdot5^{19}=76{,}293{,}945{,}312{,}500\) 内完整无进位者仅 \(0,3,4,7\)，且 \(C(3\cdot2^a,2^a)\bmod125=3,96,22,52\)，故 M₃ 在该范围成立（有限证书）。低 60 位存活者 \(j=8871490528000\) 并非全数字无进位（第 60 位数字 4、状态 0），\(v_5\ge7\)，不是反例。M₃ 未证未驳。
- **平方大素因子被反驳**：\(m=1627^3=4{,}306{,}878{,}883\)，\(q=5261>1627\)，\(\binom{3m}{m}\equiv3+785\cdot5261^2\pmod{5261^3}\)，即 \(v_{5261}(N(m))=2\)。因此 CUBE 的“立方”不可削弱为“平方”。另 \(n=791=7\cdot113\) 是首个奇数 3-free 合数同时在两素因子处通过 mod \(r\)（\(v_7=v_{113}=1\)，恰败于 mod \(r^2\)）。提出 CUBE-3 猜想（\(\omega(m)\le3\) 时无大立方素因子）。
- **CUBE 证书**：完全分解证书覆盖 51 个 \((p,a)\)（继承 34 + 新增 17），所有立方素因子均 \(\le p\)；另有 38 个部分分解证书，已精确扫描 \(p<r\le10^8\)；\(r\le97\) 穷举 34,300 三元组无立方命中；\(r\le10000\) 的 544 个局部命中全部 \(v_r=1\)。无条件排除增量：\(p=2\) 到 \(a\le7\)、\(p=5\) 到 \(a\le3\)、\(a=1\) 新增 15 个素数到 \(p=277\)。
- **偶数族**：\(n_k=2(2^k+9)\)，\(k=7..160\) 共 154 个：154/154 通过 \(r=2\)，152/154 已严格证出奇素数失败（均 \(v_q=0\)），仅 \(k=118,133\) 未决。\(n\le10^7\) 的 6161 个 2-adic 通过者全部在奇素数处失败。未发现真正反例；全族未证。
- **\(p^6\) 判据**：已证 \(p\ge7\) 时 \(c_p\ge6\iff 5H_1+3pH_2\equiv0\pmod{p^5}\iff B_{p^3-p^2-2}+\frac{14}{5}p^2B_{p-5}\equiv0\pmod{p^3}\)（\(w_p\) 类似）；已知 16843、2124679 均 \(c_p=w_p=4\)；结合文献 \(p<10^{11}\) 只有两个 Wolstenholme 素数，得 \(5\le p<10^{11}\) 均 \(c_p\in\{3,4\}\)。H 未证。
- **q=7,11,13 分支**：q=7 的 C7 到 \(7^{40000}\)（候选仍 20）、C5/D 到 50000、D_b0 到 \(10^8\) 无新命中；q=11 到 \(11^{1000}\)（候选 187）、q=13 到 \(13^{200}\)（候选 479）与旧表逐元素一致、无新命中；全称未证。
- **扩展搜索**：q=157,L=8 候选 133,775,453、命中 25（9 奇）；q=163,L=8 候选 171,510,803、命中 47（12 奇）。72 个新命中全部独立复核且至少在一个素幂处失败，全部未升级。q=157 新发现 \(m=97772960045599846\) 有 \(v_{157}=4\) 精确；q=127、q=29 例外精确化为 \(v=4\)。**累计局部命中 489 个 = 381 偶 + 105 奇 3-free + 3 个 3 的倍数奇数，全部未升级**；首败分布 \(r=2:381\)、\(r=3:3\)、\(r=5:59\)、\(r=7:18\)、\(r=11:17\)、\(r=13:5\)、\(r=17:2\)、\(r=19:1\)、\(r=23:1\)、\(r=37:1\)、\(r=41:1\)。q≤163 数据下任何合数反例须 \(P^+(n)\ge167\) 或 \(n\ge139^9\approx1.94\times10^{19}\)。
- **文献**：CUBE、\(c_p\ge6\)、L₇、M₃ 均未发现直接已发表定理或已知反例；A005809/P11704 仍 open。

**主猜想仍未证明，未发现合数反例，未向 ProofMesh 提交 proof。**

## 本仓库内容

| 文件 / 目录 | 说明 |
|---|---|
| [13_L-oeis-a005809_公开猜想攻坚结果归档_2026-12-31.txt](13_L-oeis-a005809_公开猜想攻坚结果归档_2026-12-31.txt) | 完整归档文本（TXT） |
| [13_L-oeis-a005809_公开猜想攻坚结果归档_2026-12-31.docx](13_L-oeis-a005809_公开猜想攻坚结果归档_2026-12-31.docx) | 完整归档 Word 文档（含标题、表格、页眉页脚） |
| [00_归档说明.txt](00_归档说明.txt) | 归档目录说明 |
| [原始文件/FINAL_REPORT.md](原始文件/FINAL_REPORT.md) | 第一轮总报告 Markdown |
| [原始文件/R2_SUMMARY.md](原始文件/R2_SUMMARY.md) | 第二轮定向攻坚总结（10 个方向） |
| [原始文件/P_ROUND2_BRIEF.md](原始文件/P_ROUND2_BRIEF.md) | 第二轮简报 |
| [原始文件/lean/P3.lean](原始文件/lean/P3.lean) | 已通过 Lean 编译的 p=3 局部定理 |
| [原始文件/lean/PowTwo.lean](原始文件/lean/PowTwo.lean) | 已通过 Lean 编译的 \(n=2^a\) 局部定理 |
| [原始文件/sub_reports/](原始文件/sub_reports/) | 10 个子智能体的详细报告 |
| [原始文件/sub2_reports/](原始文件/sub2_reports/) | 2027-01-01 命题 P 攻坚阶段报告（`th-*` 第一轮 20 方向、`r2-*` 第二轮 10 方向） |
| [原始文件/P_BRIEF.md](原始文件/P_BRIEF.md) | 命题 P 攻坚简报（含每次更正与反例记录） |
| [原始文件/PROOFMESH_STATUS_excerpt.md](原始文件/PROOFMESH_STATUS_excerpt.md) | 平台状态记录摘录 |
| [scripts/](scripts/) | 关键数值脚本（根类枚举、modbin、偶数扫描、Granville 验证等） |

## 主要结果速览

- **p=3 分支（非 3 幂分支已 Lean 化）**：3 的倍数中只有 \(n=3\) 满足。写 \(n=3^e m\)（\(3\nmid m\)）：\(m>1\) 时 \(v_3(\binom{3n}{n}-3)=1\)；\(m=1\)（\(n=3^e\)）时 \(v_3=4\)，\(e\ge2\) 时 \(4<3e\) 失败。注：完整初等证明依赖 Granville q=1 窗口估计，其中 \(R_3(3^r m)\equiv1\pmod{3^{3r}}\) 的细节在归档审计中标为待补严格展开；非 3 幂分支已由 `P3.lean` 严格证明。
- **p-adic 分解与提升**：\(F(n)=\binom{3n}{n}/3=F(m)\prod_{r=1}^e P_r\)，数值验证 \(P_r\equiv1\pmod{p^{3r}}\)、\(v_p(P_r-1)=3r\)；一步 Ljunggren 同余
  \(\binom{3p^e m}{p^e m}\equiv\binom{3p^{e-1}m}{p^{e-1}m}\pmod{p^{3e}}\)；
  \(\binom{3p^e m}{p^e m}\equiv\binom{3m}{m}\pmod{p^3}\)；
  \(e\ge2\) 时 \(\equiv\binom{3pm}{pm}\pmod{p^6}\)。
  （注意：对 \(e\ge2\)，\(\equiv\binom{3m}{m}\pmod{p^{3e}}\) 不成立，反例 \(p=5,e=2,m=1\)。）
- **Bernoulli–Wolstenholme**：\(\binom{3p}{p}\equiv3-6p^3B_{p-3}\pmod{p^4}\)。非 Wolstenholme 素数处 \(v_p=3\)；已知 Wolstenholme 素数 16843、2124679 处实算 \(v_p=4<6\)，故 \(n=p^2\) 在这两处均失败。数值搜索 \(g(p,m)=v_p(\binom{3pm}{pm}-3)\)：\(p=5,m\le200000\) 最大 5；\(p=7,m\le80000\) 最大 4；未发现 \(g\ge6\)。
- **最大素因子路线（已被反驳）**：原命题 P（\(q\ge5\) 素数，\(q\nmid m\)，\(m>1\)，\(q^3\mid\binom{3m}{m}-3\Rightarrow P^+(m)>q\)）被 q=19 的 19-光滑反例否定；3-free 版本 P′ 被 q=31 否定；奇数且 3-free 版本 P″ 被 q=59 否定。因此“最大素因子处必败”不能作为主猜想的充分证明。\(q=5,7,11\) 在 \(1\le m\le q^5\) 的根类枚举只是有限数据（F 非周期：m=1 与 m=1+q^e 给出 1 与 3 mod q³）；旧“周期 q⁵”说法错误。
- **小素因子分支新进展**：q=5 分支 \(n=5^e2^a\) 的 e=1,a≥1 情形有严格 2-adic 排除（\(\binom{15\cdot2^a}{5\cdot2^a}\equiv23\pmod{32}\Rightarrow v_2=2<3a\)）；e≥2,a=0 有严格 5-adic 排除（\(v_5=3<6\le3e\)）；其余指数及 q=7,11,13 分支有大量有限盒数值排除，但通用数字引理未证。
- **偶数情形**：\(n\le2{,}000{,}000\) 无偶数反例；\(n=2^a\) 时 \(v_2(\binom{3n}{n}-3)=2\)；2-adic 达标候选 1643 个全部在最大奇素因子处失败。
- **反例搜索**：\(n\le10000\) 精确无合数（恰好 1228 个奇素数）；\(p\le31\) 的 squarefree \(pq\) 无解；\(n<3\times10^5\) 的 mod \(p\) 扫描仅剩 \(791=7\cdot113\)（\(v_7=v_{113}=1\) 仍失败）。**未发现任何合数反例。**

## Lean 文件

环境：Lean 4.36.0 + Mathlib rev `fc4f59e5`。文件均 `import Mathlib`，可用 `lean <file>` 或 Lake 环境编译。

| 文件 | 状态 | 定理 |
|---|---|---|
| `原始文件/lean/P3.lean` | 编译 RC=0，无 `sorry` | `three_dvd_not_pow_three_not_dvd`：\(3\mid n\to n\ne0\to(\neg\exists e,\ n=3^e)\to\neg n^3\mid\binom{3n}{n}-3\) |
| `原始文件/lean/PowTwo.lean` | 编译 RC=0，无 `sorry`，标准公理 | `not_modEq_choose_three_of_pow_two`：\(a\ge1\to\neg\operatorname{Nat.ModEq}((2^a)^3)\,(\binom{3\cdot2^a}{2^a})\,3\) |
| `原始文件/sub2_reports/th-three_Full.lean` | 编译 RC=0，无 `sorry`，标准公理 | `LeanP3Full.div_iff_eq_three`：\(1<n\to3\mid n\to(n^3\mid\binom{3n}{n}-3\leftrightarrow n=3)\)；p=3 全分支完整覆盖 |
| `原始文件/sub2_reports/th-lean_PureThree.lean` | 编译 RC=0，无 `sorry`，标准公理 | 纯 3 幂分支 \(n=3^e\)（\(e\ge2\)）失败 |

未完成：一般素数幂分支、偶数一般情形、q=5 分支（需 Granville 定理）。p=3 全分支已由 `Full.lean` 完整覆盖，2 的幂由 `PowTwo.lean` 覆盖；命题 P、P′、P″ 均已被反驳，不再作为待证目标。

## 复现脚本

- `python scripts/p_counterexamples.py`：复现 q=19 的 P 反例、q=31 的 P′ 反例、q=59 的 P″ 反例、Kummer 无进位判定与升级失败检查（需要同目录 `modbin.py`）。
- `python scripts/root_classes.py`：枚举 \(q=5,7,11\) 时 \(F(m)\equiv1\pmod{q^3}\) 在 \(1\le m\le q^5\) 的全部根并分解（仅有限区间数据，不是周期结论；需要 `sympy`）。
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
