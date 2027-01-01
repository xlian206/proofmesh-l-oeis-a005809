# th-audit 独立审计报告

**审计对象**：`work_2c7` 中命题 P / P′ / P″ 反例、局部命中统计、Lean 证书（`P3.lean`、`PowTwo.lean`、`PrimePower*.lean`）以及 `FINAL_REPORT.md`、`P_BRIEF.md`、`P_THEORY_BRIEF.md`、`sub2/p-pfree-search/REPORT.md` 等报告的陈述。

- 审计人：子智能体 `th-audit`（父 `lead`）
- 工作目录：`D:\数学\.pm\lead\work_2c7\sub2\th-audit\`（本审计只写此目录）
- 审计时间：2027-01-01（Asia/Shanghai）；最终快照 08:51，其后继续核对到约 09:0x
- 声明：**未调用 ProofMesh API**；**未修改** `lead` 的任何文件、归档、GitHub 仓库、`sub/` 或其他 `sub2/` 子目录；所有脚本、日志、快照均在本目录内。审计结束前已检查本目录外的文件哈希未被本审计改动。

---

## 0. 结论摘要（先看）

1. **P / P′ / P″ 反例的数值事实全部独立复核通过**（§3）：`m1,m2`（q=19）、`m3`（q=31）、`m4`（q=59）的因式分解、q-光滑性、奇偶性、3-free 性、q 进制无进位、`C(3m,m) mod q³ = 3`、`mod q⁴` 与 `v_q(C−3)=3` 均与报告一致。另独立确认 q≤47 的 3 个含 3 奇数命中在 p=3 处的 `v₃(C−3)=1`。
2. **一处 HIGH 级错误：“q=53..151 的 397 个命中全部 `v_q(C−3)=3`”为假**（§4.2）。
   - 反例：**q=127，m=357711268049422346 = 2·59·61·71·73·83²·109·113²**（偶、3-free）满足 `C(3m,m) ≡ 3 (mod 127⁴)`，故 **`v_127(C−3) ≥ 4`**（两套独立算法确认；精确值未算）。该命中就在 q=127 的 49 个偶数命中里，`hit_analysis.json` 记录 `verify_C_mod_q3_modbin=3`，但该字段只校验 mod q³，不能区分 v=3 与 v≥4。
   - 另一例外：**q=29，m=22039290** 有 `v_29(C−3)=4`（精确；报告在 q≤47 部分写“均 v_q(C−3)=3”也在这一点上错，见 §4.2、§6 H1）。
   - 正确计数：388 命中 = 386 个 exact v=3 + 2 个 v≥4（q=29 的 4；q=127 的 ≥4）；397 命中 = 396 + 1（q=127）；417 命中 = 415 + 2。
   - **不影响任何“命中未升级为主猜想反例”的结论**：q=127 该命中首败仍在 r=2（直接 `v₂(C−3)=0 < 3·1`，n 为偶，a₂=1）。q³ 判据本身只需 `C≡3 mod q³`，全部 397 个都满足。
3. **其余局部命中统计全部复核通过**（§4）：388 快照（368+20）与当前 397/417 版本的因式分解、q-光滑、奇偶、3-free、`C(3m,m) mod q³=3`、逐素因子首败分布、n=qm 全失败，均与 `hit_analysis.json`、`summary_q53_151.json`、`unified_results.json` 及报告一致；q=151 追加的 29 个（26 偶+3 奇）已逐项独立验证；q≤47 的 20 个已逐项独立验证。
4. **Lean 审计**（§5）：`P3.lean`（257 行）与 `PowTwo.lean`（377 行）**无 `sorry`/`axiom`/`admit`/`native_decide`**（`PowTwo.lean` 末尾仅有 `#print axioms`）；独立重编译（副本 + `#print axioms`）**RC=0**，公理均为 `[propext, Classical.choice, Quot.sound]`；与 `github_repo/原始文件/lean/` 副本逐字节一致。FINAL_REPORT §3 对这两个文件的 RC/无 sorry/公理陈述属实。
5. **FINAL_REPORT §3 的 PrimePower 行错误**（§5.3、§6 M2）：`sub/lean-pp/PrimePower*.lean` **并非“未完成/空日志”**：
   - `PrimePower.lean`：编译日志存在（`compile_primepower.log`，RC=0），**纯 kernel `decide`**、公理仅 `[propext]`，证明 p=5,e=2 的 `¬(5²)³ ∣ C(75,25)−3` 及 ModEq 形式；
   - `PrimePowerNative.lean`：RC=0，但依赖 `native_decide`/`Lean.trustCompiler`（p=7,e=2；p=5,e=3；p=11,e=2），**非 kernel-safe**；
   - 一般 `p^e`（p≥5, e≥2）确实**未形式化**（数学上也尚未证明，见 §7/§8）。本审计已独立重编译这两个文件确认上述结论。
6. **报告文字问题清单见 §6**（除 H1、M2 外）：r=2 “假失败证书（如 n=4）”应为 **n=274**（P_BRIEF:11、P_THEORY_BRIEF:23 两处，FINAL_REPORT:108 写法正确）；FINAL_REPORT:96“其余 83 个”但所列个数和为 84（r=11 应为 14 或改为 84 个）；FINAL_REPORT:106 m=549 的 a 索引 off-by-one；FINAL_REPORT:48 的括注不准确/易误读；p=3 分支措辞自相矛盾；P_BRIEF:10 对 th-even 无穷族“不是主猜想反例”的断言对一般 k 过强；`p-pfree-search/REPORT.md` 的 r=2 旧判据描述未随 `hit_analysis.json` 更新；等。
7. **并发更新说明（§1）**：审计期间 lead 把数据从 388 命中推进到 397/417，并两次更新报告、一次重跑 `hit_analysis.json`（08:50:52 把 r=2 局部检查改为直接精确 v₂）。本报告以 **08:51 快照**（已复制到 `snapshot_0851/` 并附 SHA256）为准；388 快照的独立复核输出保留在 `hits_check.json/txt`。旧版报告正文已被原地覆盖、无法再哈希，相关旧行号引用以当时读取为准。

---

## 1. 审计范围、快照与并发更新

### 1.1 审计开始时（388 版）的状态

- 任务描述提到“388 个局部命中”（q=53..149 的 368 个 3-free + q≤47 的 20 个）。
- 开始时：`FINAL_REPORT.md`（19894 字节，07:52）、`P_BRIEF.md`（12671 字节，07:52）为 388 版；`hit_analysis.json` 368 条；`summary_q53_149.json` 07:53。我们把这一版 388 个命中的独立复核结果保存为 `hits_check.json` / `hits_check.txt`（08:17 生成）。

### 1.2 审计期间发生的并发更新（按文件时间）

| 时间（+08:00） | 文件/事件 |
|---|---|
| 08:22:39 | `p-pfree-search/results/q151_L8_tf.json` 生成（q=151，29 个命中） |
| 08:23:29 | `hit_analysis.json` 从 368 条追加到 **397** 条（新增 q=151 的 29 个；旧 368 条未动；我们此前已核完 388 快照） |
| 08:24:41 | `sub2/th-even/REPORT.md`（n=274 与无穷族） |
| 08:30:40 | `sub2/th-general/REPORT.md`（r=2 修正） |
| 08:35:42 | `sub2/P_THEORY_BRIEF.md`（59 行，已含 397/417、th-even、r=2 修正） |
| 08:36:50 | `FINAL_REPORT.md`（20936 字节，186 行，改为 397/417） |
| 08:37:45 | `P_BRIEF.md`（13404 字节，121 行，改为 397/417） |
| 08:39:53 | `sub2/p-pfree-search/REPORT.md`（追加 q=67..151 段） |
| 08:41:32 | `summary_q53_151.json` 生成 |
| 08:50:40 / 08:50:52 | `p-pfree-search/analyze_hits.py` 修改，`hit_analysis.json` 重跑（仍 397 条；**r=2 局部检查改为直接精确 `v₂(C−3)`**，新增 `v_r_C_minus_3` 字段，并注明 `lift is C(3n,n)==5*C(3N,N) mod 8`） |
| 08:51:14 | 本审计最终快照时间 |

### 1.3 最终快照（`snapshot_0851/`，SHA256 见 `snapshot_0851/SHA256SUMS.txt`）

| 文件 | 大小 | 修改时间 | SHA256（前 16 位） |
|---|---:|---|---|
| `FINAL_REPORT.md` | 20936 | 08:36:50 | `49678bacbf38d729`（全文 `49678bacbf38d729c6aa1df6627c231395c4576c7ee060766ff68d532d26c817`） |
| `P_BRIEF.md` | 13404 | 08:37:45 | `133b0078e076a500`（全文 `133b0078e076a5008e5d4c4a7e8bb955ce72bba6f6ac4b8f4739f508da0b4cdd`） |
| `sub2/P_THEORY_BRIEF.md` | 4503 | 08:35:42 | `785b2f85ef255dfc` |
| `sub2/p-pfree-search/REPORT.md` | 18902 | 08:39:53 | `108d3be680b1ee76` |
| `sub2/p-pfree-search/results/hit_analysis.json` | 663337 | 08:50:52 | `131369e0c1c432c1` |
| `sub2/p-pfree-search/results/summary_q53_151.json` | 14856 | 08:41:32 | `1450947d46b30f31` |
| `sub2/p-pfree-search/results/q151_L8_tf.json` | 1619 | 08:22:39 | `fdd6e1f689c565aa` |
| `sub2/th-even/REPORT.md` | 30112 | 08:24:41 | `d7ee318b242f4fa6` |
| `sub2/th-general/REPORT.md` | 43644 | 08:30:40 | `7396e96ff502876e` |
| Lean：`sub/lean-p3/P3.lean` | 11403 | 2026-12-31 23:15:37 | `a401a593c25ef885…` |
| Lean：`sub/lean-pp/PowTwo.lean` | 16454 | 2026-12-31 23:20:58 | `73925ae6a6147529…` |
| Lean：`sub/lean-pp/PrimePower.lean` | 913 | 2026-12-31 23:21:29 | `09912402b8204be6…` |
| Lean：`sub/lean-pp/PrimePowerNative.lean` | 1238 | 2026-12-31 23:21:29 | `cc695e614545a19b…` |

- `FINAL_REPORT.md`、`P_BRIEF.md`、`P3.lean`、`PowTwo.lean` 与 `github_repo/原始文件/` 对应副本逐字节一致（07:5x 与 08:5x 两次 sha256 对照一致）。
- 旧 388 版报告正文被原位覆盖，未留副本，**无法复核旧文本哈希**；本报告中引用的旧版行号（如“旧 FINAL_REPORT 第 95 行”“旧 P_BRIEF 第 8 行”）来自审计过程中的直接读取。388 快照的数据本身可复现：`hit_analysis.json` 现存 397 条中按 `q ≤ 149` 过滤即得 368 条；q≤47 的 20 个在 `sub2/p-general-search/unified_results.json`。
- 若报告/数据在 08:51 之后继续变化，请以本目录 `snapshot_0851/` 与 `SHA256SUMS.txt` 为准，并重新核对行号。

### 1.4 本审计**未**做的事

- 未重跑 q=53..151 的候选枚举（`summary_q53_151.json` 合计约 **7.757 亿**个 3-free 候选 m>1，其中奇数约 1.718 亿），也未重跑 q≤47 的历史搜索；只复核了输出文件之间的一致性、计数、因子分解，并逐命中独立重算。
- 未重跑 `sub/even-case/scan2.py`（n≤2·10⁶ 扫描），但重跑了其上的 `recheck_cands.py`；未重跑 th-even 的 n≤10⁷ 扫描与 n≤20000 的 91 个通过者的全奇素因子检查（仅抽查）。
- 未调用 ProofMesh API，未核验 ProofMesh 节点/租约/平台状态（任务禁止）。
- 未独立检索文献；公开状态与文献结论（McIntosh 到 10⁹、Wolstenholme 素数、OEIS/TheoremDB 状态等）仅视为转述，见 §8。

---

## 2. 独立方法与可复现文件

所有脚本只写本目录；运行命令均在 `D:\数学\.pm\lead\work_2c7\sub2\th-audit\` 下执行（`py -3.11`）。

| 文件 | 作用 | 结果 |
|---|---|---|
| `padic_binom.py` | **自写** p-adic 二项式引擎：`n!_p = ∏_{j≥0} U(⌊n/p^j⌋)`，`U(N) = U(p^e)^{⌊N/p^e⌋} · U(N mod p^e)`，`U(p^e)` 为 1..p^e 中 p∤i 的乘积；numba 前缀扫描一次算一批 `C(n,k) mod p^e`；不取任何可被 p 整除的数的逆元。**不依赖** lead 的 `modbin.py` 或 `granville.py`。 | 与 `math.comb` 对拍：p∈{2,3,5,7,11,19,31,59,149}、e=1..4、每组 17 对（含随机与边界）**全部通过**（`ALL OK`，约 9 s）；n≤4000 时另比对精确 p-adic 赋值 |
| `verify_counterexamples.py` → `counterexamples_check.txt` | 复核 P/P′/P″ 四个反例 + q=29 命中 + 3 个含 3 奇数命中 | 全部通过（§3、§4.2、§4.5） |
| `verify_hits.py` → `hits_check.txt` / `hits_check.json` / `hits_check_stdout.txt` | **388 快照**：368 条（`hit_analysis.json` 当时内容）+ 20 条（`unified_results.json`）的逐项复核 | 37.8 s；因式分解/光滑/奇偶/3-free 失配 0；`C mod q³=3` 全部通过；`v_q` 发现 q=127 异常；首败分布与报告一致 |
| （追加脚本，内联运行） | q=151 的 29 条：因子分解、光滑、奇偶、3-free、mod 151³/151⁴、v₂(C(3n,n)−3)、奇命中的局部 `C(3M,M) mod r³` | 全部通过（§4.6）；已写入 `snapshot_0851/hit_analysis.json` 之后逐项核对 |
| （追加脚本，内联运行） | q=127 异常的两套独立确认：`PadicEngine(127,4)` 与自写 **Granville 4-窗口公式**（先以 q=19 m1→27439、q=59 m4→8009784 自检） | 两者均给 `C(3m,m) ≡ 3 mod 127⁴`（§4.2） |
| `verify_g.py` | 独立复算 `g(p,m)=v_p(C(3pm,pm)−3)` 分布（p=5,7,11,13） | 与报告一致（§7） |
| `leancheck/P3_audit.lean`、`PowTwo_audit.lean` | 原文件副本（不改原文件），仅在 `P3_audit.lean` 末尾追加 `#print axioms` | 重编译 RC=0；公理见 §5 |
| `leancheck/PrimePower_audit.out`、`PrimePowerNative_audit.out` | 直接重编译 `sub/lean-pp/PrimePower*.lean` 的输出 | 均 RC=0；公理见 §5.3 |
| `snapshot_0851/` | 08:51 被审文件快照 + `SHA256SUMS.txt` | 见 §1.3 |

> 说明：`PadicEngine(p,e)` 的表长为 `p^e`；本审计用到的最大表为 `127^4 = 260,144,641`（numma 前缀扫描约 5–6 s）、`149^4 = 493,?`（约 6 s）。对 q=127 的 `mod 127^5` 表长 33,038,369,407，直接乘积 O(m)（m≈3.6×10¹⁷）也不可行，故 `v_127` 的精确值未算（只需 ≥4 已足以推翻“=3”）。

---

## 3. P / P′ / P″ 反例的独立复核

全部用 `padic_binom.py` 重算；`math.comb` 对拍内核已先通过。下表中 `C mod q³`、`mod q⁴` 均为独立引擎输出，且检查了 `q ∤ m`、`q-光滑`、`q 进制无进位`（等价于 `v_q(C)=0`，由 `C mod q³=3` 亦直接可见）。

| 命题 | q | m | 分解 | 奇偶 / 3-free | q 进制位（低位→高位） | m mod q | C mod q³ | C mod q⁴ | v_q(C−3) |
|---|---:|---|---|---|---|---:|---:|---|---:|
| P | 19 | 2681754075 | 3⁷·5²·7³·11·13 | 奇；3∣m | [6,12,4,1,1,0,0,3] | 6 | 3 | 27439 = 3+4·19³ | **3** |
| P | 19 | 1473154452000000 | 2⁸·3¹⁴·5⁶·7·11 | 偶；3∣m | [5,12,5,5,5,2,4,0,5,5,12,12] | 5 | 3 | 123465 = 3+18·19³ | **3** |
| P′ | 31 | 819760912156590080 | 2¹⁹·5·17²·19⁶·23 | 偶；3-free | [3,5,8,8,4,6,16,15,0,5,8,1,1] | 3 | 3 | 417077 = 3+14·31³ | **3** |
| P″ | 59 | 2242702526034641 | 11²·23⁴·31²·41³ | 奇；3-free | [7,0,38,6,1,8,10,16,15] | 7 | 3 | 8009784 = 3+39·59³ | **3** |
| （q≤47 附加） | 29 | 22039290 | 2·3⁴·5·7·13²·23 | 偶；3∣m | — | — | 3 | 9901937 = 3+14·29⁴（mod 29⁵） | **4** |

- 四个命题反例的全部数字（分解乘积、素因子均 <q、q∤m、进制位、`C mod q³`、`mod q⁴`、`v_q=3`）与 `FINAL_REPORT.md` 第 80–90 行、`P_BRIEF.md`、`sub2/P_THEORY_BRIEF.md`、`sub2/p-granville/REPORT.md` 一致。
- 反例 m1、m2、m3、m4 的进制位与 `q` 进制无进位均已独立验证（`counterexamples_check.txt`）。
- **q=29 命中 `m=22039290`**：`C(3m,m) mod 29⁴ = 3`，`mod 29⁵ = 9901937 = 3+14·29⁴`，故 `v_29(C−3)=4` 精确（细节见 `counterexamples_check.txt`）。**这是第二个“v_q≠3”的命中**；`FINAL_REPORT.md` 第 94 行只列清单未写 v，但 `P_BRIEF.md` 第 57 行“其它命中…均…v_q(C−3)=3”把它包含在内，属错误（§6 H1）。
- 三个含 3 的奇数命中（q=19 m1、q=37 `4662417009483`、q=43 `622200333092751`）的 `n=qm` 处直接算得 `v₃(C(3n,n)−3)=1`，分别小于 `3v₃(n)=21, 6, 9`（用 mod 3²/3³ 即足）；与报告一致。
- 附带确认：q=59 奇数且 3-free 命中 m4 的 `n=59m=132319449036043819` 在各素因子处的局部值 `r=11: 0, 23: 0, 31: 1984, 41: 0, 59: 3`，首败 r=11（a=2，`3a=6`），与报告一致。
- 注：m1、m2 的 `n=19m` 因 3∣m 在 p=3 失败；m3、m4 及 q≤47 的偶数命中在 p=2 失败；这些反例都**不是**主猜想反例。P/P′/P″ 被反驳的结论本身完全成立。

---

## 4. 局部命中统计复核

### 4.1 计数与结构（388 / 397 / 417）

| 数据集 | q 范围 | 偶数 | 奇数 | 奇且 3-free | 3-free 总数 | 总命中 |
|---|---|---:|---:|---:|---:|---:|
| 368 条（`hit_analysis.json` 原内容，q=53..149） | 53..149 | 287 | 81 | 81 | 368 | 368 |
| q≤47 的 20 个（`p-general-search/unified_results.json`） | 19..47 | 17 | 3 | 0 | 1 | 20 |
| **388 快照**（368+20） | 19..149 | 304 | 84 | 81 | 369 | 388 |
| q=151 追加 | 151 | 26 | 3 | 3 | 29 | 29 |
| **397 当前**（`hit_analysis.json` 08:50:52） | 53..151 | 313 | 84 | 84 | 397 | 397 |
| **417 当前报告合计**（397+20） | 19..151 | 330 | 87 | 84 | 398 | 417 |

- 逐 q 计数（368）：q=53:1、59:3、61:3、67:4、71:5、73:11、79:13、83:10、89:7、97:10、101:12、103:16、107:26、109:34、113:33、127:49、131:43、137:51、139:22、149:15；q=151 追加 29。与报告、`summary_q53_151.json`（总 397，奇 84，与 `hit_analysis.json` 逐 m 比对 0 失配）、raw per-q JSON 全部一致。
- q≤47 的 20 个逐 q：q=19:2、29:1、31:1、37:3、41:4、43:5、47:4；其中奇数为 q=19 的 m1、q=37 的 4662417009483、q=43 的 622200333092751（均含 3）；3-free 的只有 q=31 的偶数 m3。
- 与 `unified_results.json` 和 `summary_q53_149.json` 的交叉核对 0 失配；q=83 现有两个文件（`q83_L10_tf.json` 与 `q83_L10_tf_fixed.json`）内容一致（候选 8,332,839，命中 10 个相同），历史 buggy 文件未保留，旧“少计 19,035”的说法无法复核（§6 M12）。

### 4.2 【HIGH】`v_q` 纠错：397 个命中不是全部 `v_q(C−3)=3`

#### 4.2.1 反例（q=127）

```
q   = 127 （素数）
m   = 357711268049422346
    = 2 · 59 · 61 · 71 · 73 · 83² · 109 · 113²
n   = q·m = 45429331042276637942
性质：偶、3-free、127-光滑、127∤m；m mod 2=0，m mod 3=2
m  的 127 进制位（低位→高位）：[37, 17, 0, 72, 72, 15, 36, 36, 5]
2m 的 127 进制位（低位→高位）：[74, 34, 0, 17, 18, 31, 72, 72, 10]
逐位 m_i + (2m)_i = [111, 51, 0, 89, 90, 46, 108, 108, 15]，全部 < 127 → 无进位
```

- **方法 A**：`PadicEngine(127, 4)`：`C(3m,m) mod 127³ = 3`，`C(3m,m) mod 127⁴ = 3`。
- **方法 B（独立）**：自写 Granville 4-窗口公式（无进位时 `C(n,k) ≡ ∏_j (N_j!)_q/((K_j!)_q(R_j!)_q) mod q⁴`，`e_0=0` 故符号 +1；4 位窗口的去进位已正确处理）。先自检：q=19 m1 → 27439、q=59 m4 → 8009784（均与已有结果一致）；对 q=127 该 m 得 `C(3m,m) mod 127⁴ = 3`。
- 结论：`v_127(C(3m,m)−3) ≥ 4`。精确值未计算（`127⁵ = 33,038,369,407`，prefix 表 O(p⁵) 不可行；直接乘积 O(m)≈3.6×10¹⁷ 亦不可行）。**≥4 已足以推翻“=3”。**
- 该命中在 `q127_L9_tf.json` 的 49 个命中内，`hit_analysis.json` 对应记录：`verify_C_mod_q3_modbin: 3`、`verify_ok: true`、`verdict: "fails at r=2"`、`failing_primes: [2,59,61,71,73,83,109,113]`。它的首败素因子确为 2（`a₂=1`，直接 `v₂(C(3n,n)−3)=0 < 3`）；**v_127≥4 不改变失败结论**。
- 出现原因：报告/脚本的“精确 v_q=3”字样基于 **mod q³ = 3**（只能推出 v_q≥3）与对 q=53,59,61（7 个命中）及 q≤47 一部分命中的 **mod q⁴** 检查；在 q=67..151 的批量扫描中没有对 q⁴/v_q 做系统检查，`hit_analysis.json` 也没有 `v_q`/`q⁴` 字段。

#### 4.2.2 第二个例外（q=29，属于 q≤47 的 20 个）

- `q=29, m=22039290 = 2·3⁴·5·7·13²·23`：`C(3m,m) mod 29⁴ = 3`，`mod 29⁵ ≠ 3` ⇒ **`v_29(C−3)=4` 精确**。
- `FINAL_REPORT.md` 第 94 行对 20 个只列清单未写 v（可接受）；但 `P_BRIEF.md` 第 57 行“其它命中（p-general-search 报告，均 modbin+granville 双验、v_q(C−3)=3）”包含 q=29，错误。

#### 4.2.3 正确统计

| 数据集 | exact `v_q(C−3)=3` | `v_q≥4` | 例外 |
|---|---:|---:|---|
| 368（q=53..149） | 367 | 1 | q=127 `357711268049422346`（≥4） |
| 20（q≤47） | 19 | 1 | q=29 `22039290`（=4） |
| **388** | **386** | **2** | 同上 |
| **397** | **396** | **1** | q=127（≥4） |
| **417** | **415** | **2** | q=127（≥4）、q=29（=4） |

- 建议措辞（FINAL_REPORT:95、P_BRIEF:8）：改为“q=53..151 的 397 个 3-free 命中均满足 `C(3m,m)≡3 mod q³`；其中 396 个的 `v_q(C−3)=3`，q=127 的 `m=357711268049422346` 有 `v_127(C−3)≥4`（精确值未算）”。
- 建议 `hit_analysis.json`/`analyze_hits.py` 增加 `v_q_cap4`（或 `C_mod_q4`、`v_q_exact_or_ge4`）字段；至少对 `verify_C_mod_q3_modbin=3` 的命中统一算 mod q⁴（q≤149 时 q⁴ ≤ 4.93×10⁸，表方法可行；q=151 时 151⁴=5.2×10⁸，也可行），避免同类错误。
- 说明：**“q³ 命中”判据不受影响**——所有 397（及 417）个 `C≡3 mod q³` 均复核通过。

### 4.3 因式分解、光滑性、奇偶、3-free

- 388 快照 388 个命中：独立试除分解（乘回 m、余 1、素因子均 <q、q∤m）、奇偶、3-free 与记录比对 **0 失配**。
- q=151 的 29 个：同样独立复核 **0 失配**。
- 合计 417 个的 `factorization`、`is_odd`、`three_free`、`odd_and_three_free` 字段全部与独立计算一致。
- 20 个 q≤47 命中：3-free 仅 q=31 的 m3；其余 19 个含 3（含 3 个奇数）。
- 368/397 的 3-free 是搜索模式 `tf` 的构造性结果（只枚举 3∤m），独立分解也确认全部 3∤m。

### 4.4 逐素因子首败分布（`n=qm`）

**388 快照**（304 偶 + 84 奇）：

| 首败素因子 | 个数 | 说明 |
|---|---:|---|
| r=2 | 304 | 全部偶数；直接 `v₂(C(3n,n)−3)=0 < 3a₂` |
| r=3 | 3 | 奇数且 3∣m：q=19 m1、q=37 4662417009483、q=43 622200333092751；`v₃=1` |
| r=5 | 43 | 奇数 3-free |
| r=7 | 14 | 同上 |
| r=11 | 14 | 同上（含 q=59 m4 特例，a=2） |
| r=13 | 4 | 同上 |
| r=17 | 2 | 同上 |
| r=19 | 1 | 同上 |
| r=23 | 1 | 同上 |
| r=37 | 1 | 同上 |
| r=41 | 1 | 同上 |
| 合计 | 388 | 全部失败 |

**397 当前**（313 偶 + 84 奇）：

| 首败素因子 | r=2 | r=5 | r=7 | r=11 | r=13 | r=17 | r=19 | r=23 | r=37 | r=41 | 合计 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 个数 | 313 | 45 | 14 | 15 | 4 | 2 | 1 | 1 | 1 | 1 | 397 |

**417 当前合计**（330 偶 + 87 奇）：

- 330 偶：r=2 首败（`v₂(C−3)=0`；已验证 330 个全部 `C(3n,n)≡0 mod 8`，故 `v₂=0`；且 313 个的 `v₂(C(3N,N))` 分布为 `{5:1, 7:1, 10:2, ≥12:309}`，最小值 5，与 th-general 的“≥5”一致）。
- 3 个含 3 奇数：r=3 首败，`v₃=1`。
- 84 个奇数 3-free：r=5:45、r=7:14、r=11:15、r=13:4、r=17:2、r=19:1、r=23:1、r=37:1、r=41:1，合计 84。
- **无任何命中通过全部素因子**：所有 417 个都有 `failing_primes` 非空；`verdict` 分布与首败一致（08:50:52 版 `hit_analysis.json`：`fails at r=2`:313、`r=5`:45、`r=7`:14、`r=11`:15、`r=13`:4、`r=17`:2、`r=19`:1、`r=23`:1、`r=37`:1、`r=41`:1；合计 397）。
- 抽查/复核的特例：
  - q=127 `m=34730601078201233`（奇 3-free，n=127m）首败 r=19：`19²‖m`，`M=m/19²=96206651186153`，`C(3M,M) mod 19³ = 0 ≠ 3`（已用独立引擎复算；`3a=6`），`C(3m,m) mod 127³ = 3`；与 `local_checks` 一致。
  - q=149 四个奇命中首败分别 5、5、7、13（m=214812909106705→5；11933545908079775→5；45688005961971821→7；26503281097149233→13）；q=101 `m=522365297` 首败 r=37；均与记录一致。
  - q=71 `m=5289418737997625` 首败 r=5（a=3，`C(3M,M) mod 5³=0≠3`）；q=73 `m=6976184777375` 首败 r=5；q=101 `m=522365297` 首败 r=37；与 `hit_analysis.json` 的 `local_checks` 一致。q=71 的另一奇数命中 `m=460581539004168725` 也首败 r=5（a=2，`C(3M,M) mod 5³=0`）。
  - r=11 首败的奇数命中示例：q=79 `m=5541729753148303`（a=1，`C(3M,M) mod 11³=0`）、q=83 `m=180542471999087`（a=2）、q=131 的 4 个、q=137 的 3 个、q=139 的 2 个、q=151 `m=6450962326325737`（a=3，`C(3M,M) mod 11³=0`）；均已复算局部值 0，与 `failing_primes` 首项 11 一致。
- `local_checks` 数值（r≥5）与记录逐项核对一致（如 q=59 m4 的 r=11/23/31/41 值 0/0/1984/0；q=151 三奇数的 r=5/5/11 及中间素因子 41:35301、61:160003、73:351714 等均与记录一致）。
- 说明：对 r≥5，`C(3M,M) mod r³ = 3` 是 `r^{3a} ∣ C(3n,n)−3` 的必要条件（a=1 时充要；a≥2 时由一步 Ljunggren 归约到 `C(3M,M) mod r^{3a}`，而 mod r³ 只是必要条件）。当记录给出 `C(3M,M) mod r³ ≠ 3` 时，确证 `v_r(C−3)<3≤3a`，失败判定严格；本审计对首败素因子逐一用独立引擎复算了该局部值，全部一致。所有首败处的判定都符合“本地值 ≠3”（r=2、r=3 除外，见 §4.8）。

### 4.5 q≤47 的 20 个命中

- 与 `p-general-search/unified_results.json` 逐项一致：q=19:2、29:1、31:1、37:3、41:4、43:5、47:4。
- 逐一验证 `C(3m,m) mod q³=3`（q=19,29,31,37,41,43,47；用自写引擎）全部通过；mod q⁴ 给出 19 个 exact v=3、q=29 为 v=4。
- 17 个偶数首败 r=2（`v₂(C(3n,n)−3)=0`，直接算得）；3 个奇数首败 r=3（`v₃=1`）；无升级。
- 其中奇数且 3-free 的命中：**0 个**（仅 q=31 是 3-free，但为偶数）。
- 与 `p-main-counterexample/REPORT.md` 的范围差异：该报告只独立复核了 15 个早期命中（q=19..47 中的 15 个），20 个的完整清单在 `p-general-search/unified_results.json`；FINAL_REPORT:156 的索引把“20 个逐素因子升级检查”归于 `p-main-counterexample/REPORT.md` 不准确（§6 M9）。

### 4.6 q=151 追加的 29 个命中（审计期间新增，已单独审计）

- 源文件 `q151_L8_tf.json`：`q=151, L=8, mode=tf`，`candidates=103,042,422`，`cand_odd=24,423,548`，`n_hits=29`（26 偶 + 3 奇），与 `summary_q53_151.json` 和 `hit_analysis.json` 的 29 条逐 m 一致。
- 独立复核 29 个：分解/光滑/奇偶/3-free 0 失配；`C(3m,m) mod 151³=3` 全部通过；`mod 151⁴` 全部 ≠3 ⇒ **29 个全部 exact `v_151=3`**（无异常）；`hit_analysis.json` 无 q⁴ 字段，此项为本审计独立计算。
- 26 个偶数：直接 `v₂(C(3n,n)−3)=0`（全部，独立算得），首败 r=2。
- 3 个奇数（3-free）：
  - `397473635776945` → 首败 r=5（`C(3M,M) mod 5³=0`；n/5 的 M）；
  - `8055183680839625` → 首败 r=5；
  - `6450962326325737` → 首败 r=11（`C(3M,M) mod 11³=0`）。
  与 `hit_analysis.json`/报告一致。其余素因子局部值亦逐项对照一致（如 `8055183680839625` 在 r=41 处 `35301`，r=47 处 0，等）。
- 结论：q=151 追加不改变任何统计结论，也不引入新的 v_q 异常（29 个全 v=3）。

### 4.7 q=83 计数

- 现存 `q83_L10_tf.json` 与 `q83_L10_tf_fixed.json` 的 `candidates=8,332,839`、`cand_odd=1,574,650`、`hits`（10 个）完全相同；与 `summary_q53_149.json`、`hit_analysis.json` 一致。旧 buggy 文件未保留，故“曾少计 19,035 个候选/命中”无法复核；对结论无影响。

### 4.8 关于 r=2 / r=3 的局部检查方法（旧误用与 08:50 修复）

- 旧版 `analyze_hits.py`/`hit_analysis.json` 与 `p-pfree-search/REPORT.md` 对 r=2 也使用“`C(3M,M) mod 8 = 3`”作为必要条件；这是把 r≥5 的 Jacobsthal 形式误用到 r=2。r=2 的正确关系（th-general §3）：对 `n=2^a N`（N 奇，a≥1），`C(3n,n) ≡ 5·C(3N,N) mod 8`；故 `8 ∣ C(3n,n)−3 ⇔ C(3N,N) ≡ 7 mod 8`，而不是 ≡3。r=3 也没有 ≡3 的简单形式。
- **08:50:52 重跑后的 `hit_analysis.json` 已修复**：r=2 的 `local_checks` 改为直接精确 `v₂(C(3n,n)−3)`（字段 `v_r_C_minus_3`，313 个全部为 0，`pass_necessary=false`，`note` 注明正确的 mod 8 提升），不再把 mod 8≡3 当必要条件。本审计确认 313 条新记录全部采用精确 v₂，结论正确。
- **但 `p-pfree-search/REPORT.md`（08:39）文字未同步**：第 137–138 行仍写“另用必要条件 `C(3M,M) mod 2³`…全部为 0 ≠ 3，同样直接给出 `v₂(C−3)<3≤3a₂` 的失败证书”，第 140–141 行“对每个素幂 r^a‖n…`C(3M,M) mod r³`；a=1 时由提升公式这是充要条件”也未排除 r=2（及 r=3）。数值上 0 mod 8 同时 ≠3 与 ≠7，故 330 个偶命中的结论本身正确（且已由直接 v₂=0 严格确认）；但方法陈述应改为“r=2 直接算真实 `v₂(C−3)`（或检验修正条件 `C(3N,N)≡7 mod 8`）”，并把“a=1 充要”限制到 r≥5。

### 4.9 搜索完整性边界（“已知/共找到 417 个”应加范围）

- q=53..151：只搜索了 3-free（`tf`）模式；**含 3 的对照未搜**；q=139、149、151 因 `q⁹ > 2⁶⁴` 只到 L=8（q=53..137 到 L=9/10/11，见 raw JSON），L=9 未搜；**q≥157 完全未搜**。
- q≤47：20 个命中来自 `p-general-search` 的有限盒搜索（不同 q 的范围不同，见其 REPORT）；3-free 定向搜索在 q=5..23 到较大指数、q=29..47 到有限盒（p-main-counterexample §1），并非无限范围。
- 因此“已知 417 个局部命中/共找到 417 个”只能理解为“**已完成搜索范围内**的命中”；不能排除更大范围（q≥157、q=139/149/151 的 L≥9、q≥53 含 3 的 m）存在更多命中。报告的 FINAL_REPORT:175、177 与 P_BRIEF:12 已承认部分未完成，但正文“已知/共找到”措辞建议统一加限定语。

---

## 5. Lean 审计

### 5.1 `sub/lean-p3/P3.lean`

- 257 行；SHA256 `a401a593c25ef885f14d8382c5fd5a5d86a064fce7a87aaef0c31903e6419fcb`；与 `github_repo/原始文件/lean/P3.lean` 一致。
- 令牌扫描：无 `sorry`、`axiom`、`admit`、`native_decide`（也无 `#print axioms`）。
- 审计副本 `leancheck/P3_audit.lean` = 原文件 + 末尾两行 `#print axioms LeanP3.three_dvd_not_pow_three_not_dvd`、`#print axioms LeanP3.choose_reduce_pow_mul_mod3`；用 `bash /d/数学/.pm/lead/lean.sh … 400` 重编译：
  - 多次调用均先遇环境级 transient `failed to read file '…/*.olean'`（Mathlib/Lean 标准库文件的 Windows 读取抖动，lead 的 `lean.sh` 单次调用内部自带 3 次重试）；最终一轮的第 3 次尝试 **RC=0**。
  - 输出只有 `ring_nf` 建议信息（与 lead 原 `sub/lean-p3/out.log` 的 299 字节一致），无 error、无 sorry。
  - 公理：两个定理均为 `[propext, Classical.choice, Quot.sound]`。`leancheck/P3_audit.out` 保存完整输出。
- 已形式化定理：`three_dvd_not_pow_three_not_dvd : 3 ∣ n → n ≠ 0 → (¬ ∃ e, n = 3^e) → ¬ n^3 ∣ Nat.choose (3*n) n − 3`（即“含因子 3 且非 3 的幂的 n 全部排除”）。
- **未形式化部分**：`n = 3^e`（e≥2）。数学证明见 `sub/lean-p3/REPORT.md §4`（`A_e = C(3^{e+1}−1, 3^e−1) = ∏_{i=1}^{2·3^e}(1−3^{e+1}/i)`，按 v₃(i) 分组 `A_e = ∏_{k=0}^e P_k`，`P_0=1, P_1=28, P_2≡1 mod 81, P_k≡1 mod 81 (k≥3)`，故 `A_e≡28 mod 81`，`v₃(A_e−1)=3`，`v₃(C(3n,n)−3)=1+3=4<3e`）。本审计独立数值核对 `A_e mod 81 = 28`（e=1..8）、`P_0..P_4 mod 81 = 1,28,1,1,1`、`v₃(C(3n,n)−3)=4`（e=1..8）。**因此 p=3 分支在数学上是完整的**（P3.lean 覆盖 3∣n 非 3 的幂；`3^e` 由上述初等乘积论证覆盖），唯一缺口是 `3^e` 分支未在 Lean 中形式化；也不需要 `sub/granville/REPORT.md §2.4` 的 `R₃` 窗口路线。

### 5.2 `sub/lean-pp/PowTwo.lean`

- 377 行；SHA256 `73925ae6a6147529c8b21534de2cc0d022a2bd9bc0c255c08982b8f3182a0d09`；与 `github_repo/原始文件/lean/PowTwo.lean` 一致。
- 令牌扫描：无 `sorry`/`axiom`/`admit`/`native_decide`；末尾有 3 行 `#print axioms`（原文件自带）。
- 重编译（原文件即含 `#print axioms`）：**RC=0**（一次 transient olean 读失败后由 `lean.sh` 重试成功）；唯一警告为第 163 行未使用变量 `ha`（不影响证明）；公理：
  - `LeanPP.choose_three_pow_two_mod_eight`：`[propext, Classical.choice, Quot.sound]`
  - `LeanPP.not_dvd_choose_sub_three_of_pow_two`：同上
  - `LeanPP.not_modEq_choose_three_of_pow_two`：同上
- 结论：`a ≥ 1 → ¬ Nat.ModEq ((2^a)^3) (C(3·2^a,2^a)) 3`（先证 `C(3·2^a,2^a) ≡ 7 mod 8`）已完全形式化，无 sorry/无 trustCompiler。`leancheck/PowTwo_audit.out` 保存输出。

> 这两个 Lean 文件证明的是两个特殊分支（3 的倍数非 3 的幂；2 的幂），**不是**一般合数情形；报告没有把它们夸大为完整证明（除 p=3 措辞问题，见 §6 M8）。

### 5.3 【MEDIUM】`PrimePower*.lean` 的真实状态（FINAL_REPORT:128 错误）

| 文件 | 内容 | 编译日志/本审计重编译 | 公理 | 备注 |
|---|---|---|---|---|
| `sub/lean-pp/PrimePower.lean`（913 字节） | 纯 kernel `decide` 证 `¬ (5²)³ ∣ C(75,25)−3` 及 `¬ ModEq (5²)³ C 3`（p=5,e=2 的小情形） | 原 `compile_primepower.log`（110 字节）存在；本审计重编译 **RC=0**（`leancheck/PrimePower_audit.out`） | `[propext]`（**无** native_decide、无 sorry） | **kernel-safe 的小情形证书** |
| `sub/lean-pp/PrimePowerNative.lean`（1238 字节） | 对 p=7,e=2、p=5,e=3、p=11,e=2 用 `native_decide` 验证类似不等式 | 原 `compile_native.log`（331 字节）；本审计重编译 **RC=0** | 含 `_native.native_decide.ax_*`（`Lean.trustCompiler`） | 仅计算证据，**非 kernel-safe**；文件头亦自述“不建议直接交 ProofMesh” |
| 一般 `p^e`（p≥5, e≥2） | `p^{3e} ∤ C(3p^e,p^e)−3` | — | — | **未形式化**（数学上亦等价于“不存在素数 p 使 v_p(C(3p,p)−3)≥6”的公开难题，见 `sub/wolstenholme/REPORT.md` §3.5） |

- 因此 FINAL_REPORT:128 的“未完成/空日志 | 素数幂 p^e 分支未完成，无编译通过证书”应改为例如：
  > `PrimePower.lean`：RC=0，纯 kernel `decide`，公理仅 propext，证 p=5,e=2 小情形；`PrimePowerNative.lean`：RC=0 但依赖 `native_decide`（trustCompiler），仅为 p=7,e=2；p=5,e=3；p=11,e=2 的计算证据；一般 p^e 未形式化（数学上亦未证明）。
- 另：FINAL_REPORT §3 表（第 122–128 行）的其它行（P3、PowTwo、Check.lean）经核对属实；`Check.lean` 为 rc=1 的 API 探查，报告已注明可忽略。

---

## 6. 报告陈述问题清单

按严重度排列。行号均指 **08:51 快照**（`snapshot_0851/` 内同名文件），如后续被修改请以快照重新定位。

| 编号 | 级别 | 位置 | 现陈述（摘要） | 问题 | 建议修正 |
|---|---|---|---|---|---|
| H1 | **HIGH** | `FINAL_REPORT.md:95`；`P_BRIEF.md:8`；`sub2/p-pfree-search/REPORT.md:43`；`P_BRIEF.md:57`；旧版 `FINAL_REPORT:95`、旧 `P_BRIEF:8` | “397 个…全部 `v_q(C−3)=3`”；“其它命中…`v_q(C−3)=3`” | **假**：q=127 `m=357711268049422346` 有 `v_127≥4`；q=29 `m=22039290` 有 `v_29=4`。依据只到 mod q³（q=29 处曾算 q⁴ 但未写进总结；“全部”把 q=29 也涵盖） | 改为“均满足 `C(3m,m)≡3 mod q³`；其中 396 个（397 中）exact v=3，q=127…有 v≥4；q=29 命中 v=4”；详见 §4.2；p-pfree REPORT:43 删除“全部 `v_q=3`”并注明 q=127 例外 |
| M1 | MEDIUM | `FINAL_REPORT.md:96` | “其余 83 个奇数且 3-free 命中首败于 r=5（45）、r=7（14）、r=11（15）、r=13（4）、r=17（2）、r=19（1）、r=23（1）、r=37（1）、r=41（1）” | 所列之和为 84 ≠ 83；q=59 已在前面单独列出并计入 84 个的 r=11，故“其余 83 个”里 r=11 应为 **14**（45+14+14+4+2+1+1+1+1=83）；或删“其余”改“84 个…r=11（15）”。P_BRIEF:9 的 84 个版本正确 | 改“其余 83 个…r=11（14 个）”；或统一用 84 个、r=11=15 |
| M2 | MEDIUM | `FINAL_REPORT.md:128` | `PrimePower*.lean` 未完成/空日志，无编译通过证书 | 假：PrimePower.lean RC=0（kernel `decide`，公理 [propext]）；PrimePowerNative.lean RC=0（native_decide，非 kernel-safe）；仅一般 p^e 未形式化 | 按 §5.3 改写该行；并保留“一般 p^e 未形式化（数学亦未证）” |
| M3 | MEDIUM | `P_BRIEF.md:11`；`sub2/P_THEORY_BRIEF.md:23` | “若误用 ≡3，会得到 `v₂(C−3)=2` 的**假失败证书（如 n=4）**” | 例子错位：n=4 是“错误条件（C(3,1)=3）通过、但实际失败（C(12,4)=495≡7 mod 8，C−3≡4，v₂=2<6）”；真正的“被错判失败但实际通过”是 **n=274**（C(411,137)≡7 被错判失败，而 C(822,274)≡3 mod 8，v₂=3=3a）。FINAL_REPORT:108 的写法正确 | 把“（如 n=4）”改为“（如 n=274）”，或照抄 FINAL_REPORT:108 的两例对照；th-general §3 原文正确 |
| M4 | MEDIUM | `P_BRIEF.md:10` | “但 n=274 在 137 处失败，且**这些偶数不是主猜想反例**” | 过强：无穷族 `n_k=2(2^k+9)` 只对 k=7..13 及 n≤20000 的 91 个通过者检验了奇素因子；一般 k 的奇素因子行为未证（th-even:308 明言不在证明范围；FINAL_REPORT:109 与 P_THEORY_BRIEF:36 已如实注明）。n=274 确实在 137 处失败（已复核） | 改为“已检验的 k=7..13 成员（及 n≤20000 的 91 个通过者）不是主猜想反例；一般 k 未证” |
| M5 | MEDIUM | `FINAL_REPORT.md:48` 括注 | `C(3p^e,p^e) ≡ C(3p,p) (mod p^6) 对 e≥2（仅 m=1；一般 m>1 不成立）` | 易误读。该式本身只涉及 m=1，成立；对一般 m 的正确同余是 `C(3p^e m,p^e m) ≡ C(3pm,pm) mod p^{3e}`（e≥2 含 mod p⁶），由 Jacobsthal 对 p≥5、p∤m 成立（a=3p^{e−1}m,b=p^{e−1}m，模 p^{3+3(e−1)}）。真正不成立的是 `C(3p^e m,p^e m)≡C(3m,m) mod p^{3e}`（下一句已写，反例 p=5,e=2,m=1：v₅ 差=3<6，已复核）。“一般 m>1 不成立”若指“把右端写成 C(3p,p)”才成立（反例 p=5,e=2,m=2：C(150,50)≡13765≠3003≡C(15,5) mod 5⁶） | 改为：“`C(3p^e m,p^e m) ≡ C(3pm,pm) (mod p^{3e})` 对 p≥5、p∤m、e≥1（Jacobsthal，数值 mod p⁶ 已验证）；取 m=1 得 `C(3p^e,p^e)≡C(3p,p) mod p⁶`。注意右端不能写成 C(3p,p)（m>1 时不成立），更不能写成 C(3m,m) 的 mod p^{3e} 形式” |
| M6 | MEDIUM（文档一致性） | `sub2/p-pfree-search/REPORT.md:137–138, 140–141, 44` | 仍以 `C(3M,M) mod 2³ = 0 ≠ 3` 作为 r=2 “必要条件”的独立复核；“对每个素幂 r^a‖n…a=1 时由提升公式这是充要条件” | 旧错误判据的残留。`hit_analysis.json`/`analyze_hits.py` 已于 08:50:52 改为直接精确 v₂（正确）；REPORT 正文未同步；且“a=1 充要”对 r=2、r=3 不成立（应限 r≥5） | 更新该段：r=2 用直接 `v₂(C−3)`（或修正条件 `C(3N,N)≡7 mod 8`）；“充要/a=1”限定 r≥5；r=3 直接 p-adic |
| M7 | LOW | `FINAL_REPORT.md:106` | “如 m=549：`a=1..5` 为 2,5,14,8,8,…” | off-by-one：实际 a=0..6 为 [2,5,14,8,8,8,8]；a=1..5 应为 **5,14,8,8,8**。even-case REPORT:58 的序列从 a=0 起（且其 a=2 得 14 与 a=1.. 说法一致要看起点） | 改“a=0..4 为 2,5,14,8,8”或“a=1..5 为 5,14,8,8,8” |
| M8 | LOW | `FINAL_REPORT.md:66,68` vs `P_BRIEF.md:71` | 第 66 行“数值 e≤7”；第 68 行“完整初等证明措辞偏强（p-audit 审计）”；P_BRIEF“p=3 分支完整初等证明” | 自相矛盾且低估：`3^e` 分支有完整初等证明（`lean-p3/REPORT.md §4` 的 `A_e≡28 mod 81` 论证，本审计核到 e≤8 且论证对全体 e 成立）；第 68 行说的是 `R₃` 窗口路线，但该路线并非必需；实际唯一缺口是 Lean 未形式化 `3^e` | 统一为：“p=3 分支数学上完整：m>1 由 `P3.lean` 形式化，n=3^e 由 `A_e≡28 mod 81` 初等乘积论证（`lean-p3 REPORT §4`；未形式化；数值 e≤8 核对）；`R₃` 窗口路线可省” |
| M9 | LOW | `FINAL_REPORT.md:156` | 索引称 `p-main-counterexample/REPORT.md`：“q≤47 的 20 个命中逐素因子升级检查” | 该报告实际只覆盖 **15 个**早期命中（q=19..47 的 15 个，见其 §0/§2）；20 个的完整清单在 `p-general-search/unified_results.json`。且“无奇数且 3-free 命中”仅限 q≤47（q=59 m4 及 q=53..151 的 84 个奇数 3-free 已反驳全局版） | 改索引：`p-main-counterexample`：15 个（q=19..47）逐素因子检查；20 个完整清单见 `p-general-search/unified_results.json`；注明“无奇数且 3-free”仅限 q≤47 范围 |
| M10 | LOW | `FINAL_REPORT.md:60` | g 分布只给 p=5（m≤200000）、p=7（m≤80000）范围，p=11/13 只说“最大 3” | p=11、p=13 的范围（m≤40000 / m≤5000，11∤m / 13∤m）未写 | 补上范围（与 `granville/REPORT.md §5` 一致） |
| M11 | LOW | `FINAL_REPORT.md:6,93,95`、`P_BRIEF.md:8,13`、`P_THEORY_BRIEF.md:33` | “精确自动机搜索共找到 417 个局部命中”“已知 417 个”“共找到” | 非全局穷尽：q=53..151 只搜 3-free（含 3 的未搜）；q≥157 未搜；q=139/149/151 只到 L=8；q≤47 的 3-free 搜索范围有限。FINAL_REPORT:175,177 与 P_BRIEF:12 已有部分免责，但正文措辞可加“已完成搜索范围内” | 在首次出现处加限定“在已完成搜索范围内（q=53..151 的 3-free m；q≤47 有限盒）” |
| M12 | INFO | `P_BRIEF.md` / `p-pfree-search/REPORT.md` q=83 段 | 称 q=83 曾少计 19,035（buggy 文件被修正） | 旧 buggy 文件未保留，无法复核；现有两文件一致、结果自洽 | 保留为历史说明可，但注明“旧文件未留档，不可复核” |
| M13 | INFO | Finish | `P_BRIEF.md:57` “均 modbin+granville 双验” | 本审计用自己的引擎独立复核了全部 20 个 q≤47 命中（及全部 368/397），数值上成立；但“v_q=3”错（见 H1）；“双验”无法从摘要核实，但独立复核已覆盖 | 改“均经独立/双算法复核 `C≡3 mod q³`；v_q 除 q=29(=4) 外为 3” |
| M14 | INFO | `FINAL_REPORT.md:6` | “满足 19³|C(3m,m)−3（且 v_19=3）”对 m1,m2 都写 | 对 m1、m2 均为真（v=3，已复核）；不是错误 | 无需改 |
| M15 | INFO | `FINAL_REPORT.md:108`、`P_THEORY_BRIEF.md:23` 的公式 | `C(3n,n) ≡ 5·C(3N,N) (mod 8)`，必要条件 `C(3N,N)≡7 mod 8` | 正确；本审计核对 n=4：C(3,1)=3，C(12,4)≡7 mod 8，v₂(C−3)=2；n=274：C(411,137)≡7，C(822,274)≡3 mod 8，v₂(C−3)=3；330 个偶命中 C(3n,n)≡0 mod 8 | 无需改 |

---

## 7. 已复核为真的其他数值/公式（报告中相关陈述）

1. **n≤10000 精确穷举**（`math.comb` 独立重跑，约 59 s）：满足 `n³ ∣ C(3n,n)−3` 的 n 恰为全部奇素数，共 **1228** 个；无合数解。与 `FINAL_REPORT`/`sub/comp-search` 一致。
2. **Bernoulli 同余** `C(3p,p) ≡ 3 − 6p³B_{p−3} (mod p⁴)`：用 sympy 精确 Bernoulli 数验证 p=5,7,11,13,17,19,23 全部成立（如 p=5：C(15,5)=3003≡503 mod 625，RHS=503）。
3. **Wolstenholme 素数** p=16843、2124679：`v_p(C(3p,p)−3)=4`（mod p⁷ 独立乘积计算；两例均 diff≠0 且恰被 p⁴ 整除，故不是 5 或 6）。与 `sub/wolstenholme/REPORT.md` 一致；`n=p²` 不是反例。
4. **g(p,m)=v_p(C(3pm,pm)−3) 分布**（`verify_g.py`，mod p⁶）：
   - p=5，m≤200000，5∤m：`{0:159238, 1:588, 2:138, 3:23, 4:11, 5:2}`，max 5，argmax {5041, 102031}；
   - p=7，m≤80000，7∤m：`{0:68123, 1:381, 2:55, 3:12, 4:1}`，max 4，argmax {19212}；
   - p=11，m≤40000，11∤m：`{0:36079, 1:246, 2:36, 3:3}`，max 3，argmax {1, 161, 19521}；
   - p=13，m≤5000，13∤m：`{0:4561, 1:52, 2:2, 3:1}`，max 3，argmax {1}。
   与 `granville/REPORT.md §5` 完全一致。
5. **非周期性**：`C(3(1+q^e), 1+q^e) ≡ 9 (mod q³)` 对 q=5（e=3..6）、q=7（e=3..5）、q=11（e=3,4）、q=13,19,31（e=3）全部验证；故 `F(1+q^e)≡3 mod q³` 而 `F(1)=1`，`F(m) mod q³` 非周期。与 p-audit/granville 一致。
6. **一步提升反例**（p=5）：`v₅(C(75,25)−C(3,1))=3<6`；`C(75,25)≡3003≡C(15,5) mod 5⁶`；`C(150,50)≡13765≡C(30,10) mod 5⁶`；`v₅(C(150,50)−C(6,2))=4`。支持：`C(3p^e m,p^e m)≡C(3m,m) mod p³` 但 `mod p^{3e}` 不成立（e=2,m=1）；一步提升 `≡C(3p^{e−1}m,p^{e−1}m) mod p^{3e}` 成立。
7. **even-case 重跑**（`sub/even-case/recheck_cands.py`，35 s）：`candidates 1643, any-fail 1643, counterexamples 0, largest-fails 1643, largest-passes 0`。与 FINAL_REPORT:104 一致。`n=2^a`（a=1..20）：`v₂(C(3n,n)−3)=2`；m=549 的 a=0..6 序列 [2,5,14,8,8,8,8]（见 M7）。
8. **th-even 新结果**（`sub2/th-even/REPORT.md`）：
   - n=274：`C(822,274) mod 2¹⁶ = 843`，`C−3 mod 16 = 8` ⇒ `v₂=3=3v₂(274)`；`C(822,274) mod 137³ = 15`，`v₁₃₇(12)=0` ⇒ 在 137 处失败。已复核。
   - n=4：`C(12,4)=495≡7 mod 8`，`C−3≡4 mod 8`，`v₂=2<6`；错误条件 `C(3,1)=3` 通过（用于 M3）。
   - 无穷族 `n_k=2(2^k+9)`（k≥7）：`C(3n_k,n_k) ≡ 3 mod 8` 对 k=7..40 全部验证；`v₂(C−3)` 对 k=7..13 为 `{3,4,5,6,7,10,8}` 与 th-even 一致；Granville p=2,q=3 证明表本审计手工核对无误。
   - th-even 明言：一般 k 的奇素因子行为不在证明范围（见 M4）；n≤20000 的 91 个 r=2 通过者逐一检验全奇素因子（该 91 个的统计未独立重跑，仅抽查 n=274、n=4）。
9. **330 个偶命中**：`C(3n,n)≡0 mod 8` 全部复核；`v₂(C−3)=0`；313 个 q=53..151 的 `v₂(C(3N,N))` 分布 `{5:1, 7:1, 10:2, ≥12:309}`（最小 5），与 th-general 的陈述一致。
10. **q=151 的 3 个奇数命中首败**：5、5、11；与报告一致。
11. **q=59 odd hit 的局部值** r=11:0、r=23:0、r=31:1984、r=41:0、r=59:3 与报告一致。

---

## 8. 未独立验证事项与证据边界

- **搜索枚举本身**：q=53..151 的 7.76 亿候选与 q=151 的 1.03 亿候选、q≤47 的历史搜索均未重跑；本审计仅确认输出文件一致、计数吻合、每个命中的数值重新计算通过。不能排除枚举脚本有系统性漏检/误检（虽 raw 文件、summary、hit_analysis 三方一致且代码逻辑与报告描述一致，未逐行审计 numba 搜索代码）。
- **`q=83` 历史 buggy 文件**：未保留，无法复核“少计 19,035”。
- **q=127 的 v_127 精确值**：未计算，只知 ≥4。
- **th-even 的 n≤10⁷ 扫描、n≤20000 的 91 个通过者全检、274 的最小性**：只抽查 n=274、n=4、族 k=7..40 与 k≤13 的 v₂，未重跑全量；91 个的数字（91、6161）来自 th-even。
- **`n≤2·10⁶` 的 `scan2.py`**：未重跑；`recheck_cands.py` 已重跑并一致。
- **文献与公开状态**：McIntosh 到 10⁹、Wolstenholme 素数仅 16843/2124679、OEIS A005809/TheoremDB P11704 状态、Meštrović 综述转述、`p-literature` 的文献结论——均未独立检索，不能作为本审计的已验证事实。
- **ProofMesh 节点/租约/平台动作**：按任务要求未调用 API，未核验。
- **理论归约（R1/R2/R3、Jacobsthal/Ljunggren 的一般形式、th-general 的“平方自由情形与主猜想等价开放”等）**：未逐条重证；本审计只核对了用到的具体实例与局部数值。`P_THEORY_BRIEF:23` 的 r=2 公式与 n=4/n=274 数值已核对。
- **p=3 的 `A_e` 证明**：本审计核对了论证链条与数值（e=1..8），认可其为初等完整证明，但未在 Lean 中验证（且它确实未形式化）。
- **时间**：本报告写成于 08:51 快照之后；若 lead 在 09:0x 之后再次改动文件，本报告中的行号/哈希需相应更新。

---

## 9. 建议（按优先级）

1. **立即修正 H1**：改 `FINAL_REPORT.md:95`、`P_BRIEF.md:8,57`、`sub2/p-pfree-search/REPORT.md:43` 的“全部 v_q=3”；加入 q=127（v≥4）与 q=29（v=4）例外；并在 `hit_analysis.json` 增加 q⁴/v_q 字段（统一算 mod q⁴）。
2. **修正 M2**：更新 FINAL_REPORT §3 的 PrimePower 行（区分 kernel-safe 的 p=5,e=2 与 native_decide 的三个小情形；保留“一般 p^e 未形式化/未证”）。
3. **修正 M3、M4**：把“假失败证书（如 n=4）”改为 n=274（或照抄 FINAL_REPORT:108）；P_BRIEF:10 对无穷族加“已检验的 k=7..13 及 n≤20000 的 91 个通过者”限定。
4. **修正 M1、M5、M7–M10** 的措辞/索引/编码小错（见 §6 表）。
5. **更新 p-pfree REPORT 的 r=2 段**（M6），与 08:50 后的 `hit_analysis.json` 一致；`a=1 充要`限定到 r≥5。
6. 若时间允许：补算 q=127 的 v_127 精确值（需要更聪明的 p-adic 阶乘/块分解，或接受 ≥4）；对 q=157 起继续搜索；对偶数无穷族 k=14.. 抽查奇素因子；这些都不影响当前“主猜想仍开放”和“417 个已知命中全部未升级”的结论。
7. 报告正文首次出现“417/397/388 个命中”处统一注明搜索范围（M11）。

---

## 10. 本目录交付物清单

```
sub2/th-audit/
├── REPORT.md                     ← 本审计报告
├── padic_binom.py                ← 自写 p-adic 二项式引擎（与 math.comb 对拍通过）
├── verify_counterexamples.py     ← P/P′/P″ + q=29 + 含 3 奇命中复核
├── counterexamples_check.txt     ← 其输出
├── verify_hits.py                ← 388 快照逐命中独立审计（368+20）
├── hits_check.txt / hits_check.json / hits_check_stdout.txt  ← 388 快照审计输出
├── verify_g.py                   ← g(p,m) 分布复算
├── leancheck/
│   ├── P3_audit.lean / P3_audit.out
│   ├── PowTwo_audit.lean / PowTwo_audit.out
│   ├── PrimePower_audit.out
│   └── PrimePowerNative_audit.out
└── snapshot_0851/                ← 08:51 被审文件快照 + SHA256SUMS.txt
    ├── FINAL_REPORT.md
    ├── P_BRIEF.md
    ├── P_THEORY_BRIEF.md
    ├── p-pfree-search_REPORT.md
    ├── hit_analysis.json
    ├── summary_q53_151.json
    ├── q151_L8_tf.json
    ├── th-even_REPORT.md
    ├── th-general_REPORT.md
    └── SHA256SUMS.txt
```

> 所有外部引用（`FINAL_REPORT.md`、`P_BRIEF.md`、`sub2/*`、`sub/lean-*` 等）均未被本审计修改；本审计只新增本目录内容。08:51 之后的任何外部改动不在本报告快照范围内。

---

*审计人：th-audit（2027-01-01）*
